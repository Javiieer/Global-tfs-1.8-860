"""Restore the Student Book box on the Mateuz ClientID map."""

import argparse
from pathlib import Path
import re
import struct
from tempfile import TemporaryDirectory

from auditar import MARKER

POSITION = (32097, 32187, 8)
# Box 2473, UID 64135, containing Your Student Book 7879.
CHEST_NODE = bytes.fromhex("fe06a9090587fafe06c71effff")
DEFAULT_MAP = Path(__file__).resolve().parents[2] / "data/world/OTMap-ClientID.otbm"
UNESCAPE = re.compile(rb"\xfd([\xfd-\xff])")


def academy_tile(data):
    if data[:4] not in (b"OTBM", b"\0\0\0\0"):
        raise ValueError("Unrecognized OTBM header.")
    stack = []
    start = escaped = None
    for match in MARKER.finditer(data, 4):
        index = match.start()
        if escaped == index:
            continue
        marker = data[index]
        if marker == 253:
            escaped = index + 1
            continue
        if start is not None:
            # Only area and tile nodes carry positions. Other node types
            # still need a stack entry so their closing markers stay paired.
            kind = data[start + 1]
            area = stack[-1][1] if stack else None
            position = None
            if kind in (4, 5):
                payload = UNESCAPE.sub(rb"\1", data[start + 1:index])
                if kind == 4:
                    area = struct.unpack_from("<HHB", payload, 1)
                elif kind == 5:
                    position = (area[0] + payload[1], area[1] + payload[2], area[2])
            stack.append((start, area, position, index))
            start = None
        if marker == 254:
            start = index
        else:
            node_start, _, position, payload_end = stack.pop()
            if position == POSITION:
                # The untouched tile uses inline ground 7598. Refuse to
                # append over any editor additions or an unexpected ground.
                header = UNESCAPE.sub(rb"\1", data[node_start + 1:payload_end])
                if header[3:] != bytes.fromhex("09ae1d"):
                    raise ValueError("Unexpected Academy tile attributes.")
                return payload_end, index
    raise ValueError("Academy tile not found.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("map", nargs="?", type=Path, default=DEFAULT_MAP)
    args = parser.parse_args()
    path = args.map.resolve()
    original = path.read_bytes()
    start, end = academy_tile(original)
    if original[start:end] == CHEST_NODE:
        print("Student Book already present at 32097,32187,8.")
        return
    if start != end:
        raise SystemExit("The Academy tile already contains objects. The input was left untouched.")
    if CHEST_NODE in original:
        raise SystemExit("The Student Book chest already occurs elsewhere. The input was left untouched.")

    patched = original[:end] + CHEST_NODE + original[end:]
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
