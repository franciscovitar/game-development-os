extends SceneTree
## Test sin pantalla del contrato cámara → brocha → modelo → malla → HUD.
const Scene := preload("res://main.tscn")
var failures := 0


func check(ok: bool, label: String) -> void:
	if not ok:
		printerr("FAIL ", label)
		failures += 1


func _initialize() -> void:
	call_deferred("run")


func run() -> void:
	root.size = Vector2i(1100, 720)
	var lab = Scene.instantiate()
	root.add_child(lab)
	await process_frame
	check(lab.blocks.size() == 16, "block count")
	var mouse := InputEventMouseMotion.new()
	mouse.button_mask = MOUSE_BUTTON_MASK_LEFT
	mouse.relative = Vector2(4, 0)
	var start: Vector2 = lab.camera.unproject_position(Vector3(64, 42, 64))
	var sum_before: float = lab.total
	var previous = lab.blocks[Vector2i(2, 2)].mesh
	for offset in [0, 4, 8, 12]:
		mouse.position = start + Vector2(offset, 0)
		lab._unhandled_input(mouse)
	await process_frame
	check(lab.total > sum_before, "mouse projection")
	check(lab.blocks[Vector2i(2, 2)].mesh != previous, "mesh updated")
	check(lab.hud.text.contains("%.2f" % lab.total), "hud")
	var after: float = lab.total
	mouse.button_mask = 0
	mouse.position += Vector2(20, 0)
	lab._unhandled_input(mouse)
	check(lab.total == after, "released")
	var toggle := InputEventKey.new()
	toggle.keycode = KEY_F
	toggle.pressed = true
	lab._unhandled_input(toggle)
	check(lab.free_mode and lab.hud.text.contains(tr("MODE_FREE")), "free mode")
	print("integration=6 failures=", failures)
	quit(1 if failures else 0)
