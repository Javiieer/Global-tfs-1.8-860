#!/usr/bin/env python3
"""Stage the verified 8.7 Bear Doll removal for the known converted map."""
from hashlib import file_digest
from pathlib import Path
from shutil import copyfile, copyfileobj
import tempfile

from auditar import ROOT, map_tags

WORLD = ROOT / "data" / "world"
MAP = WORLD / "OTMap-ClientID.otbm"
OUTPUT = Path(__file__).parent / "resultados" / "copia-clasica"
BASE_SHA = "60d7cb3235272c1915d1c85164321f18db9d6514924669b7a47afef2e115b492"
BEAR_DOLL = 3001
BEAR_SOURCE = "https://www.tibiawiki.com.br/index.php?stableid=54167&title=Bear_Doll"


def sha(path):
    with path.open("rb") as stream:
        return file_digest(stream, "sha256").hexdigest()


def main():
    if sha(MAP) != BASE_SHA:
        raise SystemExit("El mapa cambió. Revisar la edición de Nexa antes de preparar la copia.")
    hits = []
    tags = map_tags(MAP, BEAR_DOLL, hits)
    if len(hits) != 1:
        raise SystemExit(f"Se esperaba una sola aparición de Bear Doll; se encontraron {len(hits)}.")
    position, start, stop, leaf, aid, uid = hits[0]
    if not leaf or aid or uid:
        raise SystemExit("El objeto contiene hijos o identificadores de quest. Revisar en Nexa.")
    OUTPUT.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=OUTPUT) as directory:
        stage = Path(directory) / MAP.name
        with MAP.open("rb") as source, stage.open("wb") as target:
            prefix_length = start
            while prefix_length:
                chunk = source.read(min(prefix_length, 1024 * 1024))
                if not chunk:
                    raise ValueError("Fin inesperado antes del objeto.")
                target.write(chunk)
                prefix_length -= len(chunk)
            source.seek(stop)
            copyfileobj(source, target)
        remaining = []
        if map_tags(stage, BEAR_DOLL, remaining) != tags or remaining:
            raise RuntimeError("La copia no conservó las vinculaciones del mapa.")
        stage_sha = sha(stage)
        final = OUTPUT / MAP.name
        if final.is_file() and sha(final) != stage_sha:
            raise SystemExit("La copia existente contiene otros cambios. Se conservó.")
        stage.replace(final)
        for name in ("OTMap-house.xml", "OTMap-spawn.xml", MAP.name + ".item-ids.tsv"):
            original, companion = WORLD / name, OUTPUT / name
            if companion.is_file():
                if sha(companion) != sha(original):
                    raise SystemExit(f"El acompañante {name} contiene otros cambios. Se conservó.")
            else:
                copyfile(original, companion)
    lines = [
        "Copia de revisión 8.60. Primera limpieza verificada, aún no desplegada.",
        f"Bear Doll, ítem Mateuz {BEAR_DOLL}, versión 8.7, retirada en {','.join(map(str, position))}.",
        f"Fuente: {BEAR_SOURCE}",
        f"Mapa original SHA256: {BASE_SHA}",
        f"Copia SHA256: {stage_sha}",
        f"Vínculos AID/UID verificados: {len(tags)}",
        "El archivo de spawns se conserva byte por byte, incluidos todos los monstruos.",
        "Persisten zonas y objetos pendientes de comprobar por versión.",
    ]
    report = OUTPUT.parent / "limpieza-mapa.log"
    report.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("\n".join(lines))


if __name__ == "__main__":
    main()
