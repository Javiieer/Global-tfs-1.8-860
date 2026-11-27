"""Describe the actual pinned-SDK preload package for the browser launcher.

Uses the existing Emscripten cache format, not a second asset store. Generated
files belong in dist, never in the repository. Optional compression reporting
is a measurement, not a production compression/deployment policy.
"""
import argparse
import hashlib
import json
import re
import shutil
from pathlib import Path

CHUNK_SIZE = 64 * 1024 * 1024  # Emscripten 6.0.8 EM_PRELOAD_CACHE chunk size.
SPRITE_BUNDLE = 'tibia-860-sprites.data'
SPRITE_INDEX = 'tibia-860-sprites-index.json'
SPRITE_PATH = 'data/things/860/Tibia.spr'
BATTLE_PASS_BACKGROUND = re.compile(r'data/images/game/battlepass/map/battlepass-background_[0-9]+\.png')


def build_deferred(dist, stage, policy):
    permitted = json.loads(policy.read_text(encoding='utf-8'))['files']
    assets = [SPRITE_PATH, *(name for name in permitted if BATTLE_PASS_BACKGROUND.fullmatch(name))]
    index = []
    with (dist / SPRITE_BUNDLE).open('wb') as bundle:
        for name in assets:
            start = bundle.tell()
            with (stage / name).open('rb') as source:
                shutil.copyfileobj(source, bundle, 1024 * 1024)
            index.append({'path': name, 'start': start, 'end': bundle.tell()})
    (dist / SPRITE_INDEX).write_text(json.dumps(index) + '\n', encoding='utf-8')


def package_identity(file, package_name):
    digest = hashlib.sha256()
    chunks = []
    with file.open('rb') as stream:
        while data := stream.read(CHUNK_SIZE):
            digest.update(data)
            chunks.append({'size': len(data), 'sha256': hashlib.sha256(data).hexdigest()})
    return {
        'schema': 1, 'version': '8.60', 'packageName': package_name,
        'uuid': 'sha256-' + digest.hexdigest(), 'file': file.name,
        'size': file.stat().st_size, 'chunks': chunks,
    }


def create_manifest(dist):
    source = (dist / 'astraclient.js').read_text(encoding='utf-8')
    match = re.search(r'var PACKAGE_NAME\s*=\s*("[^"\n]+")', source)
    package = re.search(r'loadPackage\(\s*(\{\s*"?files"?\s*:)', source)
    if not match or not package:
        raise ValueError('Unsupported SDK preload format; expected Emscripten 6.0.8 cache metadata')
    # Release minification removes quotes from property names. Tokenize quoted
    # strings first so filenames containing punctuation are never rewritten.
    literal = re.sub(r'"(?:[^"\\]|\\.)*"|[A-Za-z_]\w*(?=\s*:)',
                     lambda token: token.group() if token.group().startswith('"') else json.dumps(token.group()),
                     source[package.start(1):])
    metadata, _ = json.JSONDecoder().raw_decode(literal)
    groups = {}
    largest = []
    for entry in metadata['files']:
        name = entry['filename'].lstrip('/')
        group = name.split('/')[0]
        if name.startswith('data/'):
            group = name.split('/')[1] if '/' in name[5:] else 'data'
            if name.endswith('.otmm'):
                group = 'minimap'
        size = entry['end'] - entry['start']
        groups[group] = groups.get(group, 0) + size
        largest.append({'file': name, 'size': size})
    boot = package_identity(dist / 'astraclient.data', json.loads(match.group(1)))
    sprites = dist / SPRITE_BUNDLE
    if sprites.is_file():
        boot['sprites'] = package_identity(sprites, '/' + SPRITE_BUNDLE)
        index = dist / SPRITE_INDEX
        if index.is_file():
            boot['sprites']['files'] = json.loads(index.read_text(encoding='utf-8'))
    # SDK 6.0.8 emits package_uuid only with --use-preload-cache. Our launcher
    # verifies its own chunk hashes and hands the package to the SDK once.
    # Accept that SDK format, but never accept a conflicting supplied identity.
    if ('package_uuid' in metadata and boot['uuid'] != metadata['package_uuid']) or boot['size'] != metadata['remote_package_size']:
        raise ValueError('The generated .data does not match the SDK preload identity')
    return {
        **boot,
        'groups': groups,
        'largestFiles': sorted(largest, key=lambda entry: entry['size'], reverse=True)[:20],
        'bootPackageBytes': boot['size'],
        'deferredPackageBytes': boot.get('sprites', {}).get('size', 0),
        'artifacts': {p.name: p.stat().st_size for p in sorted(dist.iterdir())
                      if p.suffix in ('.js', '.wasm', '.data', '.png', '.css', '.html')}
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('dist', type=Path)
    parser.add_argument('--stage', type=Path)
    parser.add_argument('--policy', type=Path)
    parser.add_argument('--compression-report', action='store_true')
    args = parser.parse_args()
    if bool(args.stage) != bool(args.policy):
        parser.error('--stage and --policy are required together')
    if args.stage:
        build_deferred(args.dist, args.stage, args.policy)
    manifest = create_manifest(args.dist)
    (args.dist / 'asset-manifest.json').write_text(
        json.dumps(manifest, sort_keys=True, indent=2) + '\n', encoding='utf-8')
    print(f"Browser bundle: {manifest['size'] / 1048576:.2f} MiB, {len(manifest['chunks'])} cache chunks")
    print(json.dumps({'groups': manifest['groups'], 'largestFiles': manifest['largestFiles'],
                      'bootPackageBytes': manifest['bootPackageBytes'],
                      'deferredPackageBytes': manifest['deferredPackageBytes']}, indent=2))
    if manifest['size'] > 768 * 1048576:
        print('WARNING: browser boot package exceeds 768 MiB; audit the size report before deployment.')
    if args.compression_report:
        import zlib
        compressor = zlib.compressobj(6, zlib.DEFLATED, 31)
        compressed = 0
        with (args.dist / manifest['file']).open('rb') as stream:
            while block := stream.read(1024 * 1024):
                compressed += len(compressor.compress(block))
        compressed += len(compressor.flush())
        print(json.dumps({'raw_bytes': manifest['size'], 'gzip_level6_bytes': compressed,
                          'groups': manifest['groups'], 'artifacts': manifest['artifacts']}, indent=2))


if __name__ == '__main__':
    main()
