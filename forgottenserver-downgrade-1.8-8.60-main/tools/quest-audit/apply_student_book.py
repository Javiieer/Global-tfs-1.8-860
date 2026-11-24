"""Apply the Student Book map patch to the supported Mateuz ClientID map."""

import argparse
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

BASE_SHA = "60d7cb3235272c1915d1c85164321f18db9d6514924669b7a47afef2e115b492"
PATCHED_SHA = "8a46d80c68904960be8c7f37aab9039baba3246898b1d47d02cd3e898308f4ae"
# Insert the box (2473, UID 64135) with book 7879 before the tile closes.
TILE_END_OFFSET = 33_869_124
CHEST_NODE = bytes.fromhex("fe06a9090587fafe06c71effff")
DEFAULT_MAP = Path(__file__).resolve().parents[2] / "data/world/OTMap-ClientID.otbm"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("map", nargs="?", type=Path, default=DEFAULT_MAP)
    args = parser.parse_args()
    path = args.map.resolve()
    original = path.read_bytes()
    digest = sha256(original).hexdigest()
    if digest == PATCHED_SHA:
        print("Student Book already present at 32097,32187,8.")
        return
    if digest != BASE_SHA:
        raise SystemExit("Unsupported map revision. The input was left untouched.")

    patched = original[:TILE_END_OFFSET] + CHEST_NODE + original[TILE_END_OFFSET:]
    if sha256(patched).hexdigest() != PATCHED_SHA:
        raise SystemExit("Unexpected patch result. The input was left untouched.")
    with TemporaryDirectory(dir=path.parent) as directory:
        staged = Path(directory) / path.name
        staged.write_bytes(patched)
        backup = path.with_name(path.name + ".student-book.bak")
        with backup.open("xb") as stream:
            stream.write(original)
        staged.replace(path)
    print(f"Student Book added at 32097,32187,8. Backup: {backup}")


if __name__ == "__main__":
    main()
