extends SceneTree
## Compara el recorrido de celdas con intersección exhaustiva de la misma malla.
const Field := preload("res://field.gd")


func exhaustive(vertices: PackedVector3Array, origin: Vector3, ray: Vector3) -> Variant:
	var best = null
	for i in range(0, vertices.size(), 3):
		var p = Geometry3D.ray_intersects_triangle(origin, ray, vertices[i], vertices[i + 1], vertices[i + 2])
		if p != null and (best == null or p.y > best.y):
			best = p
	return best


func same(a: Variant, b: Variant) -> bool:
	if a == null or b == null:
		return a == b
	return a.distance_to(b) < 0.001


func _initialize() -> void:
	var field := Field.new()
	var rng := RandomNumberGenerator.new()
	var args := OS.get_cmdline_user_args()
	if args.size() > 1 or (args.size() == 1 and not args[0].is_valid_int()):
		printerr("Se espera una semilla entera después de --")
		quit(2)
		return
	rng.seed = args[0].to_int() if args.size() else 20261223
	var failures := 0
	var reference_misses := 0
	for i in 240:
		field.sand(Vector2(rng.randf_range(34, 94), rng.randf_range(34, 94)), 1.4, 17.0)
	var vertices := field.triangles(Vector2i.ZERO, Field.SIZE)
	for i in 100:
		var origin := Vector3(64 + 105 * sin(i), 75, 64 + 105 * cos(i))
		var target := Vector3(rng.randf_range(32, 96), 15, rng.randf_range(32, 96))
		if i < 4:
			origin = Vector3([0, 32, 64, 128][i], 85, 64)
			target = origin + Vector3.DOWN
		var direction := origin.direction_to(target)
		var expected = exhaustive(vertices, origin, direction.normalized())
		if not same(field.pick(origin, direction), expected):
			printerr("FAIL ray ", i)
			failures += 1
		if not same(field.pick_reference(origin, direction), expected):
			reference_misses += 1
	print("rays=100 failures=", failures, " reference_misses=", reference_misses)
	quit(1 if failures else 0)
