extends RefCounted
## Coordenadas locales. Una celda mide 1 × 1 en XZ. Diagonal inferior izquierda a superior derecha en índices (B-C).

const SIZE := 128
const STRIDE := SIZE + 1
const BLOCK := 32
const SIDE := 4
const PEAK := 42.0

var heights := PackedFloat32Array()


func _init() -> void:
	heights.resize(STRIDE * STRIDE)
	for z in STRIDE:
		for x in STRIDE:
			var p := Vector2(x, z) - Vector2(64, 64)
			var radial := maxf(0.0, 1.0 - p.length() / 63.0)
			var ridges := 1.0 + 0.13 * sin(6.0 * p.angle()) * (1.0 - radial)
			heights[z * STRIDE + x] = PEAK * radial * ridges


func point(x: int, z: int) -> Vector3:
	return Vector3(x, heights[z * STRIDE + x], z)


func altitude(p: Vector2) -> float:
	if not p.is_finite() or p.x < 0 or p.y < 0 or p.x > SIZE or p.y > SIZE:
		return NAN
	var x := mini(floori(p.x), SIZE - 1)
	var z := mini(floori(p.y), SIZE - 1)
	var u := p.x - x
	var v := p.y - z
	var i := z * STRIDE + x
	var b := heights[i + 1]
	var c := heights[i + STRIDE]
	if u + v <= 1.0:
		return heights[i] * (1.0 - u - v) + b * u + c * v
	return heights[i + STRIDE + 1] * (u + v - 1.0) + b * (1.0 - v) + c * (1.0 - u)


func sand(p: Vector2, radius: float, depth: float) -> Dictionary:
	var dirty := {}
	var removed := 0.0
	if not is_finite(altitude(p)) or not is_finite(radius) or not is_finite(depth) or radius <= 0 or depth <= 0:
		return {"removed": removed, "dirty": dirty}
	radius = minf(radius, SIZE * 2.0)
	for z in range(maxi(0, ceili(p.y - radius)), mini(SIZE, floori(p.y + radius)) + 1):
		for x in range(maxi(0, ceili(p.x - radius)), mini(SIZE, floori(p.x + radius)) + 1):
			var weight := 1.0 - p.distance_squared_to(Vector2(x, z)) / (radius * radius)
			if weight <= 0.0:
				continue
			var i := z * STRIDE + x
			var old := heights[i]
			heights[i] = maxf(0.0, old - depth * weight)
			var delta_h := old - heights[i]
			if delta_h <= 0:
				continue
			# Integral exacta por triángulos de área 1/2. A,D pesan 1/6 y B,C 2/6 por celda.
			for cz in range(maxi(0, z - 1), mini(SIZE - 1, z) + 1):
				for cx in range(maxi(0, x - 1), mini(SIZE - 1, x) + 1):
					removed += delta_h * (1.0 if x - cx == z - cz else 2.0) / 6.0
					dirty[Vector2i(floori(float(cx) / BLOCK), floori(float(cz) / BLOCK))] = true
	return {"removed": removed, "dirty": dirty}


func reference_triangles(origin: Vector2i, width: int = BLOCK) -> PackedVector3Array:
	var vertices := PackedVector3Array()
	vertices.resize(width * width * 6)
	var index := 0
	for z in range(origin.y, origin.y + width):
		for x in range(origin.x, origin.x + width):
			var a := point(x, z)
			var b := point(x + 1, z)
			var c := point(x, z + 1)
			var d := point(x + 1, z + 1)
			for vertex: Vector3 in [a, b, c, b, d, c]:
				vertices[index] = vertex
				index += 1
	return vertices


func triangles(origin: Vector2i, width: int = BLOCK) -> PackedVector3Array:
	var vertices := PackedVector3Array()
	vertices.resize(width * width * 6)
	var index := 0
	for z in range(origin.y, origin.y + width):
		var row := z * STRIDE
		for x in range(origin.x, origin.x + width):
			var i := row + x
			var b := Vector3(x + 1, heights[i + 1], z)
			var c := Vector3(x, heights[i + STRIDE], z + 1)
			vertices[index] = Vector3(x, heights[i], z)
			vertices[index + 1] = b
			vertices[index + 2] = c
			vertices[index + 3] = b
			vertices[index + 4] = Vector3(x + 1, heights[i + STRIDE + 1], z + 1)
			vertices[index + 5] = c
			index += 6
	return vertices


func pick_reference(origin: Vector3, direction: Vector3) -> Variant:
	# Aproximación para cámara elevada. Localiza el primer cambio de signo y lo refina.
	if not origin.is_finite() or not direction.is_finite() or direction.y >= -0.001:
		return null
	var ray := direction.normalized()
	if ray.y > -0.1 or origin.y < 0.0:
		return null
	var start := maxf(0.0, (origin.y - PEAK) / -ray.y)
	var end := origin.y / -ray.y
	var count := maxi(1, ceili((end - start) / 0.25))
	var previous := start
	for step in count + 1:
		var t := lerpf(start, end, float(step) / count)
		var hit := origin + ray * t
		var h := altitude(Vector2(hit.x, hit.z))
		if is_finite(h) and hit.y <= h + 0.00001:
			for refinement in 14:
				var mid := (previous + t) * 0.5
				var sample := origin + ray * mid
				var level := altitude(Vector2(sample.x, sample.z))
				if is_finite(level) and sample.y <= level:
					t = mid
				else:
					previous = mid
			return origin + ray * t
		previous = t
	return null


func pick(origin: Vector3, direction: Vector3) -> Variant:
	# DDA en XZ. El primer intervalo con cruce gana, incluso en crestas finas.
	if not origin.is_finite() or not direction.is_finite() or direction.is_zero_approx():
		return null
	var ray := direction.normalized()
	if ray.y > -0.1 or origin.y < 0.0:
		return null
	var first := maxf(0.0, (origin.y - PEAK) / -ray.y)
	var end := origin.y / -ray.y
	for axis in [0, 2]:
		if ray[axis] == 0:
			if origin[axis] < 0 or origin[axis] > SIZE:
				return null
			continue
		var a: float = -origin[axis] / ray[axis]
		var b: float = (SIZE - origin[axis]) / ray[axis]
		first = maxf(first, minf(a, b))
		end = minf(end, maxf(a, b))
	if first > end:
		return null
	var enter := origin + ray * first
	var x := clampi(floori(enter.x), 0, SIZE - 1)
	var z := clampi(floori(enter.z), 0, SIZE - 1)
	var sx := int(signf(ray.x))
	var sz := int(signf(ray.z))
	var dx := absf(1.0 / ray.x) if sx else INF
	var dz := absf(1.0 / ray.z) if sz else INF
	var tx := (x + maxi(0, sx) - origin.x) / ray.x if sx else INF
	var tz := (z + maxi(0, sz) - origin.z) / ray.z if sz else INF
	for step in (SIZE * 2 + 2):
		if x < 0 or z < 0 or x >= SIZE or z >= SIZE:
			break
		var a := point(x, z)
		var b := point(x + 1, z)
		var c := point(x, z + 1)
		var d := point(x + 1, z + 1)
		var p = Geometry3D.ray_intersects_triangle(origin, ray, a, b, c)
		var q = Geometry3D.ray_intersects_triangle(origin, ray, b, d, c)
		if p != null and q != null:
			return p if p.y >= q.y else q
		if p != null or q != null:
			return p if p != null else q
		if minf(tx, tz) > end + 0.00001:
			break
		if tx < tz:
			x += sx
			tx += dx
		else:
			z += sz
			tz += dz
	return null
