'use strict';

// Precompress an audited deployment copy. The web server negotiates encoding.
const fs = require('node:fs/promises');
const { createReadStream, createWriteStream } = require('node:fs');
const path = require('node:path');
const { pipeline } = require('node:stream/promises');
const zlib = require('node:zlib');

async function compress(input, suffix, encoder) {
  const output = input + suffix;
  const temporary = output + '.' + process.pid + '.partial';
  try {
    await pipeline(createReadStream(input), encoder, createWriteStream(temporary, { flags: 'wx' }));
    await fs.rename(temporary, output);
    return (await fs.stat(output)).size;
  } finally {
    await fs.rm(temporary, { force: true });
  }
}

async function main() {
  if (process.argv.length !== 3) throw new Error('Usage: node web-atlas/compress_astra.cjs <audited-dist>');
  const dir = path.resolve(process.argv[2]);
  const manifest = JSON.parse(await fs.readFile(path.join(dir, 'asset-manifest.json'), 'utf8'));
  await fs.access(path.join(dir, 'browser-bundle-audit.json'));
  const assets = ['astraclient.data', 'astraclient.wasm', 'astraclient.js'];
  if (manifest.sprites) assets.push('tibia-860-sprites.data');
  for (const name of assets) {
    const input = path.join(dir, name);
    const raw = (await fs.stat(input)).size;
    const br = await compress(input, '.br', zlib.createBrotliCompress({ params: {
      [zlib.constants.BROTLI_PARAM_QUALITY]: 5,
      [zlib.constants.BROTLI_PARAM_SIZE_HINT]: raw,
    } }));
    const gz = await compress(input, '.gz', zlib.createGzip({ level: 2 }));
    console.log(`${name}: ${raw} raw, ${br} Brotli, ${gz} gzip bytes`);
  }
}

main().catch(error => { console.error(error.message); process.exitCode = 1; });
