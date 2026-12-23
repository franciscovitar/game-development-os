"""Verificación local multiplataforma, sin descargas ni dependencias Python externas."""
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
from urllib.parse import unquote

ROOT = Path(__file__).resolve().parents[1]
LAB = ROOT / "lab" / "terrain"
GODOT = os.environ.get("GODOT") or shutil.which("godot") or shutil.which("godot4")


def run(command, expected=None):
    result = subprocess.run(command, cwd=ROOT, text=True, encoding="utf-8",
                            errors="replace", stdout=subprocess.PIPE,
                            stderr=subprocess.STDOUT, timeout=120)
    log = result.stdout
    if (result.returncode or re.search(r"(?:SCRIPT ERROR|ERROR:|FAIL )", log)
            or (expected and expected not in log)):
        print(log)
        raise SystemExit(f"Falló {command} (estado {result.returncode}, se esperaba {expected})")
    if "--import" not in command:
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
    if not GODOT:
        raise SystemExit("Indicá la ruta del ejecutable de Godot 4.8 con la variable GODOT.")
    links()
    run([sys.executable, "tools/balance.py"], "base,925,60,5,657.00,2000.00")
    run([GODOT, "--version"], "4.8.")
    prefix = [GODOT, "--headless", "--path", str(LAB)]
    run(prefix + ["--import"])
    run(prefix + ["--quit-after", "3"])
    for script, result in [
        ("check", "checks=50"), ("integration", "integration=6"),
        ("rays", "rays=100"), ("storage_test", "storage=12"),
        ("feedback_test", "feedback=24"),
        ("glb_test", "glb=11"),
    ]:
        run(prefix + ["-s", script + ".gd"], result + " failures=0")
    print("OK")
