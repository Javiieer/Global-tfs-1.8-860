"""Export public minimap colors and town markers from the local 8.60 map."""

import argparse
import hashlib
import json
import math
import mmap
import re
import struct
import xml.etree.ElementTree as ET
from collections import defaultdict
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
SERVER = ROOT / "forgottenserver-downgrade-1.8-8.60-main"
TEMPLATE = ROOT / "MyAAC/myaac-1.9.7/templates/global-atlas-world"
MARKERS = re.compile(rb"[\xfd-\xff]")
TILE_SIZE = 256
WATER = (22, 35, 58)
PYRE_BOUNDS = (1056, 1024, 1248, 1248)
NOTES = {
    "rookgaard": "Isla de iniciación. El templo es un punto de referencia para orientarte entre la villa y sus alrededores.",
    "thais": "Capital amurallada. El templo sirve de referencia entre el puerto, las tiendas y las puertas de la ciudad.",
    "carlin": "Ciudad del norte, entre la costa y los bosques. El marcador señala el templo de la ciudad.",
    "abdendriel": "Ciudad élfica construida entre árboles y pasarelas. El marcador señala su templo.",
    "ankrahmun": "Ciudad del desierto con pirámides y un puerto en la costa. El marcador señala su templo.",
    "darashia": "Ciudad de las tierras áridas de Darama. El marcador señala su templo.",
    "edron": "Isla con un castillo al sur y colinas al norte. El marcador señala su templo.",
    "farmine": "Puesto subterráneo junto al territorio de los zaoanos. El marcador señala su templo.",
    "islandofdestiny": "Isla de paso entre Rookgaard y el continente. El marcador señala su templo.",
    "venore": "Ciudad sobre canales y pantanos. El marcador señala su templo.",
    "kazordoon": "Ciudad enana tallada en la montaña. Cambia de piso para explorar sus niveles.",
    "porthope": "Puerto en la costa de la jungla de Tiquanda. El marcador señala su templo.",
    "svargrond": "Asentamiento en el archipiélago helado. El marcador señala su templo.",
    "libertybay": "Ciudad portuaria de Vandura. El marcador señala su templo.",
    "yalahar": "Ciudad amurallada dividida en barrios. El marcador señala su templo.",
}


def nodes(path):
    """Yield (depth, node properties), skipping nested container item payloads."""
    with path.open("rb") as stream, mmap.mmap(stream.fileno(), 0, access=mmap.ACCESS_READ) as data:
        if data[:4] not in (b"OTBM", b"OTBI", b"\0\0\0\0") or data[4] != 254:
            raise ValueError(f"Firma inválida: {path.name}")
        depth, start, escaped = -1, None, False
        escapes = []
        for match in MARKERS.finditer(data, 4):
            index = match.start()
            if escaped:
                escaped = False
                continue
            marker = data[index]
            if marker == 253:
                escaped = True
                if start is not None:
                    escapes.append(index)
                continue
            if start is not None:
                if escapes:
                    chunks = []
                    for escape in escapes:
                        chunks.append(data[start:escape])
                        start = escape + 1
                    payload = b"".join((*chunks, data[start:index]))
                    escapes.clear()
                else:
                    payload = data[start:index]
                yield depth, payload
                start = None
            if marker == 254:
                depth += 1
                if depth <= 4:
                    start = index + 1
            else:
                depth -= 1
        if depth != -1 or start is not None or escaped:
            raise ValueError(f"Árbol incompleto: {path.name}")


def client_ids(path):
    result = {}
    for depth, payload in nodes(path):
        if depth != 1:
            continue
        offset, fields = 5, {}
        while offset < len(payload):
            field, size = struct.unpack_from("<BH", payload, offset)
            offset += 3
            if field in (16, 17) and size == 2:
                fields[field] = struct.unpack_from("<H", payload, offset)[0]
            offset += size
        if 16 in fields and 17 in fields:
            result[fields[16]] = fields[17]
    return result


def dat_colors(path, metadata):
    data = path.read_bytes()
    item_count, = struct.unpack_from("<H", data, 4)
    settings = metadata.read_text(encoding="utf-8")
    extended = "extended: true" in settings
    durations = "frame-durations: true" in settings
    offset, colors = 12, {}
    sizes = {0: 2, 8: 2, 9: 2, 21: 4, 24: 4, 25: 2, 28: 2, 29: 2, 32: 2, 34: 2, 38: 16}
    for item in range(100, item_count + 1):
        for _ in range(255):
            attr = data[offset]
            offset += 1
            if attr == 255:
                break
            if attr == 28:
                color, = struct.unpack_from("<H", data, offset)
                if 0 < color < 255:
                    colors[item] = color
            if attr == 33:
                name_size, = struct.unpack_from("<H", data, offset + 6)
                offset += 12 + name_size
            else:
                offset += sizes.get(attr, 0)
        else:
            raise ValueError(f"Atributos DAT no reconocidos en el objeto {item}")
        width, height = data[offset:offset + 2]
        offset += 2 + (width > 1 or height > 1)
        dimensions = data[offset:offset + 5]
        offset += 5
        if not all(dimensions) or not width or not height or len(dimensions) != 5:
            raise ValueError(f"Dimensiones DAT inválidas en el objeto {item}")
        if durations and dimensions[-1] > 1:
            offset += 6 + 8 * dimensions[-1]
        offset += width * height * math.prod(dimensions) * (4 if extended else 2)
    if not colors or offset >= len(data):
        raise ValueError("Catálogo DAT incompatible")
    return colors


def contains(bounds, x, y):
    west, north, east, south = bounds
    return west <= x < east and north <= y < south


def collect(map_path, colors, region, include_pyre):
    tiles, towns = {}, []
    counts = defaultdict(int)
    area_x = area_y = floor = x = y = 0
    block = None
    for depth, payload in nodes(map_path):
        kind = payload[0]
        if depth == 2 and kind == 4:
            area_x, area_y, floor = struct.unpack_from("<HHB", payload, 1)
        elif depth == 3 and kind in (5, 14):
            x, y = area_x + payload[1], area_y + payload[2]
            if not contains(region, x, y) and not (include_pyre and contains(PYRE_BOUNDS, x, y)):
                block = None
                continue
            key = floor, x // TILE_SIZE, y // TILE_SIZE
            if block is None or key != last_key:
                block = tiles.setdefault(key, bytearray(TILE_SIZE ** 2))
                last_key = key
            spot = y % TILE_SIZE * TILE_SIZE + x % TILE_SIZE
            block[spot] = 255
            counts[floor] += 1
            offset = 7 if kind == 14 else 3
            while offset < len(payload):
                attr = payload[offset]
                offset += 1
                if attr == 3:
                    flags, = struct.unpack_from("<I", payload, offset)
                    offset += 4
                    if flags & (1 << 6):
                        zone, = struct.unpack_from("<H", payload, offset)
                        offset += 2
                        while zone:
                            zone, = struct.unpack_from("<H", payload, offset)
                            offset += 2
                elif attr == 9:
                    item, = struct.unpack_from("<H", payload, offset)
                    block[spot] = colors.get(item, block[spot])
                    offset += 2
                else:
                    raise ValueError(f"Atributo del terreno no reconocido: {attr}")
        elif depth == 4 and kind == 6 and block is not None:
            item, = struct.unpack_from("<H", payload, 1)
            if color := colors.get(item):
                block[spot] = color
        elif depth == 3 and kind == 13:
            length, = struct.unpack_from("<H", payload, 5)
            name = payload[7:7 + length].decode("utf-8", errors="replace")
            tx, ty, tz = struct.unpack_from("<HHB", payload, 7 + length)
            identity = re.sub(r"[^a-z]", "", name.lower())
            if identity in NOTES and contains(region, tx, ty):
                towns.append({
                    "id": identity, "name": name, "x": tx, "y": ty, "z": tz,
                    "description": NOTES[identity],
                })
            elif include_pyre and identity == "pyre" and contains(PYRE_BOUNDS, tx, ty):
                towns.append({
                    "id": identity, "name": name, "x": tx, "y": ty, "z": tz, "area": "pyre",
                    "aliases": ["Dragons Mountain", "Montaña de los Dragones"],
                    "description": "Templo de Pyre, cerca de Dragons Mountain. La montaña es escenario de incursiones de dragones.",
                })
    if not tiles or not towns:
        raise ValueError("El mapa debe contener terreno y ciudades")
    return tiles, sorted(towns, key=lambda town: town["name"].lower()), counts


def atlas_palette():
    palette = list(WATER)
    for code in range(1, 256):
        r, g, b = (code // 36 % 6 * 51, code // 6 % 6 * 51, code % 6 * 51)
        light = (r * 0.25 + g * 0.55 + b * 0.2) / 255
        if code == 255 or code >= 216:
            rgb = (61, 67, 90)
        elif b > max(r, g) * 1.18:
            rgb = (28 + 25 * light, 45 + 42 * light, 73 + 54 * light)
        elif g > max(r, b) * 1.18:
            rgb = (43 + 65 * light, 66 + 88 * light, 69 + 81 * light)
        elif max(r, g, b) - min(r, g, b) < 35:
            rgb = (68 + 143 * light, 73 + 146 * light, 95 + 140 * light)
        else:
            rgb = (81 + 139 * light, 62 + 126 * light, 76 + 112 * light)
        palette.extend(map(round, rgb))
    return palette


def intersects_tile(bounds, tile):
    west, north, east, south = bounds
    x, y = (index * TILE_SIZE for index in tile)
    return x < east and x + TILE_SIZE > west and y < south and y + TILE_SIZE > north


def rashid_locations(spawns, tiles, towns, region):
    if not spawns or not spawns.is_file():
        return []
    cities = [town for town in towns if not town.get("area")]
    if not cities:
        return []
    locations = []
    for spawn in ET.parse(spawns).getroot().findall("spawn"):
        for npc in spawn.findall("npc"):
            if npc.get("name", "").casefold() != "rashid":
                continue
            x = int(spawn.attrib["centerx"]) + int(npc.attrib["x"])
            y = int(spawn.attrib["centery"]) + int(npc.attrib["y"])
            z = int(npc.get("z", spawn.attrib["centerz"]))
            if not contains(region, x, y) or (z, x // TILE_SIZE, y // TILE_SIZE) not in tiles:
                continue
            city = min(cities, key=lambda town: (x - town["x"]) ** 2 + (y - town["y"]) ** 2)
            locations.append({
                "id": f"rashid-{x}-{y}-{z}", "name": f"Rashid · {city['name']}",
                "kind": "npc", "city": city["id"], "x": x, "y": y, "z": z,
                "description": f"Punto de aparición configurado en {city['name']}. El mapa no confirma su presencia actual.",
            })
    return sorted(locations, key=lambda point: (point["name"], point["z"]))


def write_atlas(output, tiles, towns, counts, revision, region, npcs):
    destination = output / revision
    destination.mkdir(parents=True, exist_ok=True)
    manifest = {"revision": revision, "tileSize": TILE_SIZE, "towns": towns, "npcs": npcs, "floors": {}, "areas": {}}
    if any(town.get("area") == "pyre" for town in towns):
        manifest["areas"]["pyre"] = {"bounds": PYRE_BOUNDS, "floors": []}
    palette = atlas_palette()
    for floor, count in sorted(counts.items()):
        layer = {(x, y): data for (z, x, y), data in tiles.items() if z == floor}
        main_tiles = [position for position in layer if intersects_tile(region, position)]
        bounds = None
        if main_tiles:
            xs, ys = zip(*main_tiles)
            bounds = [min(xs) * TILE_SIZE, min(ys) * TILE_SIZE, (max(xs) + 1) * TILE_SIZE, (max(ys) + 1) * TILE_SIZE]
        if "pyre" in manifest["areas"] and any(intersects_tile(PYRE_BOUNDS, position) for position in layer):
            manifest["areas"]["pyre"]["floors"].append(floor)
        levels = {}
        images = {}
        for key, data in layer.items():
            image = Image.frombytes("P", (TILE_SIZE, TILE_SIZE), bytes(data))
            image.putpalette(palette)
            images[key] = image.convert("RGB")
        for step in (1, 2, 4, 8, 16):
            folder = destination / str(floor) / str(step)
            folder.mkdir(parents=True, exist_ok=True)
            levels[step] = [f"{x}-{y}" for x, y in sorted(images)]
            for (x, y), image in images.items():
                image.save(folder / f"{x}-{y}.png", compress_level=5)
            if step == 16:
                break
            parents = {}
            for (x, y), image in images.items():
                key = x // 2, y // 2
                if key not in parents:
                    parents[key] = Image.new("RGB", (TILE_SIZE, TILE_SIZE), WATER)
                parents[key].paste(image.resize((128, 128), Image.Resampling.BOX), (x % 2 * 128, y % 2 * 128))
            images = parents
        manifest["floors"][floor] = {"bounds": bounds, "levels": levels}
        print(f"Piso {floor}: {count:,} casillas, {sum(map(len, levels.values()))} teselas", flush=True)
    temporary = output / "manifest.tmp"
    temporary.write_text(json.dumps(manifest, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
    temporary.replace(output / "manifest.json")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--map", type=Path, default=SERVER / "data/world/OTMap-ClientID.otbm")
    parser.add_argument("--otb", type=Path, default=SERVER / "data/items/items.otb")
    parser.add_argument("--dat", type=Path, default=ROOT / "AstraClient-main/data/things/860/Tibia.dat")
    parser.add_argument("--output", type=Path, default=TEMPLATE / "tiles")
    parser.add_argument("--spawns", type=Path, help="XML de spawns autorizado para el mapa seleccionado")
    parser.add_argument("--region", type=int, nargs=4, default=(31744, 30976, 33536, 33280),
                        metavar=("OESTE", "NORTE", "ESTE", "SUR"))
    args = parser.parse_args()
    if not (0 <= args.region[0] < args.region[2] <= 65536 and 0 <= args.region[1] < args.region[3] <= 65536):
        parser.error("La región debe estar dentro de las coordenadas del OTBM")
    sidecar = args.map.with_name(args.map.name + ".item-ids.tsv")
    metadata = args.dat.with_suffix(".otfi")
    palette = dat_colors(args.dat, metadata)
    ids = client_ids(args.otb)
    if sidecar.is_file():
        mapping = [line.split()[:2] for line in sidecar.read_text(encoding="utf-8").splitlines() if line.strip()]
        ids = {int(source): ids.get(int(target)) for source, target in mapping}
    colors = {source: palette[client] for source, client in ids.items() if client in palette}
    print(f"{len(colors):,} colores de minimapa, leyendo {args.map.name}…", flush=True)
    include_pyre = args.map.resolve() == (SERVER / "data/world/OTMap-ClientID.otbm").resolve()
    tiles, towns, counts = collect(args.map, colors, args.region, include_pyre)
    spawns = args.spawns or (args.map.with_name("OTMap-spawn.xml") if include_pyre else None)
    npcs = rashid_locations(spawns, tiles, towns, args.region)
    digest = hashlib.sha256()
    digest.update(struct.pack("<4I?", *args.region, include_pyre))
    for path in (args.map, args.otb, args.dat, metadata, sidecar, Path(__file__), spawns):
        if path and path.is_file():
            with path.open("rb") as stream:
                digest.update(hashlib.file_digest(stream, "sha256").digest())
    write_atlas(args.output, tiles, towns, counts, digest.hexdigest()[:16], args.region, npcs)
    print("Ciudades:", ", ".join(town["name"] for town in towns))
    print("Rashid:", ", ".join(place["name"] for place in npcs))


if __name__ == "__main__":
    main()
