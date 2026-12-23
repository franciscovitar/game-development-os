extends SceneTree

const Feedback := preload("res://feedback.gd")
var failures := 0
var checks := 0


func expect(ok: bool, label: String) -> void:
	checks += 1
	if not ok:
		printerr("FAIL ", label)
		failures += 1


func _initialize() -> void:
	var rule := Feedback.new()
	for i in 10:
		expect(rule.multiplier(Vector2(i % 2, 0), i * 0.2) == 1, "jitter")
	rule.cancel()
	for i in 8:
		var power := rule.multiplier(Vector2((i % 2) * 3, 0), i * 0.3)
		expect(power == clampi(i - 2, 1, 3), "cadence")
	expect(rule.multiplier(Vector2.ZERO, 3.2) == 1, "rest")
	expect(rule.multiplier(Vector2(60, 0), 3.3) == 1, "jump")
	expect(Feedback.spread(PackedFloat32Array([5, 5, 5, 5])) == 0, "level")
	expect(Feedback.spread(PackedFloat32Array([5, 3, 5, 3])) == 1, "slope")
	expect(is_inf(Feedback.spread(PackedFloat32Array([5]))), "tiny")
	expect(is_inf(Feedback.spread(PackedFloat32Array([NAN, 1, 2, 3]))), "invalid")
	print("feedback=", checks, " failures=", failures)
	quit(1 if failures else 0)
