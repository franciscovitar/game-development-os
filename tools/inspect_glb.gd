extends SceneTree
## Corre sólo en el proyecto temporal de tools/art_check.py.


func _initialize() -> void:
	call_deferred("inspect")


func inspect() -> void:
	var scene := load("res://file_tool.glb") as PackedScene
	if not scene:
		quit(1)
		return
	var instance := scene.instantiate()
	root.add_child(instance)
	var blade := instance.find_child("Blade", true, false) as MeshInstance3D
	var grip := instance.find_child("Grip", true, false) as MeshInstance3D
	if not blade or not grip or not blade.mesh or not grip.mesh:
		printerr("Faltan las dos mallas con nombres estables")
		quit(1)
		return
	var bounds := blade.global_transform * blade.get_aabb()
	var handle := grip.global_transform * grip.get_aabb()
	var size := bounds.size.is_equal_approx(Vector3(4.0, 0.2, 0.8))
	var pivot := bounds.position.is_equal_approx(Vector3(0, 0, -0.4))
	var expected := OS.get_cmdline_user_args()[0].to_float()
	var handle_ok := handle.get_center().is_equal_approx(Vector3(expected, 0.3, 0))
	var material_ok := blade.get_active_material(0) != null and grip.get_active_material(0) != null
	print("blade=", bounds, " grip=", handle.get_center(), " materials=", material_ok)
	if not size or not pivot:
		print("GEOMETRY_MISMATCH")
		quit(3)
		return
	if not handle_ok or not material_ok:
		quit(1)
		return
	print("GLB_OK")
	quit()
