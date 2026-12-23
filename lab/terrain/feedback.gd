extends RefCounted
## Variante de diseño. Sólo recibe posiciones válidas de contacto en XZ y segundos activos.
const LEG := 2.0
const GAP := 0.6
var anchor := Vector2.ZERO
var heading := Vector2.ZERO
var last_time := -1.0
var turn_time := -1.0
var previous_period := 0.0
var streak := 0


func cancel() -> void:
	last_time = -1.0
	turn_time = -1.0
	previous_period = 0.0
	streak = 0
	heading = Vector2.ZERO


func multiplier(p: Vector2, seconds: float) -> float:
	if not p.is_finite() or not is_finite(seconds) or seconds < 0:
		cancel()
		return 1.0
	if last_time < 0 or seconds < last_time or seconds - last_time > GAP or anchor.distance_to(p) > 32:
		cancel()
		last_time = seconds
		anchor = p
		return 1.0
	last_time = seconds
	if turn_time >= 0 and seconds - turn_time > GAP:
		streak = 0
		previous_period = 0.0
	if p.distance_to(anchor) >= LEG:
		var direction := anchor.direction_to(p)
		if heading.dot(direction) < -0.6:
			var period := seconds - turn_time
			if turn_time >= 0 and period >= 0.15 and period <= GAP:
				if previous_period > 0 and absf(period - previous_period) <= 0.25 * previous_period:
					streak = mini(streak + 1, 2)
				else:
					streak = 0
				previous_period = period
			else:
				previous_period = 0.0
				streak = 0
			turn_time = seconds
		heading = direction
		anchor = p
	return 1.0 + streak


static func spread(zone: PackedFloat32Array) -> float:
	# Welford. Población completa de un rectángulo fijo elegido al iniciar la capa.
	if zone.size() < 4:
		return INF
	var mean := 0.0
	var m2 := 0.0
	var n := 0
	for height in zone:
		if not is_finite(height) or height < 0:
			return INF
		n += 1
		var delta := height - mean
		mean += delta / n
		m2 += delta * (height - mean)
	return sqrt(maxf(0.0, m2 / n))
