"""Turn a Mateuz tile export and route requests into Astra waypoints."""

import argparse
from collections import deque
from dataclasses import dataclass
import json
from pathlib import Path
import re


DOWN, NORTH, SOUTH, EAST, WEST, SOUTH_ALT, EAST_ALT = (1 << i for i in range(7))
NEIGHBORS = ((0, 0), (0, -1), (1, 0), (0, 1), (-1, 0),
             (-1, 1), (1, 1), (-1, -1), (1, -1))
UPSTAIRS_OFFSETS = ((0, 1), (0, -1), (1, 0), (-1, 0),
                    (-1, 1), (1, 1), (-1, -1), (1, -1))
LADDERS = {1948, 1968, 5542}
USE_DOWN = {435, 1931}


@dataclass(frozen=True)
class Tile:
    ground: int
    blocked: bool
    flags: int
    rope_spot: bool
    items: tuple
    height: int


def read_tiles(path):
    tiles = {}
    with path.open(encoding="utf-8") as stream:
        for line in stream:
            x, y, z, ground, blocked, flags, rope, extras = line.rstrip("\n").split("\t")
            items, height = extras.split("|")
            tiles[int(x), int(y), int(z)] = Tile(
                int(ground), bool(int(blocked)), int(flags), bool(int(rope)),
                tuple(map(int, items.split(","))) if items else (), int(height)
            )
    return tiles


class WalkableMap:
    def __init__(self, tiles, open_tiles, avoid_tiles):
        self.tiles = tiles
        self.open_tiles = set(open_tiles)
        self.avoid_tiles = set(avoid_tiles)

    def floor_flags(self, pos):
        tile = self.tiles.get(pos)
        return tile.flags if tile else 0

    def walkable(self, pos):
        tile = self.tiles.get(pos)
        return bool(tile and pos not in self.avoid_tiles and (not tile.blocked or pos in self.open_tiles)
                    and tile.ground not in {593, 594})

    def destination(self, pos):
        x, y, z = pos
        flags = self.floor_flags(pos)
        if flags & DOWN:
            z += 1
            if self.floor_flags((x, y - 1, z)) & SOUTH_ALT:
                return x, y - 2, z
            if self.floor_flags((x - 1, y, z)) & EAST_ALT:
                return x - 2, y, z
            below = self.floor_flags((x, y, z))
            return (x - bool(below & EAST) + bool(below & WEST) - 2 * bool(below & EAST_ALT),
                    y + bool(below & NORTH) - bool(below & SOUTH) - 2 * bool(below & SOUTH_ALT), z)
        if flags:
            return (x + bool(flags & EAST) - bool(flags & WEST) + 2 * bool(flags & EAST_ALT),
                    y - bool(flags & NORTH) + bool(flags & SOUTH) + 2 * bool(flags & SOUTH_ALT), z - 1)
        return pos

    def upstairs(self, pos):
        x, y, z = pos
        return next(((x + dx, y + dy, z - 1) for dx, dy in UPSTAIRS_OFFSETS
                     if self.walkable((x + dx, y + dy, z - 1))), None)

    def edges(self, pos):
        x, y, z = pos
        for dx, dy in NEIGHBORS:
            via = x + dx, y + dy, z
            if via != pos and self.walkable(via):
                end = self.destination(via)
                if self.walkable(end):
                    yield "walk", via, end, 0
            tile = self.tiles.get(via)
            if not tile or via in self.avoid_tiles:
                continue
            if tile.rope_spot:
                end = self.upstairs(via)
                if end:
                    yield "rope", via, end, tile.ground
            for item in tile.items:
                if item in LADDERS:
                    end = self.upstairs(via)
                    if end:
                        yield "use", via, end, item
                if item in USE_DOWN:
                    end = via[0], via[1], z + 1
                    if self.walkable(end):
                        yield "use", via, end, item

        # Mateuz also steps across tile edges using stacked height.
        for dx, dy in UPSTAIRS_OFFSETS[:4]:
            via = x + dx, y + dy, z
            upper, lower = (via[0], via[1], z - 1), (via[0], via[1], z + 1)
            if (z != 8 and self.tiles[pos].height >= 3 and (x, y, z - 1) not in self.tiles
                    and self.walkable(upper) and not self.floor_flags(upper)):
                yield "walk", via, upper, 0
            if z != 7 and via not in self.tiles and self.walkable(lower) and self.tiles[lower].height >= 3:
                end = self.destination(lower)
                if self.walkable(end):
                    yield "walk", via, end, 0

    def route(self, start, end):
        if not self.walkable(start) or not self.walkable(end):
            raise ValueError(f"Start or destination missing from walkable tiles: {start} -> {end}")
        pending = deque([start])
        previous = {start: None}
        while pending:
            pos = pending.popleft()
            if pos == end:
                result = []
                while previous[pos]:
                    pos, edge = previous[pos]
                    result.append(edge)
                return list(reversed(result))
            for edge in self.edges(pos):
                destination = edge[2]
                if destination not in previous:
                    previous[destination] = (pos, edge)
                    pending.append(destination)
        raise ValueError(f"No route from {start} to {end} with the specified tiles.")


def compress(edges, start, stride):
    result = []
    index = 0
    while index < len(edges):
        kind, via, end, item = edges[index]
        delta = tuple(b - a for a, b in zip(start, end))
        size = 1
        if kind == "walk" and via == end and delta[2] == 0:
            while size < stride and index + 1 < len(edges):
                next_kind, next_via, next_end, next_item = edges[index + 1]
                if (next_kind != "walk" or next_via != next_end
                        or tuple(b - a for a, b in zip(end, next_end)) != delta):
                    break
                kind, via, end, item = next_kind, next_via, next_end, next_item
                index += 1
                size += 1
        result.append((kind, via, end, item))
        start = end
        index += 1
    return result


def lua_route(edges):
    lines = []
    for kind, via, end, item in edges:
        lines.append('    { "%s", {%s}, {%s}, %d },' % (
            kind, ",".join(map(str, via)), ",".join(map(str, end)), item))
    return "\n".join(lines)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("tiles", type=Path)
    parser.add_argument("requests", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    if args.output.resolve() in {args.tiles.resolve(), args.requests.resolve()}:
        parser.error("Choose a route output separate from the tile export and route requests.")
    tiles = read_tiles(args.tiles)
    requests = json.loads(args.requests.read_text(encoding="utf-8"))
    variable = requests["luaName"]
    if not re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*", variable):
        parser.error("Invalid luaName")
    output = [f"local {variable} = {{"]
    for name, spec in requests["routes"].items():
        if not re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*", name):
            parser.error(f"Invalid route name {name}")
        start, end = tuple(spec["start"]), tuple(spec["end"])
        terrain = WalkableMap(tiles, map(tuple, spec.get("open", [])), map(tuple, spec.get("avoid", [])))
        stride = spec.get("stride", 1)
        if type(stride) is not int or stride < 1:
            parser.error(f"{name}: stride must be a positive integer")
        try:
            waypoints = compress(terrain.route(start, end), start, stride)
        except ValueError as error:
            parser.error(f"{name}: {error}")
        output.extend([f"  {name} = {{", lua_route(waypoints), "  },"])
        print(f"{name}: {len(waypoints)} waypoints")
    output.append("}")
    args.output.write_text("\n".join(output) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
