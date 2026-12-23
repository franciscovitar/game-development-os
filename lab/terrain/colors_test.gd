extends SceneTree
const Lab := preload("res://main.gd")
const Field := preload("res://field.gd")


func reference(vertices: PackedVector3Array) -> PackedColorArray:
	var colors := PackedColorArray()
	colors.resize(vertices.size())
	for i in range(0, vertices.size(), 3):
		var a := vertices[i]
		var normal := (vertices[i + 2] - a).cross(vertices[i + 1] - a).normalized()
		var light := 0.6 + 0.4 * maxf(0, normal.dot(Vector3(-1, 1, 0.4).normalized()))
		var tone := Color("65c3b3") if a.y < 8 else Color("698eaf")
		if a.y > 24.0:
			tone = Color("eef9ff")
		for j in 3:
			colors[i + j] = Color(tone.r * light, tone.g * light, tone.b * light)
	return colors


func _initialize() -> void:
	var field := Field.new()
	var failures := 0
	for pass_id in 2:
		if pass_id == 1:
			field.sand(Vector2(64, 64), 18.0, 23.0)
		for z in Field.SIDE:
			for x in Field.SIDE:
				var vertices := field.triangles(Vector2i(x, z) * Field.BLOCK)
				if Lab.face_colors(vertices) != reference(vertices):
					failures += 1
	print("colors=32 failures=", failures)
	quit(1 if failures else 0)
