"""Observe the existing stdout of Global and write a public raid snapshot."""

import argparse
import json
import os
import re
import socket
import sys
import tempfile
import time
from pathlib import Path

from boosted_status import get_boosted, public_modulus


DEFAULT_CONFIG = Path(__file__).resolve().parents[1] / "forgottenserver-downgrade-1.8-8.60-main/config.lua"
ANNOUNCEMENT = b'[INFO    ] > Broadcasted message: "Dragons are attacking in Dragons Mountain!".'
SPAWN_ATTEMPT = re.compile(rb"\[WARNING \] Area spawn could not place monster (?:Dragon|Dragon Hatchling|Dragon Lord|Dragon Lord Hatchling) after \d+ tries")
CLOSURE = re.compile(rb"\[INFO    \] \[Raid\] Saved \d+ generated monsters in \d+ spawn blocks to [^\r\n]*[/\\]dragonsMountainSpawn\.xml")
SHUTDOWN = re.compile(rb"\[INFO    \] (?:SHUTTING DOWN|Starting shutdown sequence\.\.\.|Shutdown complete\.|\[Raids\] Shutdown completed)")
SAVE_ERROR = re.compile(rb"\[ERROR   \] \[Error - Raid::saveSpawnFile\] ")
BOOST_CHANGE = re.compile(rb"\[INFO    \] (?:>> )?Boosted Creature (?:changed to|restored): ([A-Za-z][A-Za-z '-]{0,63})")
MAX_READ = 512 * 1024
MAX_RECOVERY = 4 * 1024 * 1024
# The current five spawn stages run one second apart after the announcement.
# This extra time bounds how long an unresolved signal can appear on the web.
OBSERVATION_LIMIT = 8.0


class RaidObserver:
    def __init__(self, log, server_name):
        self.log = log
        self.online_banner = (server_name + " — SERVER ONLINE").encode()
        self.identity = None
        self.offset = 0
        self.signature = b""
        self.pending = b""
        self.ready = False
        self.phase = None
        self.boost = None
        self.server_boost = None
        self.deadline = 0.0
        self.connected = False

    def read(self, connected, now):
        if not connected or not self.connected:
            self.phase = None
        if self.connected and not connected:
            self.boost = None
            self.server_boost = None
        self.connected = connected
        try:
            with self.log.open("rb") as stream:
                stat = os.fstat(stream.fileno())
                identity = (stat.st_dev, stat.st_ino)
                if identity == self.identity and len(self.signature) <= self.offset <= stat.st_size:
                    stream.seek(self.offset - len(self.signature))
                    continuous = stream.read(len(self.signature)) == self.signature
                else:
                    continuous = False
                if not continuous or stat.st_size - self.offset > MAX_READ:
                    # Recover the latest boost of this run. Earlier raids are never live.
                    start = max(0, stat.st_size - MAX_RECOVERY)
                    stream.seek(0)
                    startup = stream.read(min(start, MAX_READ)) if start else b""
                    stream.seek(start)
                    recent = stream.read(MAX_RECOVERY)
                    last_online = recent.rfind(self.online_banner)
                    last_shutdown = max((match.start() for match in SHUTDOWN.finditer(recent)), default=-1)
                    self.ready = last_online > last_shutdown or (
                        last_online == last_shutdown == -1 and self.online_banner in startup
                    )
                    self.phase = None
                    self.boost = None
                    self.pending = recent[recent.rfind(b"\n") + 1:][-1024:]
                    if self.ready:
                        complete = recent[:recent.rfind(b"\n") + 1]
                        active_log = complete[last_online:] if last_online >= 0 else startup + b"\n" + complete
                        if last_online < 0:
                            active_log = active_log[active_log.rfind(self.online_banner):]
                        for line in reversed(active_log.splitlines()):
                            if latest := BOOST_CHANGE.fullmatch(line.strip()):
                                self.boost = latest[1].decode("ascii")
                                break
                else:
                    recent = stream.read(MAX_READ)
                    data = self.pending + recent
                    pieces = data.split(b"\n")
                    self.pending = pieces.pop()[-1024:]
                    for line in pieces:
                        self.observe(line.strip(), now)
                self.identity = identity
                self.offset = stream.tell()
                if recent:
                    self.signature = (self.signature + recent)[-64:] if continuous else recent[-64:]
                elif not continuous:
                    self.signature = b""
        except OSError:
            self.identity = None
            self.ready = False
            self.phase = None
            self.boost = None
        if self.phase and now >= self.deadline:
            self.phase = None

    def observe(self, line, now):
        boost = BOOST_CHANGE.fullmatch(line)
        if boost:
            self.boost = boost[1].decode("ascii")
            self.server_boost = None
        elif self.online_banner in line:
            self.ready = True
            self.phase = None
        elif SHUTDOWN.fullmatch(line):
            self.ready = False
            self.phase = None
            self.boost = None
            self.server_boost = None
        elif self.phase and (CLOSURE.fullmatch(line) or SAVE_ERROR.match(line)):
            self.phase = None
        elif self.connected and self.ready:
            if line == ANNOUNCEMENT:
                self.phase = "announced"
                self.deadline = now + OBSERVATION_LIMIT
            elif self.phase and now < self.deadline and SPAWN_ATTEMPT.fullmatch(line):
                self.phase = "executing"

    def snapshot(self, now):
        state = "watching" if self.ready else "unavailable"
        if not self.connected:
            state = "offline"
        name = self.server_boost or (self.boost if state == "watching" else None)
        return {
            "observedAt": round(now * 1000),
            "state": state,
            "boosted": {"name": name, "source": "server" if self.server_boost else "log"}
            if state != "offline" and name else None,
            "raid": {
                "phase": self.phase,
                "expiresAt": round(self.deadline * 1000),
            } if state == "watching" and self.phase else None,
        }


def read_status_settings(path):
    values = {}
    for line in path.read_text(encoding="utf-8-sig").splitlines():
        field = re.fullmatch(
            r'\s*(ip|serverName|statusProtocolPort|loginProtocolPort|astraClientOnly)\s*=\s*'
            r'(?:"([^"\r\n]+)"|(\d+|true|false))\s*(?:--.*)?', line
        )
        if field:
            values[field[1]] = field[2] or field[3]
    if not {"ip", "serverName", "statusProtocolPort"} <= values.keys():
        raise ValueError("Faltan ip, serverName o statusProtocolPort en la configuración de Global.")
    return values


def port_open(host, port):
    try:
        with socket.create_connection((host, port), timeout=0.35):
            return True
    except OSError:
        return False


def write_snapshot(path, value):
    # The private directory contains only this web service's outputs.
    with tempfile.NamedTemporaryFile(dir=path.parent, suffix=".tmp", delete=False, mode="w", encoding="utf-8") as stream:
        temporary = Path(stream.name)
        json.dump(value, stream, separators=(",", ":"))
    try:
        temporary.replace(path)
    finally:
        temporary.unlink(missing_ok=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    stack = Path(os.environ.get("LOCALAPPDATA", tempfile.gettempdir())) / "Server860Stack"
    parser.add_argument("--config", type=Path, default=DEFAULT_CONFIG)
    parser.add_argument("--log", type=Path,
                        default=Path(os.environ.get("GLOBAL_ATLAS_RAID_LOG_DIR") or stack) / "tfs.out.log")
    parser.add_argument("--snapshot", type=Path,
                        default=Path(os.environ.get("GLOBAL_ATLAS_RAID_STATE") or stack / "atlas-web/raid-status.json"))
    args = parser.parse_args()
    config = read_status_settings(args.config)
    host = config["ip"]
    port = int(config["statusProtocolPort"])
    login_port = int(config.get("loginProtocolPort", port))
    modulus = None
    if config.get("astraClientOnly") != "true":
        try:
            modulus = public_modulus()
        except (OSError, ValueError):
            print("Consulta de boost sin clave pública compatible. Se usará el registro.", file=sys.stderr)
    args.snapshot.parent.mkdir(parents=True, exist_ok=True)
    observer = RaidObserver(args.log, config["serverName"])
    next_signal = next_heartbeat = next_boost = 0.0
    observed_state = None
    observed_boost = None
    connected = False
    protocol_supported = True
    while True:
        tick = time.monotonic()
        if tick >= next_signal:
            connected = port_open(host, port)
            next_signal = tick + 1.0
            if not connected:
                next_boost = 0.0
                protocol_supported = True
        now = time.time()
        observer.read(connected, now)
        boost_changed = observer.boost and observer.boost != observed_boost and observer.server_boost is None
        if modulus and connected and protocol_supported and (tick >= next_boost or boost_changed):
            try:
                observer.server_boost = get_boosted(host, login_port, modulus)
            except OSError:
                observer.server_boost = None
                next_boost = tick + 60.0
            except ValueError:
                # Avoid repeating requests to a running build that does not implement this status.
                observer.server_boost = None
                protocol_supported = False
            else:
                next_boost = tick + 10.0
        observed_boost = observer.boost
        snapshot = observer.snapshot(now)
        state = (snapshot["state"], snapshot["raid"], snapshot["boosted"])
        if state != observed_state or tick >= next_heartbeat:
            try:
                write_snapshot(args.snapshot, snapshot)
            except PermissionError:
                # Windows can briefly hold the old snapshot open during a web read.
                pass
            else:
                observed_state = state
                next_heartbeat = tick + 1.0
        time.sleep(0.20)


if __name__ == "__main__":
    main()
