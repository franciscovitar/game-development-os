extends SceneTree
## Herramienta provisional hecha con dos sólidos originales. Ensayo de ida y vuelta GLB.
var checks := 0
var failures := 0


func expect(ok: bool, label: String) -> void:
	checks += 1
	if not ok:
		printerr("FAIL ", label)
		failures += 1


func part(parent: Node3D, label: String, size: Vector3, pos: Vector3, color: Color) -> void:
	var box := BoxMesh.new()
	box.size = size
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	box.material = material
	var item := MeshInstance3D.new()
	item.mesh = box
	item.name = label
	item.position = pos
	parent.add_child(item)
	item.owner = parent


func _initialize() -> void:
	var original := Node3D.new()
	original.name = "FileTool"
	part(original, "Blade", Vector3(4, 0.2, 0.8), Vector3(2, 0.1, 0), Color("b3c7ce"))
	part(original, "Grip", Vector3(1.5, 0.6, 1.0), Vector3(4.75, 0.3, 0), Color("df6534"))
	var folder := OS.get_user_data_dir().path_join("glb_%d_%d" % [OS.get_process_id(), Time.get_ticks_usec()])
	if DirAccess.make_dir_absolute(folder) != OK:
		original.free()
		quit(1)
		return
	var path := folder.path_join("file_tool.glb")
	var doc := GLTFDocument.new()
	var state := GLTFState.new()
	expect(doc.append_from_scene(original, state) == OK, "serialize")
	expect(doc.write_to_filesystem(state, path) == OK, "write glb")
	original.free()
	var importer := GLTFDocument.new()
	var read := GLTFState.new()
	expect(importer.append_from_file(path, read) == OK, "read glb")
	var instance := importer.generate_scene(read)
	expect(instance != null, "load glb")
	if instance:
		var blade := instance.find_child("Blade", true, false) as MeshInstance3D
		var grip := instance.find_child("Grip", true, false) as MeshInstance3D
		expect(blade != null and grip != null, "parts")
		if blade and grip:
			var bounds := blade.transform * blade.get_aabb()
			expect(bounds.size.is_equal_approx(Vector3(4, 0.2, 0.8)), "scale")
			expect(is_zero_approx(bounds.position.y) and is_zero_approx(bounds.position.x), "contact")
			expect(is_equal_approx(grip.position.x, 4.75), "grip offset")
			expect(blade.mesh.surface_get_material(0) != null, "material")
		instance.free()
	expect(DirAccess.remove_absolute(path) == OK, "remove file")
	expect(DirAccess.remove_absolute(folder) == OK, "cleanup")
	print("glb=", checks, " failures=", failures)
	quit(1 if failures else 0)
