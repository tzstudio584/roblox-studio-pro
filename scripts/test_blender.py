"""Run only with Blender --factory-startup --background on a disposable scene."""
import runpy
import sys
from pathlib import Path
import bpy

if not bpy.app.background or bpy.data.filepath or "--factory-startup" not in sys.argv:
    raise RuntimeError("Run on a disposable background factory scene only")

audit = runpy.run_path(str(Path(__file__).with_name("audit_blender.py")))["audit"]
cube = bpy.data.objects["Cube"]
base = audit()
assert base["triangles"] == 12 and base["duplicate_faces"] == 0
assert not base["objects"][0]["collapsed_uv_triangles"]
copy = cube.copy()
bpy.context.collection.objects.link(copy)
copy.data = cube.data.copy()
copy.data.materials.append(bpy.data.materials.new("NeonRed"))
copy.data.uv_layers.remove(copy.data.uv_layers.active)
bpy.context.view_layer.update()
dirty = audit()
assert dirty["duplicate_faces"] == 6 and dirty["triangles"] == 24
assert any(o["missing_uv"] and o["neon_names"] == ["NeonRed"] for o in dirty["objects"])
copy.location.x = 5
copy.scale = (-2, 1, 1)
layer = copy.data.uv_layers.new()
for loop in layer.data:
    loop.uv = (2, 0)
bpy.context.view_layer.update()
review = audit()
assert review["duplicate_faces"] == 0
obj = next(o for o in review["objects"] if o["name"] == copy.name)
assert obj["mirrored"] and obj["non_unit_scale"] and obj["uv_outside_tile"]
assert obj["collapsed_uv_triangles"] == 12
copy.scale.x = 0
bpy.context.view_layer.update()
assert any(o["zero_scale"] for o in audit()["objects"])
copy.hide_set(True)
assert audit() == base
print("Blender checks passed")
