extends SceneTree
## Ejecución opcional. El proyecto normal no carga este sonido.
const Scene := preload("res://main.tscn")
const Friction := preload("res://friction.gd")
var closing := false


func _initialize() -> void:
	call_deferred("run")


func run() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() != 1 or args[0] not in ["fixed", "adaptive"]:
		printerr("Elegí fixed o adaptive después de --")
		quit(2)
		return
	var testing := DisplayServer.get_name() == "headless"
	auto_accept_quit = false
	root.close_requested.connect(func(): closing = true)
	var sound := Friction.new()
	sound.adaptive = args[0] == "adaptive"
	root.add_child(sound)
	if change_scene_to_packed(Scene) != OK:
		quit(1)
		return
	var before := 0.0
	var tick := Time.get_ticks_usec()
	var frames := 0
	while not closing:
		await process_frame
		var now := Time.get_ticks_usec()
		if testing and current_scene:
			frames += 1
			if frames == 3:
				var center: Vector2 = current_scene.camera.unproject_position(Vector3(64, 42, 64))
				for i in 4:
					var event := InputEventMouseMotion.new()
					event.button_mask = MOUSE_BUTTON_MASK_LEFT
					event.position = center + Vector2(i, 0)
					event.relative = Vector2.RIGHT
					root.push_input(event, true)
			if frames == 4:
				root.close_requested.emit()
		if not current_scene or (not testing and not root.has_focus()) or paused:
			sound.silence()
			before = current_scene.total if current_scene else 0.0
		else:
			var total: float = current_scene.total
			if total < before:
				sound.silence()
			else:
				sound.advance(total - before, (now - tick) / 1000000.0)
			before = total
		tick = now
	sound.stop()
	await create_timer(0.2).timeout
	if testing:
		if before <= 0:
			quit(1)
			return
		print("feel_trial=OK mode=", args[0])
	quit()
