extends SceneTree

const Scene := preload("res://main.tscn")
const Field := preload("res://field.gd")


func _initialize() -> void:
	call_deferred("run")


func motion(pos: Vector2, delta: Vector2) -> void:
	var mouse := InputEventMouseMotion.new()
	mouse.button_mask = MOUSE_BUTTON_MASK_LEFT
	mouse.relative = delta
	mouse.position = pos
	root.push_input(mouse, true)


func run() -> void:
	var failures := 0
	var checks := 0
	root.size = Vector2i(1100, 720)
	var lab = Scene.instantiate()
	root.add_child(lab)
	await process_frame
	for resolution in [Vector2i(1100, 720), Vector2i(1280, 800), Vector2i(1920, 1080)]:
		root.size = resolution
		await process_frame
		var factor: float = resolution.y / 720.0
		for zoom in [136, 100, 175]:
			lab.distance = zoom
			lab._place_camera()
			var center: Vector2 = lab.camera.unproject_position(Vector3(64, 42, 64))
			for shift in [0, 50, 100]:
				var reference := -1.0
				for count in [10, 30, 60, 144, 240]:
					lab.field = Field.new()
					lab.total = 0.0
					lab.brush.cancel()
					var last := center + Vector2(-60, shift) * factor
					motion(last, Vector2.RIGHT)
					for i in range(1, count + 1):
						var pos := center + Vector2(-60 + i * 120.0 / count, shift) * factor
						motion(pos, pos - last)
						last = pos
					var before: float = lab.total
					for i in 10:
						motion(last, Vector2.ZERO)
					if reference < 0:
						reference = before
					checks += 3
					var old_failures := failures
					if before <= 0:
						failures += 1
					if absf(before - reference) > reference * 0.001:
						failures += 1
					if lab.total != before:
						failures += 1
					if old_failures != failures or (zoom == 136 and resolution.y == 720):
						print("h=%d zoom=%d y=%d n=%d work=%.3f idle=%.3f ref=%.3f" % [
							resolution.y, zoom, shift, count, before, lab.total - before, reference])
	print("input=", checks, " failures=", failures)
	quit(1 if failures else 0)
