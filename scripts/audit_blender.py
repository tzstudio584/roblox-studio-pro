"""Read-only mesh review for Blender. Print a JSON summary without saving the scene."""
import json
import bpy



def audit():
    graph = bpy.context.evaluated_depsgraph_get()
    seen = {}
    report = {"objects": [], "duplicate_faces": 0, "examples": [], "triangles": 0}
    for obj in bpy.context.view_layer.objects:
        if obj.type != "MESH" or not obj.visible_get():
            continue
        ev = obj.evaluated_get(graph)
        mesh = ev.to_mesh()
        if mesh is None:
            continue
        try:
            mesh.calc_loop_triangles()
            points = [tuple(round(x, 5) for x in ev.matrix_world @ v.co)
                      for v in mesh.vertices]
            report["triangles"] += len(mesh.loop_triangles)
            uv = mesh.uv_layers.active
            collapsed_uv = 0
            outside_tile = False
            if uv:
                for tri in mesh.loop_triangles:
                    a, b, c = [uv.data[i].uv for i in tri.loops]
                    ab, ac = b - a, c - a
                    if abs(ab.x * ac.y - ab.y * ac.x) <= 1e-12:
                        collapsed_uv += 1
                    if any(v < -1e-5 or v > 1.00001 for point in (a, b, c) for v in point):
                        outside_tile = True
            flat = 0
            for face in mesh.polygons:
                if face.area <= 1e-12 or len({points[i] for i in face.vertices}) < 3:
                    flat += 1
                key = tuple(sorted(points[i] for i in face.vertices))
                ref = [obj.name, face.index]
                if key in seen:
                    report["duplicate_faces"] += 1
                    if len(report["examples"]) < 12:
                        report["examples"].append([seen[key], ref])
                else:
                    seen[key] = ref
            report["objects"].append(dict(
                name=obj.name, triangles=len(mesh.loop_triangles),
                missing_uv=not bool(mesh.uv_layers), degenerate_faces=flat,
                collapsed_uv_triangles=collapsed_uv, uv_outside_tile=outside_tile,
                materials=len(mesh.materials),
                non_unit_scale=any(abs(abs(x) - 1) > 1e-5 for x in ev.matrix_world.to_scale()),
                zero_scale=abs(ev.matrix_world.to_3x3().determinant()) < 1e-12,
                mirrored=ev.matrix_world.to_3x3().determinant() < 0,
                neon_names=[m.name for m in mesh.materials if m and "neon" in m.name.lower()]
            ))
        finally:
            ev.to_mesh_clear()
    return report


if __name__ == "__main__":
    print("RBX_AUDIT", json.dumps(audit(), ensure_ascii=True))
