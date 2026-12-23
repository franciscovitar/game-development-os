extends SceneTree
const Scene := preload("res://main.tscn")


func _initialize() -> void:
	call_deferred("run")


func run() -> void:
	var failures := 0
	var checks := 0
	var lab = Scene.instantiate()
	root.add_child(lab)
	for size in [Vector2i(800, 600), Vector2i(1280, 800), Vector2i(1920, 1080)]:
		root.size = size
		for pair in [["es", "RELIEVE"], ["en", "TERRAIN"], ["zh_Hans", "地形"]]:
			TranslationServer.set_locale(pair[0])
			for free in [false, true]:
				lab.total = 123456.75
				lab.free_mode = free
				lab._status()
				await process_frame
				var label: Label = lab.hud
				var fits: bool = label.get_rect().end.x <= size.x - 16 and label.get_rect().end.y <= size.y / 3
				var key := "HINT_FREE" if free else "HINT_HOLD"
				var resolved := label.text.contains(pair[1]) and label.text.contains(tr(key))
				if not fits or not resolved or not label.text.contains("123456.75"):
					printerr("FAIL ", size, pair, free, label.get_rect(), label.text)
					failures += 1
				checks += 1
	print("locale=", checks, " failures=", failures)
	quit(1 if failures else 0)
