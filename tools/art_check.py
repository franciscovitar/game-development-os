"""Blender real → GLB → importación de Godot. Usa un proyecto temporal sin tocar arte propio."""
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import time

HERE = Path(__file__).resolve().parent
BLENDER = os.getenv("BLENDER") or shutil.which("blender")
GODOT = os.getenv("GODOT") or shutil.which("godot") or shutil.which("godot4")


def run(args, *, code=0, marker=""):
    result = subprocess.run(args, timeout=120, text=True, encoding="utf-8",
                            errors="replace", stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    text = result.stdout
    if result.returncode != code or marker not in text or "ERROR:" in text or "Traceback" in text:
        raise RuntimeError(f"{args[0]} devolvió {result.returncode}\n{text[-2500:]}")
    for line in text.splitlines():
        if line.startswith(("Blender ", "Godot Engine", "blade=", "GLB_OK", "GEOMETRY_MISMATCH")):
            print(line)


def main():
    if not BLENDER or not GODOT:
        raise SystemExit("Indicá rutas a Blender y Godot con las variables BLENDER y GODOT.")
    with tempfile.TemporaryDirectory(prefix="fe-art-") as root:
        base = Path(root)
        project = base / "project"
        project.mkdir()
        (project / "project.godot").write_text('config_version=5\n[application]\nconfig/name="FE art check"\n')
        shutil.copyfile(HERE / "inspect_glb.gd", project / "inspect_glb.gd")
        run([BLENDER, "--background", "--factory-startup", "--python-exit-code", "1",
             "--python", str(HERE / "blender_fixture.py"), "--", root])
        prefix = [GODOT, "--headless", "--path", str(project)]
        for source, grip, should_fail in [("first", "4.75", False),
                                          ("second", "5.00", False),
                                          ("wrong_axis", "4.75", True)]:
            print(source)
            target = project / "file_tool.glb"
            if target.exists():
                # Evitar empatar en sistemas de archivos con marcas de un segundo.
                while int(time.time()) == int(target.stat().st_mtime):
                    time.sleep(0.05)
            shutil.copyfile(base / (source + ".glb"), target)
            run(prefix + ["--import"])
            run(prefix + ["-s", "inspect_glb.gd", "--", grip],
                code=3 if should_fail else 0,
                marker="GEOMETRY_MISMATCH" if should_fail else "GLB_OK")
        print("art=3 failures=0")


if __name__ == "__main__":
    main()
