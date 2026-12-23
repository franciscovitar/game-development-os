extends SceneTree
## Mide sólo construcción de buffers de posiciones en CPU. Sin envío a GPU, color ni dibujo.
const Field := preload("res://field.gd")


func _initialize() -> void:
	var field := Field.new()
	for run in 4:
		var width := 32 if run < 2 else 128
		var reference := run % 2 == 0
		var times: Array[int] = []
		var size := 0
		for i in 53:
			var t := Time.get_ticks_usec()
			var vertices := field.reference_triangles(Vector2i.ZERO, width) if reference else field.triangles(Vector2i.ZERO, width)
			var elapsed := Time.get_ticks_usec() - t
			size = vertices.size()
			if i >= 3:
				times.append(elapsed)
		times.sort()
		print(("reference " if reference else "direct ") + "cells=%d vertices=%d n=50 median_us=%.1f p95_us=%d" % [
			width * width, size, (times[24] + times[25]) / 2.0, times[47]])
	quit()
