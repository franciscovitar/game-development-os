extends Node3D

const Field := preload("res://field.gd")
const Brush := preload("res://brush.gd")
# Escala de entrada. A 720 px de alto, INTERVAL=0.5 equivale a 2 px.
const INPUT_HEIGHT := 180.0

# Registrar al iniciar la escena, después de que el editor haya importado el CSV.
const TRANSLATIONS := [
	preload("res://localization.es.translation"),
	preload("res://localization.en.translation"),
	preload("res://localization.zh_Hans.translation"),
]

var field := Field.new()
var brush := Brush.new()
var blocks := {}
var camera := Camera3D.new()
var hud := Label.new()
var material := StandardMaterial3D.new()
var angle := 0.55
var distance := 136.0
var pending := {}
var total := 0.0
var free_mode := false


func _ready() -> void:
	for translation in TRANSLATIONS:
		TranslationServer.add_translation(translation)
	get_viewport().size_changed.connect(brush.cancel)
	material.vertex_color_use_as_albedo = true
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	add_child(camera)
	camera.current = true
	_place_camera()
	for z in Field.SIDE:
		for x in Field.SIDE:
			var key := Vector2i(x, z)
			var block := MeshInstance3D.new()
			block.material_override = material
			blocks[key] = block
			add_child(block)
			_refresh(key)
	add_child(hud)
	hud.position = Vector2(24, 20)
	hud.add_theme_font_size_override("font_size", 18)
	hud.add_theme_constant_override("outline_size", 6)
	_status()


func _exit_tree() -> void:
	for translation in TRANSLATIONS:
		TranslationServer.remove_translation(translation)


func _status() -> void:
	var mode := tr("MODE_FREE") if free_mode else tr("MODE_HOLD")
	var hint := tr("HINT_FREE") if free_mode else tr("HINT_HOLD")
	hud.text = "%s   /   %s   /   %s\n%s    ·    %s" % [
		tr("TERRAIN_HEADER"), tr("REMOVED") % total, mode, hint, tr("ACTIONS")]
	hud.reset_size()


static func face_colors(vertices: PackedVector3Array) -> PackedColorArray:
	var light_direction := Vector3(-1, 1, 0.4).normalized()
	const LOW := Color("65c3b3")
	const MID := Color("698eaf")
	const HIGH := Color("eef9ff")
	var colors := PackedColorArray()
	colors.resize(vertices.size())
	for i in range(0, vertices.size(), 3):
		var a := vertices[i]
		var normal := (vertices[i + 2] - a).cross(vertices[i + 1] - a).normalized()
		var light := 0.6 + 0.4 * maxf(0, normal.dot(light_direction))
		var tone := LOW if a.y < 8 else MID
		if a.y > 24.0:
			tone = HIGH
		var shade := Color(tone.r * light, tone.g * light, tone.b * light)
		colors[i] = shade
		colors[i + 1] = shade
		colors[i + 2] = shade
	return colors


func _refresh(key: Vector2i) -> void:
	var vertices := field.triangles(key * Field.BLOCK)
	var colors := face_colors(vertices)
	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = vertices
	arrays[Mesh.ARRAY_COLOR] = colors
	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	blocks[key].mesh = mesh


func _place_camera() -> void:
	var center := Vector3(64, 12, 64)
	camera.position = center + distance * Vector3(sin(angle), 1.1, cos(angle)).normalized()
	camera.look_at(center)
	brush.cancel()


func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT or what == NOTIFICATION_WM_MOUSE_EXIT:
		brush.cancel()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_F:
				free_mode = not free_mode
				brush.cancel()
				_status()
			KEY_Q, KEY_E:
				angle += 0.2 if event.keycode == KEY_E else -0.2
				_place_camera()
			KEY_R:
				get_tree().reload_current_scene()
	elif event is InputEventMouseButton:
		brush.cancel()
		if event.pressed and event.button_index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN]:
			distance = clampf(distance + (-8 if event.button_index == MOUSE_BUTTON_WHEEL_UP else 8), 80, 200)
			_place_camera()
	elif event is InputEventMouseMotion:
		if not free_mode and not (event.button_mask & MOUSE_BUTTON_MASK_LEFT):
			brush.cancel()
			return
		if event.relative.is_zero_approx():
			return
		var rect := get_viewport().get_visible_rect()
		if not rect.has_point(event.position) or rect.size.y <= 0:
			brush.cancel()
			return
		# Calcular las muestras del gesto antes de consultar el terreno cambiante.
		var scale_factor := INPUT_HEIGHT / rect.size.y
		for sample in brush.stroke(event.position * scale_factor):
			var pixel := sample / scale_factor
			var point = field.pick(camera.project_ray_origin(pixel), camera.project_ray_normal(pixel))
			if point == null:
				continue
			var result := field.sand(Vector2(point.x, point.z), 4.0, 0.12)
			total += result.removed
			pending.merge(result.dirty)


func _process(_delta: float) -> void:
	if pending.is_empty():
		return
	for key: Vector2i in pending:
		_refresh(key)
	pending.clear()
	_status()
