extends RefCounted
## Demostración acotada a un escritor, sin Cloud. El directorio ya debe existir.
const Field := preload("res://field.gd")
const MAGIC := 0x46454C42
const VERSION := 1
const COUNT := Field.STRIDE * Field.STRIDE
const BYTES := 16 + COUNT * 4
var directory: String


func _init(folder: String) -> void:
	directory = folder


func valid(values: PackedFloat32Array) -> bool:
	if values.size() != COUNT:
		return false
	for height in values:
		if not is_finite(height) or height < 0 or height > Field.PEAK:
			return false
	return true


func read_slot(name: String) -> Dictionary:
	var path := directory.path_join(name)
	if not FileAccess.file_exists(path):
		return {}
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return {"blocked": true}
	if file.get_length() < 8 or file.get_32() != MAGIC:
		return {}
	if file.get_32() != VERSION:
		return {"blocked": true}
	if file.get_length() != BYTES:
		return {}
	var generation := file.get_32()
	if generation <= 0 or file.get_32() != COUNT:
		return {}
	var values := file.get_buffer(COUNT * 4).to_float32_array()
	if not valid(values):
		return {}
	return {"generation": generation, "name": name, "values": values}


func latest() -> Dictionary:
	var a := read_slot("a.bin")
	var b := read_slot("b.bin")
	if a.has("blocked") or b.has("blocked"):
		return {"blocked": true}
	if a.get("generation", 0) > b.get("generation", 0):
		return a
	return b


func save(values: PackedFloat32Array) -> Error:
	if not valid(values):
		return ERR_INVALID_DATA
	var current := latest()
	if current.has("blocked"):
		return ERR_UNAVAILABLE
	var target := "b.bin" if current.get("name") == "a.bin" else "a.bin"
	var generation: int = current.get("generation", 0) + 1
	if generation > 0xffffffff:
		return ERR_UNAVAILABLE
	var file := FileAccess.open(directory.path_join(target), FileAccess.WRITE)
	if file == null:
		return FileAccess.get_open_error()
	file.store_32(MAGIC)
	file.store_32(VERSION)
	file.store_32(generation)
	file.store_32(COUNT)
	file.store_buffer(values.to_byte_array())
	file.flush()
	var error := file.get_error()
	file.close()
	if error != OK:
		return error
	var stored := read_slot(target)
	if stored.get("generation") != generation or stored.get("values") != values:
		return ERR_FILE_CORRUPT
	return OK
