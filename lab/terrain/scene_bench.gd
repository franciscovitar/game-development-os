extends SceneTree
## CPU completa del manejador y de la reconstrucción. No mide la GPU ni el frame entero.
const Scene := preload("res://main.tscn")
const Field := preload("res://field.gd")


func _initialize() -> void:
	call_deferred("run")


func summary(times: Array[int]) -> String:
	times.sort()
	return "%d/%d/%d" % [roundi((times[49] + times[50]) * 0.5), times[94], times[98]]


func run() -> void:
	root.size = Vector2i(1100, 720)
	var lab = Scene.instantiate()
	root.add_child(lab)
	await process_frame
	var center: Vector2 = lab.camera.unproject_position(Vector3(64, 42, 64))
	var mouse := InputEventMouseMotion.new()
	mouse.button_mask = MOUSE_BUTTON_MASK_LEFT
	for length in [12, 60, 120]:
		var input_times: Array[int] = []
		var view_times: Array[int] = []
		var combined: Array[int] = []
		var blocks := 0
		for i in 105:
			lab.field = Field.new()
			lab.total = 0.0
			lab.brush.cancel()
			mouse.position = center - Vector2(length * 0.5, 0)
			mouse.relative = Vector2.RIGHT
			lab._unhandled_input(mouse)
			mouse.position += Vector2(length, 0)
			mouse.relative = Vector2(length, 0)
			var start := Time.get_ticks_usec()
			lab._unhandled_input(mouse)
			var split := Time.get_ticks_usec()
			blocks = lab.pending.size()
			lab._process(0.0)
			var end := Time.get_ticks_usec()
			if blocks == 0 or lab.total <= 0 or not lab.pending.is_empty():
				printerr("FAIL work")
				quit(1)
				return
			if i >= 5:
				input_times.append(split - start)
				view_times.append(end - split)
				combined.append(end - start)
		print("px=", length, " blocks=", blocks, " work=", snappedf(lab.total, 0.001),
			" input=", summary(input_times), " view=", summary(view_times),
			" total_us=", summary(combined))
	quit()
