"""Inventory action IDs and unique IDs from the entire ClientID OTBM."""

import argparse
from collections import Counter, defaultdict
import csv
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "quest-audit"))
from auditar import map_tags


def write_sectors(path, rows, duplicates, size):
    sectors = defaultdict(Counter)
    for _, action, uid, x, y, z in rows:
        sector = sectors[z, (y // size) * size, (x // size) * size]
        sector["objects"] += 1
        sector["action_tags"] += bool(action)
        sector["unique_tags"] += bool(uid)
        sector["duplicate_uid_objects"] += uid in duplicates

    columns = ("objects", "action_tags", "unique_tags", "duplicate_uid_objects")
    with path.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.writer(stream)
        writer.writerow(("min_x", "min_y", "max_x", "max_y", "z", *columns))
        for (z, y, x), counts in sorted(sectors.items()):
            writer.writerow((x, y, x + size - 1, y + size - 1, z, *(counts[key] for key in columns)))
    return len(sectors)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("map", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--sectors", type=Path, help="Write per-floor counts for sectors containing tags.")
    parser.add_argument("--sector-size", type=int, choices=(32, 64, 128, 256), default=64)
    args = parser.parse_args()
    paths = [args.map, args.output]
    if args.sectors:
        paths.append(args.sectors)
    for index, path in enumerate(paths):
        for other in paths[:index]:
            if path.resolve() == other.resolve() or (path.exists() and other.exists() and path.samefile(other)):
                parser.error("The OTBM and CSV outputs must use distinct files.")
    rows = map_tags(args.map)
    counts = Counter(uid for _, _, uid, _, _, _ in rows if uid)
    with args.output.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.writer(stream)
        writer.writerow(("item_id", "action_id", "unique_id", "x", "y", "z", "unique_id_occurrences"))
        for item, action, uid, x, y, z in rows:
            writer.writerow((item, action, uid, x, y, z, counts.get(uid, 0)))
    duplicates = {uid for uid, count in counts.items() if count > 1}
    print(f"{len(rows)} tagged objects; {len(duplicates)} reused unique IDs")
    if args.sectors:
        total = write_sectors(args.sectors, rows, duplicates, args.sector_size)
        print(f"{total} populated sectors of {args.sector_size}x{args.sector_size}, grouped by floor")


if __name__ == "__main__":
    main()
