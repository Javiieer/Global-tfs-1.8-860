#!/usr/bin/env python3
"""Remove documented non-classic NPC spawns without rewriting monster entries."""
import argparse
import csv
import hashlib
import html
from pathlib import Path
import re
import tempfile
import xml.etree.ElementTree as ET

from auditar import ROOT, csv_file

HERE = Path(__file__).resolve().parent
RESULTS = HERE / "resultados"
SPAWN = ROOT / "data/world/OTMap-spawn.xml"
BLOCK = re.compile(rb"(?m)^[ \t]*<spawn(?=[ \t])[^>]*>(.*?)^[ \t]*</spawn>[ \t]*(?:\r?\n|$)", re.S)
NPC_LINE = re.compile(rb'(?m)^[ \t]*<npc(?=[ \t])[^>]*?\bname="([^"]+)"[^>]*?/>[ \t]*(?:\r?\n|$)')


def index(raw):
    npcs, monsters = [], []
    for spawn in ET.fromstring(raw):
        parent = tuple(sorted(spawn.attrib.items()))
        for child in spawn:
            actor = (parent, tuple(sorted(child.attrib.items())))
            if child.tag == "npc":
                npcs.append(actor)
            elif child.tag == "monster":
                monsters.append(actor)
    return npcs, monsters


def name(actor):
    return dict(actor[1])["name"].casefold()


def coordinates(actor):
    spawn, npc = map(dict, actor)
    return (
        int(spawn["centerx"]) + int(npc.get("x", 0)),
        int(spawn["centery"]) + int(npc.get("y", 0)),
        int(npc.get("z", spawn["centerz"])),
    )


def filter_spawns(raw, excluded):
    before_npcs, before_monsters = index(raw)

    def filter_npc(match):
        display_name = html.unescape(match[1].decode("utf-8"))
        return b"" if display_name.casefold() in excluded else match[0]

    def filter_group(match):
        old = match[1]
        cleaned = NPC_LINE.sub(filter_npc, old)
        if cleaned != old and not cleaned.strip():
            return b""
        return match[0][:match.start(1) - match.start()] + cleaned + match[0][match.end(1) - match.start():]

    revised = BLOCK.sub(filter_group, raw)
    after_npcs, after_monsters = index(revised)
    retained = [actor for actor in before_npcs if name(actor) not in excluded]
    if after_npcs != retained or after_monsters != before_monsters:
        raise ValueError("El XML no conservó exactamente los NPC autorizados y los monstruos.")
    removed = [actor for actor in before_npcs if name(actor) in excluded]
    return revised, removed, len(before_npcs), len(before_monsters)


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def replace(path, raw):
    with tempfile.TemporaryDirectory(dir=path.parent) as directory:
        staged = Path(directory) / path.name
        staged.write_bytes(raw)
        staged.replace(path)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--apply", action="store_true", help="Aplica el plan tras guardar un respaldo")
    args = parser.parse_args()

    with (HERE / "npc-excluidos.csv").open(encoding="utf-8-sig", newline="") as stream:
        excluded = {row["npc"].casefold(): row for row in csv.DictReader(stream)}

    files = [SPAWN]
    copy = RESULTS / "copia-clasica" / SPAWN.name
    if copy.is_file():
        files.append(copy)
    plans = []
    rows = []
    log = []
    for path in files:
        original = path.read_bytes()
        revised, removed, npc_count, monster_count = filter_spawns(original, excluded)
        for actor in removed:
            detail = excluded[name(actor)]
            rows.append((path.relative_to(ROOT).as_posix(), detail["npc"], *coordinates(actor),
                         detail["criterio"], detail["evidencia"]))
        log.append(f"{path.relative_to(ROOT)}: NPC {npc_count} -> {npc_count - len(removed)}; "
                   f"monstruos preservados {monster_count}; retirados {len(removed)}")
        log.append(f"SHA256 antes {sha(original)} | después {sha(revised)}")
        plans.append((path, original, revised))

    if args.apply:
        backups = RESULTS / "respaldos-spawns"
        backups.mkdir(parents=True, exist_ok=True)
        for path, original, revised in plans:
            if original == revised:
                continue
            if path.read_bytes() != original:
                raise ValueError(f"El archivo cambió durante la auditoría: {path}")
            backup = backups / f"{path.stem}-{sha(original)[:16]}.xml"
            if backup.exists() and backup.read_bytes() != original:
                raise ValueError(f"El respaldo existente difiere: {backup}")
            if not backup.exists():
                backup.write_bytes(original)
            replace(path, revised)
            assert path.read_bytes() == revised

    suffix = "" if args.apply else "-vista-previa"
    report = RESULTS / f"npc-retirados{suffix}.csv"
    summary = RESULTS / f"limpieza-npc{suffix}.log"
    if rows or not report.exists():
        csv_file(report, ("archivo", "npc", "x", "y", "z", "criterio", "evidencia"), rows)
        summary.write_text("\n".join(log) + "\n", encoding="utf-8")
    print("\n".join(log))


if __name__ == "__main__":
    main()
