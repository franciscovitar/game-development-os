"""Ejecutar dentro de Blender con --factory-startup --background. Sólo escena temporal."""
import sys
from pathlib import Path
import bpy


def part(label, size, offset, color):
    bpy.ops.mesh.primitive_cube_add(size=1, location=offset)
    obj = bpy.context.object
    obj.name = label
    obj.dimensions = size
    bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
    mat = bpy.data.materials.new(label + "_finish")
    mat.diffuse_color = (*color, 1.0)
    obj.data.materials.append(mat)


def export(folder, name, upright=True):
    path = folder / name
    if path.exists():
        raise FileExistsError(path)
    status = bpy.ops.export_scene.gltf(filepath=str(path), export_format="GLB",
                                      export_yup=upright, export_materials="EXPORT")
    if "FINISHED" not in status or not path.is_file():
        raise RuntimeError(status)


if __name__ == "__main__":
    folder = Path(sys.argv[sys.argv.index("--") + 1])
    bpy.ops.wm.read_factory_settings(use_empty=True)
    part("Blade", (4.0, 0.8, 0.2), (2.0, 0, 0.1), (0.6, 0.7, 0.8))
    part("Grip", (1.5, 1.0, 0.6), (4.75, 0, 0.3), (0.9, 0.24, 0.1))
    export(folder, "first.glb")
    export(folder, "wrong_axis.glb", upright=False)
    bpy.data.objects["Grip"].location.x += 0.25
    export(folder, "second.glb")
