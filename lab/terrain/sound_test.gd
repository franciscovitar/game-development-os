extends SceneTree
const Friction := preload("res://friction.gd")
var failures := 0
var checks := 0


func check(ok: bool, label: String) -> void:
	checks += 1
	if not ok:
		printerr("FAIL ", label)
		failures += 1


func _initialize() -> void:
	call_deferred("run")


func run() -> void:
	var a := Friction.new()
	var b := Friction.new()
	b.adaptive = true
	root.add_child(a)
	root.add_child(b)
	var wave := a.stream as AudioStreamWAV
	check(wave.data == b.stream.data, "same source")
	check(wave.data.size() == 2 * Friction.RATE, "pcm")
	check(wave.loop_end == Friction.RATE and not wave.stereo, "loop")
	var peak := 0
	var pcm := wave.data
	for i in Friction.RATE:
		peak = maxi(peak, absi(pcm.decode_s16(i * 2)))
	check(peak > 0 and peak <= 18000, "signal")
	check(pcm.decode_s16(0) == 0 and pcm.decode_s16(pcm.size() - 2) == 0, "endpoints")
	for work in [1.0, 10.0, 50.0]:
		a.advance(work, 0.016)
		b.advance(work, 0.016)
		check(a.level == b.level and a.level <= 0.20, "gain matched")
		check(a.pitch_scale == 1.0, "fixed pitch")
		check(b.pitch_scale >= 0.819 and b.pitch_scale <= 1.181, "bounded pitch")
	check(b.pitch_scale > a.pitch_scale, "high response")
	for i in 60:
		b.advance(0.0, 1.0 / 60)
	check(b.level == 0.0, "release")
	a.advance(NAN, 1.0)
	check(a.level == 0.0, "invalid")
	a.advance(1.0, 0.01)
	a.silence()
	check(a.level == 0.0, "focus loss")
	a.stop()
	b.stop()
	await create_timer(0.2).timeout
	print("sound=", checks, " failures=", failures)
	quit(1 if failures else 0)
