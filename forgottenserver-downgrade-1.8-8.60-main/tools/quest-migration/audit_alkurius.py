#!/usr/bin/env python3
"""Inventory quest-related legacy scripts without importing them into Mateuz."""

from __future__ import annotations

import argparse
import csv
import re
import xml.etree.ElementTree as ET
from collections import defaultdict
from pathlib import Path


LEGACY_API = re.compile(
    r"\b(getPlayerStorageValue|setPlayerStorageValue|doPlayerAddItem|"
    r"doPlayerSendTextMessage|doTeleportThing|doRemoveItem|doTransformItem|"
    r"getThingFromPos|getPlayerPosition|getCreaturePosition|getPlayerItemCount|"
    r"doCreatureSay|doSummonCreature|doRelocate|doSetItemActionId)\b"
)
QUEST_MARKERS = re.compile(
    r"\b(quest|mission|storage|door|lever|reward|chest|access|key)\b|"
    r"getPlayerStorageValue|setPlayerStorageValue|player:setStorageValue|"
    r"player:getStorageValue",
    re.IGNORECASE,
)


def xml_root(path: Path) -> ET.Element | None:
    if not path.is_file():
        return None
    text = path.read_text(encoding="utf-8", errors="replace")
    # Some legacy files contain literal ampersands in visible quest names.
    text = re.sub(r"&(?!#\d+;|#x[0-9A-Fa-f]+;|[A-Za-z][A-Za-z0-9]+;)", "&amp;", text)
    # Alkuriuis's XML has decorative separators such as <!----QUEST--->,
    # which are not legal XML comments. They are standalone lines; drop those
    # lines while preserving ordinary comments and active registration nodes.
    text = "\n".join(
        line for line in text.splitlines()
        if not re.match(r"^\s*<!-+[^<]*?-+>\s*$", line)
    )
    try:
        return ET.fromstring(text)
    except ET.ParseError:
        return None


def register(root: ET.Element | None, kind: str, table: dict[str, set[str]]) -> None:
    if root is None:
        return
    for node in root.iter():
        script = node.attrib.get("script")
        if not script:
            continue
        script = {
            "action": "actions/scripts/",
            "movement": "movements/scripts/",
            "creature": "creaturescripts/scripts/",
            "global": "globalevents/scripts/",
        }[kind] + script.replace("\\", "/").lstrip("/")
        script = re.sub(r"/+(?=)", "/", script)
        for key in ("actionid", "fromaid", "toaid", "uniqueid", "fromuid", "touid",
                    "itemid", "fromid", "toid", "type", "name"):
            if key in node.attrib:
                table[f"{kind}:{key}={node.attrib[key]}"].add(script.replace("\\", "/"))


def selector_bindings(data_root: Path) -> dict[str, set[str]]:
    table: dict[str, set[str]] = defaultdict(set)
    for kind, filename in (
        ("action", "actions/actions.xml"),
        ("movement", "movements/movements.xml"),
        ("creature", "creaturescripts/creaturescripts.xml"),
        ("global", "globalevents/globalevents.xml"),
    ):
        register(xml_root(data_root / filename), kind, table)
    return table


def source_files(data_root: Path) -> list[tuple[str, Path]]:
    roots = (
        ("action", "actions/scripts/quest"),
        ("movement", "movements/scripts/quests"),
        ("creature", "creaturescripts/scripts/quests"),
        ("global", "globalevents/scripts/quests"),
    )
    found: list[tuple[str, Path]] = []
    for category, relative in roots:
        base = data_root / relative
        if base.is_dir():
            found.extend((category, path) for path in sorted(base.rglob("*.lua")))
    return found


def target_selectors(data_root: Path) -> dict[str, set[str]]:
    result: dict[str, set[str]] = defaultdict(set)
    # RevScriptSys commonly registers with `action:aid(...)`, while some
    # project helpers use `action.aid(...)`; recognize both forms.
    pattern = re.compile(r"[:.]\s*(aid|uid|id)\s*\(\s*(\d+)")
    helper_pattern = re.compile(
        r"\w+\s*\(\s*['\"](aid|uid|id)['\"]\s*,\s*(\d+)"
    )
    field_pattern = re.compile(r"\b(aid|uid|itemid)\s*=\s*(\d+)")
    table_loop = re.compile(r"for\s+(aid|uid|id)\s+in\s+pairs\s*\(\s*(\w+)\s*\)")
    numeric_key = re.compile(r"\[(\d+)\]\s*=")
    scripts_root = data_root / "scripts"
    if not scripts_root.is_dir():
        return result
    for path in scripts_root.rglob("*.lua"):
        text = path.read_text(encoding="utf-8", errors="replace")
        rel = path.relative_to(data_root).as_posix()
        bindings = pattern.findall(text) + helper_pattern.findall(text)
        bindings.extend(("id" if selector == "itemid" else selector, value)
                        for selector, value in field_pattern.findall(text))
        for variable, table_name in table_loop.findall(text):
            table = re.search(
                rf"local\s+{re.escape(table_name)}\s*=\s*\{{(.*?)\n\}}",
                text,
                re.DOTALL,
            )
            if table:
                bindings.extend((variable, value) for value in numeric_key.findall(table.group(1)))
        for selector, value in bindings:
            result[f"{selector}:{value}"].add(rel)
    return result


def write_csv(path: Path, columns: tuple[str, ...], rows: list[dict[str, str]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8-sig") as stream:
        writer = csv.DictWriter(stream, fieldnames=columns)
        writer.writeheader()
        writer.writerows(rows)


def normalized_name(value: str) -> str:
    return re.sub(r"[^a-z0-9]", "", value.lower())


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source-data", type=Path, required=True)
    parser.add_argument("--target-data", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--spawns", type=Path)
    args = parser.parse_args()

    bindings = selector_bindings(args.source_data)
    selectors_by_script: dict[tuple[str, str], set[str]] = defaultdict(set)
    for binding, scripts in bindings.items():
        category, selector = binding.split(":", 1)
        key, value = selector.split("=", 1)
        selector_kind = {"actionid": "aid", "fromaid": "aid", "toaid": "aid",
                         "uniqueid": "uid", "fromuid": "uid", "touid": "uid",
                         "itemid": "id", "fromid": "id", "toid": "id"}.get(key)
        if selector_kind is None:
            continue
        for script in scripts:
            selectors_by_script[(category, script)].add(f"{selector_kind}:{value}")

    target = target_selectors(args.target_data)
    rows: list[dict[str, str]] = []
    for category, path in source_files(args.source_data):
        rel = path.relative_to(args.source_data).as_posix()
        text = path.read_text(encoding="utf-8", errors="replace")
        source_selectors = sorted(selectors_by_script.get((category, rel), set()))
        matched = sorted({
            target_file
            for selector in source_selectors
            for target_file in target.get(selector, set())
        })
        rows.append({
            "category": category,
            "source_file": rel,
            "source_bytes": str(path.stat().st_size),
            "xml_selectors": " | ".join(source_selectors),
            "legacy_api_calls": " | ".join(sorted(set(LEGACY_API.findall(text)))),
            "target_selector_candidates": " | ".join(matched),
            "historical_scope": "verify against 8.60 index and guide",
            "port_status": "not ported by this inventory",
        })

    columns = (
        "category", "source_file", "source_bytes", "xml_selectors",
        "legacy_api_calls", "target_selector_candidates", "historical_scope",
        "port_status",
    )
    write_csv(args.output / "source-scripts.csv", columns, rows)

    npc_rows = []
    npc_root = args.source_data / "npc/scripts"
    npc_xml_root = args.source_data / "npc"
    target_npc_root = args.target_data / "npc/crystalserver"
    registered_scripts: dict[str, list[str]] = defaultdict(list)
    if npc_xml_root.is_dir():
        for definition in npc_xml_root.glob("*.xml"):
            root = xml_root(definition)
            if root is None:
                continue
            script_name = root.attrib.get("script")
            if script_name:
                registered_scripts[Path(script_name.replace("\\", "/")).name.casefold()].append(
                    root.attrib.get("name", definition.stem)
                )
    spawn_path = args.spawns or (args.target_data / "world/OTMap-spawn.xml")
    map_npc_spawns: dict[str, list[str]] = defaultdict(list)
    spawn_root = xml_root(spawn_path)
    if spawn_root is not None:
        for spawn in spawn_root.findall("spawn"):
            center = tuple(int(spawn.attrib.get(axis, "0")) for axis in ("centerx", "centery", "centerz"))
            for npc in spawn.findall("npc"):
                name = npc.attrib.get("name", "")
                x = center[0] + int(npc.attrib.get("x", "0"))
                y = center[1] + int(npc.attrib.get("y", "0"))
                # TFS uses x/y as offsets, but an NPC's optional z is an
                # absolute floor; if omitted, it inherits centerz.
                z = int(npc.attrib["z"]) if "z" in npc.attrib else center[2]
                map_npc_spawns[normalized_name(name)].append(
                    f"{name}@{x},{y},{z}"
                )
    target_npcs: dict[str, list[str]] = defaultdict(list)
    if target_npc_root.is_dir():
        for target_path in target_npc_root.rglob("*.lua"):
            target_rel = target_path.relative_to(args.target_data).as_posix()
            target_text = target_path.read_text(encoding="utf-8", errors="replace")
            declared_names = re.findall(
                r"(?:internalNpcName|npcConfig\.name)\s*=\s*['\"]([^'\"]+)['\"]",
                target_text,
            )
            for name in {target_path.stem, *declared_names}:
                target_npcs[normalized_name(name)].append(target_rel)
    if npc_root.is_dir():
        for path in sorted(npc_root.rglob("*.lua")):
            text = path.read_text(encoding="utf-8", errors="replace")
            if QUEST_MARKERS.search(text):
                # Unregistered legacy Lua files are not known NPC definitions;
                # their filename alone must not create a map binding.
                source_names = registered_scripts.get(path.name.casefold(), [])
                map_positions = sorted({
                    pos
                    for name in source_names
                    for pos in map_npc_spawns.get(normalized_name(name), [])
                })
                target_candidates = sorted({
                    target_file
                    for name in source_names
                    for target_file in target_npcs.get(normalized_name(name), [])
                })
                target_paths = " | ".join(sorted(target_candidates))
                if not target_candidates:
                    target_class = "missing"
                else:
                    target_dirs = {candidate.split("/")[2] for candidate in target_candidates}
                    if "quests" in target_dirs:
                        target_class = "quest-counterpart"
                    elif "shops" in target_dirs:
                        target_class = "shop-counterpart"
                    elif "travel" in target_dirs:
                        target_class = "travel-counterpart"
                    elif "services" in target_dirs:
                        target_class = "service-counterpart"
                    else:
                        target_class = "other-counterpart"
                npc_rows.append({
                    "source_file": path.relative_to(args.source_data).as_posix(),
                    "source_bytes": str(path.stat().st_size),
                    "source_npc_definition": " | ".join(registered_scripts.get(path.name.casefold(), [])),
                    "source_xml_bound": str(bool(registered_scripts.get(path.name.casefold()))).lower(),
                    "map_spawn_count": str(len(map_positions)),
                    "map_spawn_positions": " | ".join(map_positions),
                    "legacy_api_calls": " | ".join(sorted(set(LEGACY_API.findall(text)))),
                    "target_npc_candidates": target_paths,
                    "target_class": target_class,
                    "migration_status": "pending historical and behavior review",
                    "manual_review": "name/path match is only a candidate; compare dialogue, requirements, storage, rewards and 8.60 behavior",
                })
    write_csv(args.output / "npc-script-candidates.csv", (
        "source_file", "source_bytes", "source_npc_definition", "source_xml_bound",
        "map_spawn_count", "map_spawn_positions",
        "legacy_api_calls", "target_npc_candidates",
        "target_class", "migration_status", "manual_review"
    ), npc_rows)

    quest_xml = xml_root(args.source_data / "XML/quests.xml")
    quest_count = len(quest_xml.findall("quest")) if quest_xml is not None else 0
    target_count = len(list((args.target_data / "scripts/quests/alkurius").rglob("*.lua"))) \
        if (args.target_data / "scripts/quests/alkurius").is_dir() else 0
    summary = [
        "# Inventario inicial de referencia Alkuriuis / Mateuz",
        "",
        "Este inventario es estático. La coincidencia por AID/UID solo propone archivos candidatos; no confirma que una mecánica esté migrada ni que sea original de 8.60.",
        "",
        f"- Scripts fuente de acciones de quest: {sum(row['category'] == 'action' for row in rows)}",
        f"- Scripts fuente de movimientos de quest: {sum(row['category'] == 'movement' for row in rows)}",
        f"- Scripts fuente de eventos de criatura: {sum(row['category'] == 'creature' for row in rows)}",
        f"- Scripts fuente de eventos globales: {sum(row['category'] == 'global' for row in rows)}",
        f"- Scripts de NPC candidatos por referencias a quest/storage: {len(npc_rows)}",
        f"- Candidatos enlazados desde un XML de NPC Alkuriuis: {sum(row['source_xml_bound'] == 'true' for row in npc_rows)}",
        f"- Scripts candidatos sin registro XML fuente: {sum(row['source_xml_bound'] == 'false' for row in npc_rows)} (no asumir que el mapa los usa)",
        f"- Candidatos presentes en spawns NPC del mapa actual: {sum(int(row['map_spawn_count']) > 0 for row in npc_rows)}",
        f"- Candidatos con contraparte por nombre o alias Mateuz: {sum(bool(row['target_npc_candidates']) for row in npc_rows)} (no equivale a una misión validada)",
        f"- Candidatos con contraparte en carpeta de quests Mateuz: {sum(row['target_class'] == 'quest-counterpart' for row in npc_rows)} (clasificación por ruta, aún requiere cotejo 8.60)",
        f"- Contrapartes en tiendas/viajes/servicios/otras rutas: {sum(row['target_class'] != 'quest-counterpart' for row in npc_rows)}",
        f"- Definiciones de Quest Log legadas parseables: {quest_count}",
        f"- Módulos ya agrupados bajo data/scripts/quests/alkurius: {target_count}",
        "",
        "## Archivos",
        "",
        "- `source-scripts.csv`: cada script ligado a un XML legacy, sus selectores y llamadas de API antigua.",
        "- `npc-script-candidates.csv`: NPC fuente con marcadores amplios, contraparte normalizada, clase de carpeta Mateuz y estado pendiente. Las coincidencias de nombre no representan quests confirmadas.",
        "",
        "Siguiente paso: unir cada fila con el índice y guía histórica 8.60, el registro AID/UID del mapa y un handler Mateuz. Ningún candidato se considera `completado` por aparecer en este reporte.",
    ]
    (args.output / "README.md").write_text("\n".join(summary) + "\n", encoding="utf-8")
    print("\n".join(summary[4:12]))


if __name__ == "__main__":
    main()
