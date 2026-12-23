extends RefCounted
## Muestreo de un trazo proyectado, separado del valor económico.
const INTERVAL := 0.5
var last := Vector2.ZERO
var active := false
var remaining := INTERVAL


func cancel() -> void:
	active = false
	remaining = INTERVAL


func stroke(p: Vector2) -> PackedVector2Array:
	var samples := PackedVector2Array()
	if not p.is_finite():
		cancel()
		return samples
	var distance := last.distance_to(p)
	if not active or distance > 32.0:
		cancel()
		active = true
		last = p
		return samples
	var axis := last.direction_to(p)
	while distance >= remaining:
		last += axis * remaining
		samples.append(last)
		distance -= remaining
		remaining = INTERVAL
	remaining -= distance
	last = p
	return samples
