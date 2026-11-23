"""Loopback coordinator for the Astra QuestResearch profile."""
import argparse
from collections import Counter
import csv
from datetime import datetime, timezone
from http.server import BaseHTTPRequestHandler, HTTPServer
import json
from pathlib import Path
from urllib.parse import parse_qs, urlsplit
from urllib.request import Request, urlopen

HERE = Path(__file__).resolve().parent
RESULTS = HERE / "resultados"
JOBS = {
    "One": ("Annihilator", (33225,31671,13), (33226,31671,13), 2772),
    "Two": ("Annihilator", (33217,31671,13), (33216,31671,13), 5113),
    "Three": ("Annihilator", (33229,31657,13), (33229,31656,13), 2472),
    "Four": ("Black Knight", (32813,31964,7), (32813,31964,7), 3634),
    "Five": ("Black Knight", (32824,31969,8), (32824,31969,8), 6249),
    "Six": ("Plate Armor", (33327,32182,7), (33327,32182,7), 2474),
    "Seven": ("Demon Helmet", (33330,31574,15), (33330,31574,15), 2772),
    "Eight": ("Behemoth", (33290,31715,12), (33290,31715,12), 2772),
    "Nine": ("Desert Dungeon", (32673,32086,8), (32673,32086,8), 2772),
    "Ten": ("Queen of the Banshees", (32245,31861,14), (32246,31861,14), 5113),
}
WORKERS = {f"Quest Scout {suffix}": dict(id=suffix.lower(), quest=quest, stand=stand, target=target, item=item)
           for suffix, (quest, stand, target, item) in JOBS.items()}
WORLD = "Alkurius Compat Test"
EDRON_REWARDS = {
    "One": ("behemoth-armor", "Behemoth", (33298,31658,13)),
    "Two": ("behemoth-shield", "Behemoth", (33297,31658,13)),
    "Three": ("behemoth-bag", "Behemoth", (33294,31658,13)),
    "Five": ("behemoth-halberd", "Behemoth", (33295,31658,13)),
    "Seven": ("demon-boots", "Demon Helmet", (33313,31574,15)),
    "Eight": ("demon-helmet", "Demon Helmet", (33313,31575,15)),
    "Nine": ("demon-shield", "Demon Helmet", (33313,31576,15)),
}
PORTAL_TESTS = {
    "One": ("Thais citizenship", (32369,32246,6), (32369,32241,7), None),
    "Two": ("Thais ice shrine", (32358,32242,6), (32192,31419,2), (32191,31418,2)),
    "Three": ("Thais earth shrine", (32360,32239,6), (32972,32227,7), (32971,32228,7)),
    "Four": ("Thais fire shrine", (32380,32242,6), (32911,32336,15), (32907,32337,15)),
    "Five": ("Thais energy shrine", (32377,32239,6), (33059,32716,5), (33059,32717,5)),
}
SUPPLY_TESTS = {
    "Six": ("Health Potion", 266, "health"),
    "Seven": ("Great Mana Potion", 238, "mana"),
    "Eight": ("Intense Healing Rune", 3152, "health"),
    "Nine": ("Ultimate Healing Rune", 3160, "health"),
}
GEM_TESTS = {
    "Six": ("Ice", 3029, 150, (32193,31419,2), (32194,31418,2)),
    "Seven": ("Earth", 3032, 158, (32972,32226,7), (32973,32225,7)),
    "Eight": ("Fire", 3030, 146, (32911,32337,15), (32910,32338,15)),
    "Nine": ("Energy", 3033, 156, (33059,32715,5), (33060,32714,5)),
}


def latest():
    path = RESULTS / "observaciones.jsonl"
    if not path.is_file():
        return {}
    return {row["worker"]: row for row in map(json.loads, path.read_text(encoding="utf-8").splitlines())}


def observation_status(job, report, position, items):
    if job.get("walk"):
        start = report["walkStart"]
        distance = max(abs(start[i] - job["stand"][i]) for i in (0, 1))
        if start[2] != job["stand"][2] or not 0 < distance <= 12:
            return "walk_start_invalid"
        if tuple(position) != job["stand"]:
            return "walk_incomplete"
        if job["item"] not in items:
            return "walk_target_missing"
        if report["interaction"] == "reward_and_repeat_blocked":
            return "walk_reward_verified"
        return "walk_arrived"
    if tuple(position) != job["stand"]:
        return "position_unconfirmed"
    if job.get("entry"):
        if not job.get("exit"):
            return "destination_reached"
        return "round_trip_verified" if report.get("returned") == [32369,32242,6] else "return_unconfirmed"
    if job.get("supply"):
        return "recovery_observed" if report["after"] > report["before"] else "recovery_not_observed"
    if job.get("gem"):
        costs_match = report["before"] - report["after"] == 600 and report["soulBefore"] - report["soulAfter"] == 4
        return "enchant_cost_verified" if costs_match else "enchant_cost_unconfirmed"
    return "object_visible" if job["item"] in items else "object_not_seen"


class Bridge(BaseHTTPRequestHandler):
    def log_message(self, *_):
        pass

    def reply(self, code, payload):
        data = json.dumps(payload).encode()
        self.send_response(code)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

    def do_GET(self):
        request = urlsplit(self.path)
        done = latest()
        paused = (RESULTS / "paused").exists()
        if request.path == "/next":
            worker = next((worker for worker in WORKERS if worker not in done), None)
            return self.reply(200, {"worker": worker if not paused else None, "done": len(done) == len(WORKERS)})
        worker = parse_qs(request.query).get("worker", [""])[0]
        if request.path != "/job" or worker not in WORKERS:
            return self.reply(404, {"error": "Unknown job"})
        self.reply(200, {"done": True} if worker in done else {"paused": True} if paused else WORKERS[worker])

    def do_POST(self):
        try:
            size = int(self.headers.get("Content-Length", "0"))
            if self.path != "/report" or not 0 < size <= 4096:
                raise ValueError
            report = json.loads(self.rfile.read(size))
            worker = report["worker"]
            job = WORKERS[worker]
            position, items = report["position"], report["items"]
            if items == {}:
                items = []
            if (report["job"] != job["id"] or report["world"] != WORLD
                    or not isinstance(position, list) or len(position) != 3
                    or not all(type(n) is int for n in position)
                    or not isinstance(items, list) or len(items) > 64
                    or not all(type(n) is int and 0 < n < 65536 for n in items)):
                raise ValueError
            interaction = report.get("interaction", "not_attempted")
            start = report.get("walkStart")
            if job.get("walk") and (not isinstance(start, list) or len(start) != 3
                                    or not all(type(n) is int for n in start)):
                raise ValueError
            returned = report.get("returned")
            before, after = report.get("before"), report.get("after")
            soul_before, soul_after = report.get("soulBefore"), report.get("soulAfter")
            if job.get("supply") and not all(type(value) in (int, float) and 0 <= value < 1000000
                                             for value in (before, after)):
                raise ValueError
            if job.get("gem") and not all(type(value) in (int, float) and 0 <= value < 1000000
                                          for value in (before, after, soul_before, soul_after)):
                raise ValueError
            if job.get("verify"):
                verified_interactions = ({"loot_picked_up", "loot_already_in_inventory", "no_confirmation"} if job["id"] == "rook-pick"
                                         else {"reward_and_repeat_blocked", "reward_seen", "already_claimed", "no_confirmation"})
                if interaction not in verified_interactions:
                    raise ValueError
            if not job.get("verify") and interaction != "not_attempted":
                raise ValueError
        except (KeyError, ValueError, TypeError):
            return self.reply(400, {"error": "Invalid observation"})
        rows = latest()
        if worker not in rows:
            status = observation_status(job, report, position, items)
            row = dict(utc=datetime.now(timezone.utc).isoformat(), worker=worker, job=job["id"],
                       quest=job["quest"], status=status, expected_position=job["stand"],
                       observed_position=position, target=job["target"], expected_item=job["item"],
                       visible_items=items, interaction=interaction)
            if job["id"] in ("rook-doublet", "rook-doublet-walk", "rook-banana"):
                row["willie_exchange"] = report.get("willieExchange") is True
            if job.get("amber_suite"):
                row["amber_exchange"] = report.get("amberExchange") is True if job["id"] == "rook-notebook" else None
            if job["id"] == "rook-present":
                row["seymour_exchange"] = report.get("seymourExchange") is True
            if job["id"] == "rook-pick":
                row["al_dee_exchange"] = report.get("alDeeExchange") is True
            if job.get("walk"):
                row["walk_start"] = start
            if job.get("entry"):
                row.update(entry=job["entry"], exit=job["exit"], returned=returned)
            if job.get("supply"):
                row.update(stat=job["supply"], before=before, after=after)
            if job.get("gem"):
                row.update(gem=job["gem"], mana_before=before, mana_after=after,
                           soul_before=soul_before, soul_after=soul_after)
            with (RESULTS / "observaciones.jsonl").open("a", encoding="utf-8") as stream:
                stream.write(json.dumps(row) + "\n")
            rows[worker] = row
            with (RESULTS / "clasificacion.csv").open("w", encoding="utf-8-sig", newline="") as stream:
                writer = csv.DictWriter(stream, row)
                writer.writeheader()
                writer.writerows(rows.values())
            print(f"{worker}: {status}", flush=True)
        self.reply(200, {"accepted": True})


def summary(model, rows):
    if not rows:
        raise SystemExit("Aún no hay observaciones.")
    counts = Counter(row["status"] for row in rows.values())
    labels = {
        "retry_position": "Repetir observaciones cuya posición quedó sin confirmar.",
        "check_map": "Revisar en el mapa los objetos que Astra no mostró.",
        "test_interaction": "Probar la interacción y persistencia de los objetos visibles.",
    }
    if counts["position_unconfirmed"]:
        allowed = ["retry_position"]
    elif counts["object_not_seen"]:
        allowed = ["check_map"]
    else:
        allowed = ["test_interaction"]
    schema = {"type": "object", "properties": {"priority": {"type": "string", "enum": allowed}},
              "required": ["priority"], "additionalProperties": False}
    data = json.dumps({"model": model, "prompt": "Classify the next step for these observations: " + json.dumps(counts),
                       "stream": False, "format": schema,
                       "options": {"temperature": 0, "num_predict": 48}}).encode()
    request = Request("http://127.0.0.1:11434/api/generate", data=data,
                      headers={"Content-Type": "application/json"})
    with urlopen(request, timeout=100) as response:
        proposed = json.loads(json.load(response)["response"]).get("priority")
    lines = [f"Observaciones de Astra: {len(rows)}.",
             f"Objetos visibles: {counts['object_visible']}.",
             f"Objetos no vistos: {counts['object_not_seen']}.",
             f"Posiciones sin confirmar: {counts['position_unconfirmed']}."]
    if proposed in allowed:
        lines.append(f"Prioridad clasificada por Ollama ({model}): {labels[proposed]}")
    else:
        lines.append(f"Prioridad de la auditoría: {labels[allowed[0]]}")
    (RESULTS / "ollama-borrador.txt").write_text("\n".join(lines) + "\n", encoding="utf-8")


def correlate(rows):
    source = HERE.parent / "quest-audit" / "resultados" / "disparadores.csv"
    with source.open(encoding="utf-8-sig", newline="") as stream:
        anchors = {(row["x"], row["y"], row["z"], row["item_mateuz"]): row
                   for row in csv.DictReader(stream)}
    fields = ("worker", "quest", "target", "aid", "uid", "reference",
              "mateuz_literal_registration", "astra_observation", "functional_test")
    reward_log = RESULTS / "pruebas-recompensas" / "observaciones.jsonl"
    reward_results = {}
    if reward_log.is_file():
        for line in reward_log.read_text(encoding="utf-8").splitlines():
            trial = json.loads(line)
            reward_results[trial["worker"]] = trial["interaction"]
    with (RESULTS / "cruce-mapa-servidor.csv").open("w", encoding="utf-8-sig", newline="") as stream:
        writer = csv.writer(stream)
        writer.writerow(fields)
        for worker, job in WORKERS.items():
            anchor = anchors.get(tuple(map(str, (*job["target"], job["item"]))), {})
            observation = rows.get(worker, {})
            writer.writerow((worker, job["quest"], job["target"], anchor.get("aid"), anchor.get("uid"),
                             anchor.get("referencia_action"), anchor.get("registros_literales_mateuz"),
                             observation.get("status", "pending"), reward_results.get(worker, "pending")))


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("command", choices=("serve", "status", "pause", "resume", "correlate", "summarize"))
    parser.add_argument("--model", default="qwen2.5:0.5b")
    suite = parser.add_mutually_exclusive_group()
    suite.add_argument("--verify-rewards", action="store_true")
    suite.add_argument("--verify-edron", action="store_true")
    suite.add_argument("--verify-parchment", action="store_true")
    suite.add_argument("--verify-portals", action="store_true")
    suite.add_argument("--verify-supplies", action="store_true")
    suite.add_argument("--verify-gems", action="store_true")
    suite.add_argument("--verify-persistence", action="store_true")
    suite.add_argument("--verify-rookgaard", action="store_true")
    suite.add_argument("--verify-willie", action="store_true")
    suite.add_argument("--verify-classic-caves", action="store_true")
    suite.add_argument("--verify-alawar", action="store_true")
    suite.add_argument("--walk-doublet", action="store_true")
    suite.add_argument("--verify-katana", action="store_true")
    suite.add_argument("--verify-present", action="store_true")
    suite.add_argument("--verify-pick", action="store_true")
    suite.add_argument("--verify-rook-treasures", action="store_true")
    args = parser.parse_args()
    if args.verify_rewards:
        RESULTS = RESULTS / "pruebas-recompensas"
        WORKERS = {worker: dict(WORKERS[worker], verify=True) for worker in ("Quest Scout Four", "Quest Scout Six")}
    elif args.verify_edron:
        RESULTS = RESULTS / "pruebas-edron"
        WORKERS = {f"Quest Scout {scout}": dict(id=identifier, quest=quest, stand=position,
                                             target=position, item=2472, verify=True)
                   for scout, (identifier, quest, position) in EDRON_REWARDS.items()}
    elif args.verify_parchment:
        RESULTS = RESULTS / "prueba-parchment"
        position = (33063,31624,15)
        WORKERS = {"Quest Scout Ten": dict(id="parchment-key", quest="Parchment Room", stand=position,
                                          target=position, item=2474, verify=True)}
    elif args.verify_portals:
        RESULTS = RESULTS / "pruebas-portales"
        WORKERS = {f"Quest Scout {scout}": dict(id=f"portal-{scout.lower()}", quest=label, stand=destination,
                                             target=destination, item=0, entry=entry, exit=exit)
                   for scout, (label, entry, destination, exit) in PORTAL_TESTS.items()}
    elif args.verify_supplies:
        RESULTS = RESULTS / "pruebas-consumibles"
        position = (32955,32052,6)
        WORKERS = {f"Quest Scout {scout}": dict(id=f"supply-{scout.lower()}", quest=label, stand=position,
                                             target=position, item=item, supply=stat)
                   for scout, (label, item, stat) in SUPPLY_TESTS.items()}
    elif args.verify_gems:
        RESULTS = RESULTS / "pruebas-gemas"
        WORKERS = {f"Quest Scout {scout}": dict(id=f"gem-{scout.lower()}", quest=label,
                                             stand=stand, target=target, item=altar, gem=item)
                   for scout, (label, item, altar, stand, target) in GEM_TESTS.items()}
    elif args.verify_persistence:
        RESULTS = RESULTS / "persistencia-quests"
        WORKERS = {worker: dict(WORKERS[worker], verify=True, repeatOnly=True)
                   for worker in ("Quest Scout Four", "Quest Scout Six")}
        WORKERS.update({
            f"Quest Scout {scout}": dict(id=identifier, quest=quest, stand=position,
                                        target=position, item=2472, verify=True, repeatOnly=True)
            for scout, (identifier, quest, position) in EDRON_REWARDS.items()
        })
        position = (33063,31624,15)
        WORKERS["Quest Scout Ten"] = dict(id="parchment-key", quest="Parchment Room",
                                          stand=position, target=position, item=2474,
                                          verify=True, repeatOnly=True)
    elif args.verify_rookgaard or args.verify_willie:
        RESULTS = RESULTS / ("prueba-willie" if args.verify_willie else "pruebas-rookgaard")
        WORKERS = {
            "Quest Scout Four": dict(id="rook-doublet", quest="Doublet", stand=(32084,32181,8),
                                    target=(32084,32181,8), item=408, verify=True),
            "Quest Scout Six": dict(id="rook-banana", quest="Banana", stand=(32172,32169,7),
                                   target=(32172,32169,7), item=3639, verify=True, trade=True),
        }
        if args.verify_willie:
            del WORKERS["Quest Scout Four"]
    elif args.verify_rook_treasures:
        RESULTS = RESULTS / "pruebas-tesoros-rookgaard"
        fixtures = {
            "One": ("rook-knife", "Combat Knife", (32102, 32235, 8), 2473, False),
            "Two": ("rook-rapier", "Rapier", (32099, 32198, 9), 2473, False),
            "Three": ("rook-notebook", "Short Sword", (32171, 32197, 7), 2472, True),
        }
        WORKERS = {f"Quest Scout {scout}": dict(id=identifier, quest=quest, stand=position,
                                             target=position, item=item, verify=True, trade=trade, amber_suite=True)
                   for scout, (identifier, quest, position, item, trade) in fixtures.items()}
    elif args.verify_pick:
        RESULTS = RESULTS / "prueba-pick"
        position = (31974, 32220, 8)
        WORKERS = {"Quest Scout Nine": dict(id="rook-pick", quest="Pick", stand=position,
                                            target=position, item=3462, verify=True)}
    elif args.verify_present:
        RESULTS = RESULTS / "prueba-present"
        position = (32149, 32105, 11)
        WORKERS = {"Quest Scout Eight": dict(id="rook-present", quest="Present", stand=position,
                                             target=position, item=2472, verify=True, trade=True)}
    elif args.verify_katana:
        RESULTS = RESULTS / "pruebas-katana"
        fixtures = {
            "One": ("katana-key", (32176, 32132, 9)),
            "Two": ("katana-sword", (32174, 32149, 11)),
            "Three": ("katana-helmet", (32175, 32145, 11)),
        }
        WORKERS = {f"Quest Scout {scout}": dict(id=identifier, quest="Katana", stand=position,
                                             target=position, item=4240, verify=True)
                   for scout, (identifier, position) in fixtures.items()}
        position = (32150, 32112, 12)
        WORKERS["Quest Scout Five"] = dict(id="bear-key", quest="Bear Room", stand=position,
                                         target=position, item=2472, verify=True)
    elif args.walk_doublet:
        RESULTS = RESULTS / "recorrido-doublet"
        position = (32084, 32181, 8)
        WORKERS = {"Quest Scout Seven": dict(id="rook-doublet-walk", quest="Doublet", stand=position,
                                             target=position, item=408, verify=True, walk=True)}
    elif args.verify_alawar:
        RESULTS = RESULTS / "pruebas-alawar"
        fixtures = {
            "One": ("alawar-pearls", (32105, 31567, 9)),
            "Two": ("alawar-broadsword", (32109, 31567, 9)),
        }
        WORKERS = {f"Quest Scout {scout}": dict(id=identifier, quest="Alawar's Vault", stand=position,
                                             target=position, item=2472, verify=True)
                   for scout, (identifier, position) in fixtures.items()}
    elif args.verify_classic_caves:
        RESULTS = RESULTS / "pruebas-pasajes"
        fixtures = {
            "One": ("cave-chain-armor", "Bear Room", (32141,32097,11)),
            "Two": ("cave-brass-helmet", "Bear Room", (32144,32096,11)),
            "Three": ("cave-gold-arrows", "Bear Room", (32146,32097,11)),
            "Five": ("cave-triangle", "Triangle Tower", (32565,32119,3)),
        }
        WORKERS = {f"Quest Scout {scout}": dict(id=identifier, quest=quest, stand=position,
                                             target=position, item=2472, verify=True)
                   for scout, (identifier, quest, position) in fixtures.items()}
    RESULTS.mkdir(exist_ok=True, parents=True)
    if args.command == "serve":
        with HTTPServer(("127.0.0.1", 8764), Bridge) as server:
            server.serve_forever()
    elif args.command == "pause":
        (RESULTS / "paused").touch()
    elif args.command == "resume":
        (RESULTS / "paused").unlink(missing_ok=True)
    elif args.command == "summarize":
        summary(args.model, latest())
    elif args.command == "correlate":
        correlate(latest())
    else:
        rows = latest()
        print(f"{len(rows)}/{len(WORKERS)} registrados")
        for row in rows.values():
            print(f"{row['worker']}: {row['quest']} — {row['status']}")
