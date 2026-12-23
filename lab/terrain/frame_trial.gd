extends SceneTree
## Medición local de intervalos entre process_frame. No mide latencia óptica ni GPU aislada.
const Scene := preload("res://main.tscn")


func _initialize() -> void:
	call_deferred("run")


func stats(values: Array[int]) -> Dictionary:
	var ordered := values.duplicate()
	ordered.sort()
	var n := ordered.size()
	var late := 0
	var total := 0.0
	for dt in ordered:
		total += dt
		if dt * 60 > 1000000:
			late += 1
	return {
		"frames": n,
		"fps_mean": snappedf(n * 1000000.0 / total, 0.01),
		"over_budget_pct": snappedf(100.0 * late / n, 0.01),
		"p50_ms": ordered[ceili(n * 0.50) - 1] / 1000.0,
		"p95_ms": ordered[ceili(n * 0.95) - 1] / 1000.0,
		"p99_ms": ordered[ceili(n * 0.99) - 1] / 1000.0,
		"max_ms": ordered.back() / 1000.0,
	}


func run() -> void:
	var args := OS.get_cmdline_user_args()
	var synthetic := args.has("--self-test")
	var idle := args.has("--idle")
	if not synthetic and (DisplayServer.get_name() == "headless" or not DisplayServer.window_can_draw()):
		printerr("Se necesita una ventana gráfica para medir. Usá -- --self-test para verificar el guion.")
		quit(2)
		return
	if synthetic:
		root.size = Vector2i(1100, 720)
		var known: Array[int] = [16666, 16667, 20000, 10000]
		var check := stats(known)
		if check.p50_ms != 16.666 or check.p95_ms != 20.0 or check.over_budget_pct != 50.0:
			quit(1)
			return
	var lab = Scene.instantiate()
	root.add_child(lab)
	await process_frame
	var viewport := root.get_visible_rect().size
	var center: Vector2 = lab.camera.unproject_position(Vector3(64, 42, 64))
	var last := center
	var intervals: Array[int] = []
	var warmup := 0.2 if synthetic else 30.0
	var duration := 0.5 if synthetic else 60.0
	var begin := Time.get_ticks_usec()
	var previous := begin
	var step := 0
	var recording := false
	var start_volume := 0.0
	while true:
		var now := Time.get_ticks_usec()
		var elapsed := step / 60.0 if synthetic else (now - begin) / 1000000.0
		if not synthetic and (root.get_visible_rect().size != viewport or not DisplayServer.window_is_focused() or not DisplayServer.window_can_draw()):
			printerr("Ensayo interrumpido por foco, ventana o resolución")
			quit(2)
			return
		if recording:
			intervals.append(16667 if synthetic else now - previous)
		elif elapsed >= warmup:
			recording = true
			start_volume = lab.total
		if elapsed >= warmup + duration:
			break
		if not idle:
			var pos := center + Vector2(125 * sin(elapsed * 3), 65 + 48 * sin(elapsed * 1.3)) * viewport.y / 720.0
			var event := InputEventMouseMotion.new()
			event.button_mask = MOUSE_BUTTON_MASK_LEFT
			event.position = pos
			event.relative = pos - last
			root.push_input(event, true)
			last = pos
		previous = now
		step += 1
		await process_frame
	var removed: float = lab.total - start_volume
	if intervals.is_empty() or (not idle and removed <= 0) or (idle and removed != 0):
		printerr("Ensayo inválido. Revisar cantidad de muestras y desgaste.")
		quit(1)
		return
	if synthetic:
		print("trial_self_test=OK mode=", "idle" if idle else "stroke")
	else:
		var result := stats(intervals)
		result["mode"] = "idle" if idle else "stroke"
		result["volume"] = removed
		result["resolution"] = str(viewport)
		result["renderer"] = RenderingServer.get_current_rendering_method()
		result["engine"] = Engine.get_version_info().string
		result["vsync"] = DisplayServer.window_get_vsync_mode()
		print("FRAME_TRIAL ", JSON.stringify(result))
	quit()
