"""Verificación local multiplataforma, sin descargas ni dependencias Python externas."""
import csv
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import sys
from urllib.parse import unquote

ROOT = Path(__file__).resolve().parents[1]
LAB = ROOT / "lab" / "terrain"
GODOT = os.environ.get("GODOT") or shutil.which("godot") or shutil.which("godot4")


def run(command, expected=None, code=0, cwd=ROOT):
    result = subprocess.run(command, cwd=cwd, text=True, encoding="utf-8",
                            errors="replace", stdout=subprocess.PIPE,
                            stderr=subprocess.STDOUT, timeout=120)
    log = result.stdout
    if (result.returncode != code or re.search(r"(?:SCRIPT ERROR|ERROR:|FAIL |ObjectDB instances were leaked)", log)
            or (expected and expected not in log)):
        print(log)
        raise SystemExit(f"Falló {command} (estado {result.returncode}, se esperaba {expected})")
    if "--version" in command and not re.search(r"^4\.8(?:\.\d+)?\.stable\.", log.strip()):
        raise SystemExit(f"Se requiere Godot estándar estable 4.8.x. Encontrado {log.strip()}")
    if "--import" not in command and "--export-pack" not in command:
        print(log.strip())


def links():
    count = 0
    for md in ROOT.rglob("*.md"):
        if any(part in {".git", ".godot", ".local"} for part in md.relative_to(ROOT).parts):
            continue
        for href in re.findall(r"\]\(([^)]+)\)", md.read_text(encoding="utf-8")):
            if href.startswith(("https://", "#")):
                continue
            target = (md.parent / unquote(href.split("#")[0])).resolve()
            if not target.is_relative_to(ROOT) or not target.is_file():
                raise SystemExit(f"Enlace inválido en {md}: {href}")
            count += 1
    print(f"links={count}")


if __name__ == "__main__":
    if not __debug__ or os.environ.get("PYTHONOPTIMIZE"):
        raise SystemExit("Ejecutar sin -O ni PYTHONOPTIMIZE para que las aserciones estén activas.")
    with (LAB / "localization.csv").open(encoding="utf-8", newline="") as source:
        rows = csv.reader(source)
        assert next(rows) == ["keys", "es", "en", "zh_Hans"]
        keys = set()
        for row in rows:
            assert len(row) == 4 and all(v.strip() for v in row)
            assert row[0] not in keys
            keys.add(row[0])
            for phrase in row[1:]:
                assert re.findall(r"%[^ ]*", phrase) == (["%.2f"] if row[0] == "REMOVED" else [])
        assert {"TERRAIN_HEADER", "REMOVED", "MODE_FREE", "MODE_HOLD", "HINT_FREE", "HINT_HOLD", "ACTIONS"} <= keys
        print(f"translations={len(keys)} x 3")
    if not GODOT:
        raise SystemExit("Indicá la ruta del ejecutable de Godot 4.8 con la variable GODOT.")
    links()
    run([sys.executable, "tools/balance.py"], "base,925,60,5,657.00,2000.00")
    run([sys.executable, "tools/sensitivity.py"], "sensitivity=293 failures=0")
    run([GODOT, "--version"], "4.8.")
    prefix = [GODOT, "--headless", "--path", str(LAB)]
    run(prefix + ["--import"])
    run(prefix + ["--quit-after", "3"])
    for script, result in [
        ("check", "checks=50"), ("integration", "integration=6"),
        ("rays", "rays=100"), ("storage_test", "storage=26"),
        ("feedback_test", "feedback=24"), ("locale_test", "locale=18"),
        ("glb_test", "glb=11"), ("sound_test", "sound=18"),
        ("input_probe", "input=405"), ("colors_test", "colors=32"),
    ]:
        run(prefix + ["-s", script + ".gd"], result + " failures=0")
    for mode in ["fixed", "adaptive"]:
        run(prefix + ["-s", "feel_trial.gd", "--", mode], "feel_trial=OK mode=" + mode)
    trial = prefix + ["-s", "frame_trial.gd"]
    run(trial, "Se necesita una ventana", code=2)
    for mode in ["stroke", "idle"]:
        run(trial + ["--", "--self-test"] + (["--idle"] if mode == "idle" else []),
            "trial_self_test=OK mode=" + mode)
    with tempfile.TemporaryDirectory(prefix="fe-pck-") as folder:
        target = Path(folder) / "terrain.pck"
        run(prefix + ["--export-pack", "Windows Desktop", str(target)])
        if not target.is_file() or not target.stat().st_size:
            raise SystemExit("Falta el paquete exportado")
        isolated = [GODOT, "--headless", "--main-pack", str(target)]
        run(isolated + ["--quit-after", "3"], cwd=folder)
        run(isolated + ["-s", "res://integration.gd"], "integration=6 failures=0", cwd=folder)
        run(isolated + ["-s", "res://locale_test.gd"], "locale=18 failures=0", cwd=folder)
        print("pck=OK")
    print("OK")
