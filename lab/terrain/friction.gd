extends AudioStreamPlayer
## Estímulo sintético para comparar dos mapeos. No incluye un asset comercial.
const RATE := 22050
var adaptive := false
var smoothed_rate := 0.0
var level := 0.0


static func make_wave() -> AudioStreamWAV:
	var rng := RandomNumberGenerator.new()
	rng.seed = 12048
	var bytes := PackedByteArray()
	bytes.resize(RATE * 2)
	var slow := 0.0
	var fast := 0.0
	for i in RATE:
		var sample := rng.randf_range(-1.0, 1.0)
		slow += 0.09 * (sample - slow)
		fast += 0.48 * (sample - fast)
		var envelope := minf(1.0, mini(i, RATE - 1 - i) / 32.0)
		var grain := 0.82 + 0.18 * sin(TAU * i * 31.0 / RATE)
		var value := clampf((fast - slow) * envelope * grain, -1.0, 1.0)
		bytes.encode_s16(2 * i, roundi(value * 18000.0))
	var wave := AudioStreamWAV.new()
	wave.format = AudioStreamWAV.FORMAT_16_BITS
	wave.mix_rate = RATE
	wave.stereo = false
	wave.data = bytes
	wave.loop_mode = AudioStreamWAV.LOOP_FORWARD
	wave.loop_begin = 0
	wave.loop_end = RATE
	return wave


func _ready() -> void:
	stream = make_wave()
	volume_linear = 0.0
	play()


func advance(removed: float, seconds: float) -> void:
	if not is_finite(removed) or not is_finite(seconds) or seconds <= 0:
		silence()
		return
	var work := maxf(removed, 0.0)
	var weight := 1.0 - exp(-seconds / 0.055)
	smoothed_rate = lerpf(smoothed_rate, work / seconds, weight)
	var target := 0.20 if work > 0 else 0.0
	level = lerpf(level, target, 1.0 - exp(-seconds / (0.012 if work > 0 else 0.045)))
	if level < 0.0001:
		level = 0.0
	volume_linear = level
	pitch_scale = 0.82 + 0.36 * clampf(smoothed_rate / 800.0, 0, 1) if adaptive else 1.0


func silence() -> void:
	level = 0.0
	smoothed_rate = 0.0
	volume_linear = 0.0
	pitch_scale = 1.0
