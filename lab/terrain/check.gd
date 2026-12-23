extends SceneTree

const Field := preload("res://field.gd")
const Brush := preload("res://brush.gd")
var failures := 0
var checks := 0


func expect(condition: bool, label: String) -> void:
	checks += 1
	if not condition:
		printerr("FAIL ", label)
		failures += 1


func volume(field: Field) -> float:
	var v := 0.0
	var vertices := field.triangles(Vector2i.ZERO, Field.SIZE)
	for p in vertices:
		v += p.y / 6.0
	return v


func _initialize() -> void:
	var field := Field.new()
	expect(field.heights.size() == 16641, "grid")
	expect(field.altitude(Vector2(64, 64)) == 42.0, "peak")
	expect(is_nan(field.altitude(Vector2(-1, 2))), "outside")
	expect(field.altitude(Vector2(128, 128)) == 0, "edge")
	var top = field.pick(Vector3(64, 70, 64), Vector3.DOWN)
	expect(top != null and absf(top.y - 42) < 0.001, "vertical hit")
	expect(field.pick(Vector3(-5, 70, -5), Vector3.DOWN) == null, "miss")
	var angled = field.pick(Vector3(80, 95, 90), Vector3(-0.2, -1, -0.25))
	expect(angled != null and absf(angled.y - field.altitude(Vector2(angled.x, angled.z))) < 0.001, "inclined")
	for z in Field.SIDE:
		for x in Field.SIDE:
			var offset := Vector2i(x, z) * Field.BLOCK
			expect(field.triangles(offset) == field.reference_triangles(offset), "geometry parity")
	var before := volume(field)
	var change := field.sand(Vector2(64, 64), 0.5, 3.0)
	expect(change.dirty.size() == 4, "four chunks")
	expect(is_equal_approx(change.removed, 3.0), "central weight")
	expect(absf(before - volume(field) - change.removed) < 0.00001, "mass")
	for key: Vector2i in change.dirty:
		expect(field.triangles(key * Field.BLOCK).has(Vector3(64, 39, 64)), "shared corner")
	expect(field.sand(Vector2(64, 64), 0.5, 100).removed == 39.0, "clamp")
	expect(field.sand(Vector2(64, 64), 0.5, 1).removed == 0, "no phantom reward")
	expect(field.sand(Vector2.ZERO, NAN, 1).dirty.is_empty(), "bad radius")
	expect(field.sand(Vector2(64, 64), 1, -1).dirty.is_empty(), "negative")
	field.heights.fill(1.0)
	expect(is_equal_approx(volume(field), 16384.0), "plane integral")
	expect(is_equal_approx(field.sand(Vector2.ZERO, 0.5, 1).removed, 1.0 / 6), "border integral")
	field.heights.fill(0.0)
	field.heights[Field.STRIDE + 1] = 1.0
	expect(field.altitude(Vector2(0.5, 0.5)) == 0, "diagonal")
	expect(field.altitude(Vector2(0.75, 0.75)) == 0.5, "second triangle")
	for fps in [30, 60, 144]:
		var brush := Brush.new()
		var samples := PackedVector2Array()
		for i in fps + 1:
			samples.append_array(brush.stroke(Vector2(16.25 * i / fps, 0)))
		expect(samples.size() == 32, "stroke count %d" % fps)
		expect(brush.stroke(Vector2(16.25, 0)).is_empty(), "stationary")
		expect(brush.stroke(Vector2(100, 0)).is_empty(), "jump")
		brush.cancel()
		expect(brush.stroke(Vector2(104, 0)).is_empty(), "re-entry")
	print("checks=", checks, " failures=", failures)
	quit(1 if failures else 0)
