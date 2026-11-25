"""Inventory action IDs and unique IDs from the entire ClientID OTBM."""

import argparse
from collections import Counter
import csv
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "quest-audit"))
from auditar import map_tags


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("map", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    if args.map.resolve() == args.output.resolve():
        parser.error("Choose an output separate from the OTBM.")
    rows = map_tags(args.map)
    counts = Counter(uid for _, _, uid, _, _, _ in rows if uid)
    with args.output.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.writer(stream)
        writer.writerow(("item_id", "action_id", "unique_id", "x", "y", "z", "unique_id_occurrences"))
        for item, action, uid, x, y, z in rows:
            writer.writerow((item, action, uid, x, y, z, counts.get(uid, 0)))
    print(f"{len(rows)} tagged objects; {sum(count > 1 for count in counts.values())} reused unique IDs")


if __name__ == "__main__":
    main()
