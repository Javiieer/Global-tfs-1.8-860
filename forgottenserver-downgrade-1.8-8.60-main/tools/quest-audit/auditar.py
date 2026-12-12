#!/usr/bin/env python3
"""Audit the local 8.60 reference pack without installing any of its data."""
import argparse
from collections import Counter, defaultdict
import csv
import hashlib
import json
import mmap
from pathlib import Path, PurePosixPath
import re
import struct
import subprocess
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
PREFIX = "forgottenserver86/data/"
MARKER = re.compile(rb"[\xfd-\xff]")
WIKI = "https://www.tibiawiki.com.br/wiki/Quests"
UPDATE_87 = "https://www.tibia.com/news/?id=1557&subtopic=newsarchive"
EXCLUDED = {
    "dark trails": ("10.50", "https://www.tibiawiki.com.br/wiki/Dark_Trails_Quest"),
    "jack to the future": ("8.7", UPDATE_87),
    "spirithunters": ("8.7", UPDATE_87),
    "rottin wood and the married men": ("8.7", UPDATE_87),
    "the order of the cobra": ("12.20", "https://www.tibiawiki.com.br/wiki/The_Order_of_the_Cobra_Quest"),
}
VERIFIED = {
    "a fathers burden": ("8.60", "https://tibia-wiki.com/8.60/en/quests/A_Fathers_Burden_Quest"),
    "katana": ("5.2", "https://tibia-wiki.com/8.60/en/quests/Katana_Quest"),
    "bearroom quest lever": ("5.2", "https://tibia-wiki.com/8.60/en/quests/Bear_Room_Quest"),
    "alawars vault": ("6.5", "https://tibia-wiki.com/8.60/en/quests/Alawars_Vault_Quest"),
    "annihilator": ("8.60 o anterior", "https://www.tibiawiki.com.br/wiki/The_Annihilator_Quest"),
    "behemoth": ("7.2", "https://www.tibiawiki.com.br/wiki/Behemoth_Quest"),
    "banana": ("8.60 o anterior", "https://tibia-wiki.com/8.60/en/quests/Studded_Shield_Quest"),
    "black knight": ("8.60 o anterior", "https://www.tibiawiki.com.br/wiki/Black_Knight_Quest"),
    "demon helmet": ("6.4", "https://tibia-wiki.com/8.60/en/quests/Demon_Helmet_Quest"),
    "doublet": ("8.60 o anterior", "https://tibia-wiki.com/8.60/en/quests/Doublet_Quest"),
    "the desert dungeon": ("8.60 o anterior", "https://tibia-wiki.com/8.60/en/quests/The_Desert_Dungeon_Quest"),
    "the exterminator": ("8.10", "https://tibia-wiki.com/8.60/en/quests/The_Exterminator_Quest"),
    "parchment room": ("7.2", "https://tibia-wiki.com/8.60/en/quests/Parchment_Room_Quest"),
    "plate armor": ("8.60 o anterior", "https://www.tibiawiki.com.br/wiki/Plate_Armor_Quest"),
    "sea of light": ("8.54", "https://www.tibiawiki.com.br/wiki/Sea_of_Light_Quest"),
    "wrath of the emperor": ("8.6", "https://www.tibiawiki.com.br/wiki/Wrath_of_the_Emperor_Quest"),
}
ALIASES = {
    "fathers burden": "a fathers burden",
    "explorer society": "the explorer society",
    "postman": "the postman missions",
    "what a foolish": "what a foolish",
    "sam old backpack": "sams old backpack",
    "the white raven monastery": "the white raven monastery",
    "inquisition": "the inquisition",
    "green djinn": "the djinn war marid faction",
    "hidden city": "the hidden city of beregar",
    "ice islands": "the ice islands",
    "katana quest door": "katana",
    "katana quest lever": "katana",
    "killinginthenameof": "killing in the name of",
    "paradox": "paradox tower",
    "the sharttered isles": "the shattered isles",
    "thieves guild": "the thieves guild",
}


def key(value):
    value = re.sub(r"([a-z])([A-Z])", r"\1 \2", value)
    value = re.sub(r"[^a-z0-9]+", " ", value.replace("'", "").lower()).strip()
    return value.removesuffix(" quest")


def unpack(payload, offset):
    return struct.unpack_from("<H", payload, offset)[0]


def item_tags(payload):
    aid = uid = 0
    offset = 3
    fixed = {8: 5, 10: 2, 12: 1, 14: 1, 15: 1, 16: 4,
             17: 1, 18: 4, 20: 4, 21: 4, 22: 2, 41: 1}
    while offset < len(payload):
        tag = payload[offset]
        offset += 1
        if tag in (4, 5):
            value = unpack(payload, offset)
            if tag == 4:
                aid = value
            else:
                uid = value
            offset += 2
        elif tag in (6, 7, 19):
            offset += 2 + unpack(payload, offset)
        elif tag == 128:
            count = unpack(payload, offset)
            offset += 2
            for _ in range(count):
                offset += 2 + unpack(payload, offset)
                kind = payload[offset]
                offset += 1
                if kind == 1:
                    offset += 4 + struct.unpack_from("<I", payload, offset)[0]
                else:
                    offset += {0: 0, 2: 4, 3: 4, 4: 1, 5: 8}[kind]
        elif tag in fixed:
            offset += fixed[tag]
        else:
            raise ValueError(f"Unsupported OTBM item attribute {tag}")
    if offset != len(payload):
        raise ValueError("Truncated OTBM item attributes")
    return aid, uid


def map_tags(path, watched_item=None, hits=None):
    stack = []
    rows = []
    escapes = []
    with path.open("rb") as stream, mmap.mmap(stream.fileno(), 0, access=mmap.ACCESS_READ) as data:
        if data[:4] not in (b"OTBM", b"\0\0\0\0"):
            raise ValueError("Unrecognized OTBM signature")
        start = 5
        reading = False
        escaped = False
        for match in MARKER.finditer(data, 4):
            index = match.start()
            if escaped:
                escaped = False
                continue
            marker = data[index]
            if marker == 253:
                if not reading:
                    raise ValueError("OTBM escape outside node data")
                escapes.append(index)
                escaped = True
                continue
            if reading:
                node_offset = start - 1
                if escapes:
                    chunks = []
                    for escape in escapes:
                        chunks.append(data[start:escape])
                        start = escape + 1
                    payload = b"".join((*chunks, data[start:index]))
                    escapes.clear()
                else:
                    payload = data[start:index]
                node = payload[0]
                pos = stack[-1] if stack else (0, 0, 0)
                if node == 4:
                    pos = struct.unpack_from("<HHB", payload, 1)
                elif node in (5, 14):
                    pos = (pos[0] + payload[1], pos[1] + payload[2], pos[2])
                elif node == 6:
                    item_id = unpack(payload, 1)
                    if len(payload) > 3 or watched_item == item_id:
                        aid, uid = item_tags(payload)
                        if aid or uid:
                            rows.append((item_id, aid, uid, *pos))
                        if watched_item == item_id:
                            hits.append((pos, node_offset, index + 1, marker == 255, aid, uid))
                stack.append(pos)
                reading = False
            if marker == 254:
                start = index + 1
                reading = True
            else:
                stack.pop()
        if reading or stack:
            raise ValueError("Unclosed OTBM node")
    return rows


def cached_tags(path, cache):
    with path.open("rb") as stream:
        digest = hashlib.file_digest(stream, "sha256").hexdigest()
    if cache.is_file():
        content = json.loads(cache.read_text(encoding="utf-8"))
        if content.get("sha256") == digest:
            return digest, content["rows"], True
    rows = map_tags(path)
    cache.write_text(json.dumps({"sha256": digest, "rows": rows}), encoding="utf-8")
    return digest, rows, False


def tar(archive, *arguments):
    return subprocess.check_output(["tar", arguments[0], str(archive), *arguments[1:]])


def archive_xml(archive, name):
    source = tar(archive, "-xOf", PREFIX + name).decode("utf-8-sig", errors="replace")
    source = re.sub(r"<!--.*?-->", "", source, flags=re.S)
    source = re.sub(r"&(?!amp;|lt;|gt;|apos;|quot;|#)", "&amp;", source)
    return ET.fromstring(source)


def bindings(root, kind):
    for node in root:
        for namespace, name in (("aid", "action"), ("uid", "unique"), ("item", "item")):
            value = node.get(name + "id")
            first, last = node.get("from" + namespace), node.get("to" + namespace)
            if namespace == "item" and first is None:
                first, last = node.get("fromid"), node.get("toid")
            segments = re.split(r"[;,]", value) if value else []
            if first and last:
                segments.append(f"{first}-{last}")
            for segment in segments:
                bounds = re.fullmatch(r"\s*(\d+)(?:-(\d+))?\s*", segment)
                if not bounds:
                    continue
                low, high = int(bounds[1]), int(bounds[2] or bounds[1])
                for number in range(low, high + 1):
                    yield (kind, namespace, number), node.get("script", node.get("value", "<native>"))


def source_group(script):
    parts = PurePosixPath(script).parts
    if script == "others/quests/edronParchmentRoom.lua":
        return "Parchment Room", "Edron"
    if len(parts) < 2 or parts[0] not in ("quest", "quests") or "systems" in parts:
        return None
    if parts[0] == "quest" and len(parts) >= 4:
        return parts[2], parts[1]
    if parts[0] == "quests" and len(parts) >= 3:
        return parts[1], ""
    return re.sub(r"Quest$", "", PurePosixPath(script).stem), parts[1] if len(parts) > 2 else ""


def local_bindings():
    result = defaultdict(set)
    # Literal registrations only. Dynamic tables require review in their Lua file.
    for path in (ROOT / "data" / "scripts").rglob("*.lua"):
        source = path.read_text(encoding="utf-8", errors="replace")
        for name, args in re.findall(r":(aid|uid)\(\s*([\d,\s]+)\)", source):
            for number in re.findall(r"\d+", args):
                result[name, int(number)].add(path.relative_to(ROOT).as_posix())
    return result


def csv_file(path, header, rows):
    with path.open("w", encoding="utf-8-sig", newline="") as stream:
        writer = csv.writer(stream)
        writer.writerow(header)
        writer.writerows(rows)



def npc_version_review(spawn_path):
    positions = defaultdict(list)
    for spawn in ET.parse(spawn_path).getroot():
        for npc in spawn.findall("npc"):
            x = int(spawn.get("centerx")) + int(npc.get("x", 0))
            y = int(spawn.get("centery")) + int(npc.get("y", 0))
            z = int(npc.get("z", spawn.get("centerz")))
            positions[npc.get("name", "").casefold()].append(f"{x}/{y}/{z}")

    for path in sorted((ROOT / "data/npc/crystalserver").rglob("*.lua")):
        source = path.read_text(encoding="utf-8", errors="replace")
        match = re.search(r'(?:internalNpcName\s*=\s*|createNpcType\(\s*)["\']([^"\']+)["\']', source)
        if not match or match[1].casefold() not in positions:
            continue
        later = set()
        for major, minor in re.findall(r"Storage\.Quest\.U(\d+)_(\d+)\.", source):
            if (int(major), int(minor.ljust(2, "0"))) > (8, 60):
                later.add(f"{major}.{minor}")
        if later:
            yield (match[1], " | ".join(positions[match[1].casefold()]),
                   " | ".join(sorted(later)), path.relative_to(ROOT).as_posix(),
                   "revisar ramas; el simbolo no fecha al NPC")

def audit(args):
    output = args.output
    output.mkdir(parents=True, exist_ok=True)
    sha, tiles, cached = cached_tags(args.map, output / "cache-mapa.json")
    ref = defaultdict(set)
    names = {}
    for node in archive_xml(args.reference, "XML/quests.xml").findall("quest"):
        name = node.get("name")
        names[key(name)] = [name, node.get("startstorageid"), len(node.findall("mission")), set(), set()]
    for kind in ("actions", "movements"):
        for selector, script in bindings(archive_xml(args.reference, f"{kind}/{kind}.xml"), kind):
            ref[selector].add(script)
            group = source_group(script)
            if group:
                name, region = group
                normalized = ALIASES.get(key(name), key(name))
                entry = names.setdefault(normalized, [name, "", "", set(), set()])
                if region:
                    entry[3].add(region)
                entry[4].add(script)

    # Include script folders even when no static map selector exists.
    for entry in tar(args.reference, "-tf").decode("utf-8", errors="replace").splitlines():
        match = re.fullmatch(re.escape(PREFIX) + r"(actions|movements|creaturescripts|globalevents)/scripts/(quests?/.+\.lua)", entry)
        group = source_group(match[2]) if match else None
        if group:
            name, region = group
            normalized = ALIASES.get(key(name), key(name))
            known = names.setdefault(normalized, [name, "", "", set(), set()])
            if region:
                known[3].add(region)
            known[4].add(match[2])

    local = local_bindings()
    by_script = defaultdict(set)
    records = []
    uid_counts = Counter(int(row[2]) for row in tiles if row[2])
    for item, aid, uid, x, y, z in tiles:
        ids = [("aid", aid), ("uid", uid)]
        original = [set().union(*(ref.get((kind, ns, value), ()) for ns, value in ids if value))
                    for kind in ("actions", "movements")]
        for script in original[0] | original[1]:
            by_script[script].add((x, y, z))
        matched = set().union(*(local.get((ns, value), ()) for ns, value in ids if value))
        records.append((item, aid, uid, x, y, z, " | ".join(sorted(original[0])),
                        " | ".join(sorted(original[1])), " | ".join(sorted(matched)),
                        uid_counts.get(uid, 0) > 1))
    csv_file(output / "disparadores.csv",
             ("item_mateuz", "aid", "uid", "x", "y", "z", "referencia_action",
              "referencia_movement", "registros_literales_mateuz", "uid_duplicado"), records)
    status = {
        "a fathers burden": "Tereban: ocho entregas, Quest Log Mateuz y premio final corregidos; pendiente Astra",
        "annihilator": "cuatro scouts: requisito de grupo, combate, premio único por personaje y regreso verificados en Astra",
        "behemoth": "palanca, puerta nivel 80, cuatro cofres y regreso verificados en Astra",
        "alawars vault": "palanca de Senja y dos cofres adaptados; ruta de Folda pendiente",
        "katana": "palanca y tres cobros comprobados; recorrido completo pendiente",
        "bearroom quest lever": "palanca, llave y tres cofres comprobados por tramos; recorrido completo pendiente",
        "banana": "palmera adaptada; canje con Willie de Mateuz",
        "black knight": "llave implementada en Mateuz; cadena pendiente",
        "demon helmet": "puerta 6010 y paso cooperativo verificados en Astra junto a la sala y regreso",
        "doublet": "tabla de recompensa adaptada",
        "the desert dungeon": "palanca y dos cofres adaptados; prueba de cuatro jugadores pendiente",
        "the exterminator": "frasco AID 4207, diario y cuatro gemas comprobados en Astra",
        "parchment room": "cofre, premio único, llave 6010 en la bolsa y encuentro de cuatro Demons verificados en Astra; recorrido completo pendiente",
        "plate armor": "premio implementado en Mateuz; acceso y cobro pendientes",
        "sea of light": "NPCs y lógica de tres misiones 8.54 en Mateuz; recorrido completo y premio documentados en Astra; Quest Log Mateuz añadido",
    }
    catalog = []
    excluded = [(name, version, link, "no detectada en el catalogo de referencia")
                for name, (version, link) in sorted(EXCLUDED.items())]
    for normalized, (name, storage, missions, regions, scripts) in sorted(names.items()):
        if normalized in EXCLUDED:
            version, source = EXCLUDED[normalized]
            excluded = [row for row in excluded if row[0] != normalized]
            excluded.append((name, version, source, "detectada en el catalogo de referencia"))
            continue
        positions = set().union(*(by_script[script] for script in scripts))
        version, evidence = VERIFIED.get(normalized, ("pendiente", WIKI))
        catalog.append((name, storage, missions, " | ".join(sorted(regions)), len(positions),
                        " | ".join(sorted(scripts)), status.get(normalized, "sin implementar en esta migracion"), evidence, version))
    csv_file(output / "catalogo.csv",
             ("quest_o_grupo", "storage_solo_referencia", "misiones_de_diario",
              "regiones", "posiciones_con_aid_uid", "referencias", "estado", "tibiawiki", "version_verificada"), catalog)

    csv_file(output / "fuera-de-version.csv", ("quest", "version_de_introduccion", "fuente", "inventario"), excluded)
    warning_lines = Counter()
    if args.server_log:
        for line in args.server_log.read_text(encoding="utf-8", errors="replace").splitlines():
            match = re.search(r"Unknown event name: (.+)$", line)
            if match:
                warning_lines[match[1]] += 1
    npc_rows = list(npc_version_review(args.spawns)) if args.spawns else []
    csv_file(output / "npc-revisar.csv", ("npc", "posiciones", "ramas_storage", "archivo_mateuz", "estado"), npc_rows)
    stats = [
        "Alcance objetivo: Tibia 8.60. Entradas pendientes no se certifican por version ni jugabilidad.",
        f"Mapa: {args.map.name} | SHA256: {sha}",
        f"Lectura: {'cache validada por SHA256' if cached else 'lectura completa OTBM'}",
        f"Candidatos: {len(catalog)} | Entradas del diario: {sum(row[1] != '' for row in catalog)}",
        f"Objetos con AID/UID: {len(tiles)} | Con action de referencia: {sum(bool(row[6]) for row in records)}"
        f" | Con movement de referencia: {sum(bool(row[7]) for row in records)}",
        f"UID distintos duplicados: {sum(n > 1 for n in uid_counts.values())}",
        f"NPC activos con referencias de storage posteriores a 8.60: {len(npc_rows)}. Revisar por rama, no por nombre.",
        "Comparacion automatica: selectores AID/UID estaticos. Las tablas Lua, NPC y cadenas requieren validacion dentro del juego.",
        "El archivo de referencia se lee mediante tar. No se copian NPC, sistemas, items ni scripts de Alkurius.",
    ]
    stats.extend([
        "Annihilator: UID 2208; AID 2214 y 2215; cuatro cofres localizados.",
        "Black Knight: AID 5558 en 32813,31964,7; llave 2969 con AID 5010; puerta del mapa 6249 en 32824,31969,8; comprobar bloqueo inicial.",
        "Plate Armor: AID 5556 en 33327,32182,7; recompensa 3357; comprobar acceso con los NPC actuales de Mateuz.",
        "Behemoth: UID 2007; cofres UID 1296–1299; puerta de nivel 80 y regreso verificados en Astra.",
        "Demon Helmet: puerta 6010 y placas verificadas. Palanca UID 2005 y cofres UID 2212–2214 probados en Astra.",
        "Parchment Room: cofre UID 3004 en 33063,31624,15; bolsa con llave 6010; verificar en Astra.",
    ])
    stats.extend(f"Fuera de 8.60: {name} ({version})" for name, version, _, _ in excluded)
    stats.extend(f"Evento faltante en log de servidor: {name} ({count})" for name, count in warning_lines.items())
    (output / "auditoria.log").write_text("\n".join(stats) + "\n", encoding="utf-8")
    print("\n".join(stats[2:6]))
    if args.quest:
        matches = [row for row in catalog if key(args.quest) in key(row[0])]
        if not matches:
            raise SystemExit(f"Sin coincidencias: {args.quest}")
        for name, _, missions, regions, positions, scripts, stage, _, version in matches:
            print(f"{name} | {stage} | version={version} | misiones={missions or 0} | posiciones={positions} | {regions}")
            for script in scripts.split(" | ") if scripts else ():
                coords = sorted(by_script[script])
                sample = ", ".join("/".join(map(str, pos)) for pos in coords[:8])
                print(f"  {script} | {len(coords)} posiciones {sample}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--reference", type=Path, required=True, help="Archivo RAR local de Alkurius 8.60")
    parser.add_argument("--map", type=Path, default=ROOT / "data/world/OTMap-ClientID.otbm")
    parser.add_argument("--output", type=Path, default=Path(__file__).parent / "resultados")
    parser.add_argument("--server-log", type=Path, help="Log opcional para resumir eventos faltantes")
    parser.add_argument("--spawns", type=Path, default=ROOT / "data/world/OTMap-spawn.xml")
    parser.add_argument("--quest", help="Muestra un resumen acotado de la quest indicada")
    audit(parser.parse_args())
