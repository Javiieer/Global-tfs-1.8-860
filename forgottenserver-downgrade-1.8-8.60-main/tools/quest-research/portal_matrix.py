"""Run every converted citizenship and shrine route in one Astra session."""
import csv
import json
from datetime import datetime, timezone
from http.server import HTTPServer
from urllib.parse import urlsplit, parse_qs

from research import Bridge, RESULTS

SOURCE = RESULTS / "pruebas-portales"
OUTPUT = RESULTS / "matriz-portales"
SCOUT = "Quest Scout One"
TEMPLES = {
    "Carlin": (32360,31782,7), "Thais": (32369,32241,7), "Venore": (32957,32076,7),
    "Ab'Dendriel": (32732,31634,7), "Kazordoon": (32649,31925,11),
    "Darashia": (33213,32454,1), "Ankrahmun": (33194,32853,8), "Edron": (33217,31814,8),
    "Liberty Bay": (32317,32826,7), "Port Hope": (32594,32745,7),
    "Svargrond": (32212,31132,7), "Yalahar": (32787,31276,7), "Farmine": (33023,31521,11),
}
RETURNS = {
    "Carlin": (32360,31781,9), "Thais": (32369,32242,6), "Venore": (32958,32077,5),
    "Kazordoon": (32646,31925,11), "Darashia": (33230,32392,5), "Ankrahmun": (33130,32815,4),
    "Edron": (33266,31835,9), "Liberty Bay": (32337,32837,8), "Port Hope": (32628,32743,4),
    "Svargrond": (32213,31132,8), "Yalahar": (32786,31245,5),
}
SHRINES = {
    "hielo": ((32192,31419,2), (32191,31418,2)),
    "tierra": ((32972,32227,7), (32971,32228,7)),
    "fuego": ((32911,32336,15), (32907,32337,15)),
    "energia": ((33059,32716,5), (33059,32717,5)),
}


def load_jobs():
    jobs = {}
    for kind, filename in (("citizenship", "ciudadania.csv"), ("shrine", "santuarios.csv")):
        with (SOURCE / filename).open(encoding="utf-8-sig", newline="") as stream:
            for row in csv.DictReader(stream):
                city = row["ciudad"]
                if kind == "citizenship":
                    destination = TEMPLES[city]
                    exit_pos, return_pos = None, None
                else:
                    destination, exit_pos = SHRINES[row["santuario"]]
                    return_pos = RETURNS[city]
                jobs[row["uid"]] = dict(id=row["uid"], matrix=True, kind=kind, city=city,
                                       element=row.get("santuario"), stand=destination, exit=exit_pos,
                                       expectedReturn=return_pos, entry=tuple(int(row[a]) for a in ("x","y","z")))
    if len(jobs) != 57:
        raise ValueError(f"Expected 13 citizenship portals and 44 entrances, found {len(jobs)}.")
    return jobs


def observed():
    path = OUTPUT / "observaciones.jsonl"
    if not path.is_file():
        return {}
    return {row["uid"]: row for row in map(json.loads, path.read_text(encoding="utf-8").splitlines())}


class Matrix(Bridge):
    def do_GET(self):
        index = urlsplit(self.path)
        complete = observed()
        job = next((job for uid, job in JOBS.items() if uid not in complete), None)
        if index.path == "/next":
            return self.reply(200, {"worker": SCOUT if job else None, "done": not job})
        if index.path == "/job" and parse_qs(index.query).get("worker") == [SCOUT]:
            return self.reply(200, job or {"done": True, "matrix": True})
        self.reply(404, {"error": "Unknown scout or route"})

    def do_POST(self):
        try:
            size = int(self.headers.get("Content-Length", "0"))
            if self.path != "/report" or not 0 < size <= 4096:
                raise ValueError
            report = json.loads(self.rfile.read(size))
            job = JOBS[report["job"]]
            if report["worker"] != SCOUT or report["world"] != "Alkurius Compat Test":
                raise ValueError
            arrival = tuple(report["position"])
            returned = tuple(report.get("returned") or ())
            confirmed_town = report.get("citizenship") is True
        except (KeyError, ValueError, TypeError):
            return self.reply(400, {"error": "Invalid report"})
        rows = observed()
        if job["id"] not in rows:
            status = "arrival_unconfirmed"
            if arrival == job["stand"]:
                if job["kind"] == "citizenship":
                    status = "citizenship_verified" if confirmed_town else "citizenship_message_unconfirmed"
                else:
                    status = "round_trip_verified" if returned == job["expectedReturn"] else "return_unconfirmed"
            row = dict(uid=job["id"], city=job["city"], kind=job["kind"], element=job["element"],
                       entry=job["entry"], expected_arrival=job["stand"], arrival=arrival,
                       exit=job["exit"], expected_return=job["expectedReturn"], returned=returned,
                       citizenship_message=confirmed_town, status=status,
                       utc=datetime.now(timezone.utc).isoformat())
            with (OUTPUT / "observaciones.jsonl").open("a", encoding="utf-8") as stream:
                stream.write(json.dumps(row) + "\n")
            rows[job["id"]] = row
            with (OUTPUT / "clasificacion.csv").open("w", encoding="utf-8-sig", newline="") as stream:
                writer = csv.DictWriter(stream, row)
                writer.writeheader()
                writer.writerows(rows.values())
            print(f"{job['id']} {job['city']}: {status}", flush=True)
        self.reply(200, {"accepted": True})


if __name__ == "__main__":
    JOBS = load_jobs()
    OUTPUT.mkdir(parents=True, exist_ok=True)
    with HTTPServer(("127.0.0.1", 8764), Matrix) as bridge:
        bridge.serve_forever()
