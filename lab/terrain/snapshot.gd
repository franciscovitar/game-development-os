extends RefCounted
## Demostración acotada a un escritor, sin Cloud. El directorio ya debe existir.
const Field := preload("res://field.gd")
const MAGIC := 0x46454C42
const VERSION := 2
const DIGEST_BYTES := 32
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


func digest(data: PackedByteArray) -> PackedByteArray:
	var ctx := HashingContext.new()
	if ctx.start(HashingContext.HASH_SHA256) != OK or ctx.update(data) != OK:
		return PackedByteArray()
	return ctx.finish()


func read_slot(name: String) -> Dictionary:
	var path := directory.path_join(name)
	if not FileAccess.file_exists(path):
		return {}
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return {"blocked": true, "reason": "read"}
	if file.get_length() < 8 or file.get_32() != MAGIC:
		return {}
	var version := file.get_32()
	if version != 1 and version != VERSION:
		return {"blocked": true, "reason": "version"}
	var length := BYTES + (DIGEST_BYTES if version == VERSION else 0)
	if file.get_length() != length:
		return {}
	file.seek(0)
	var payload := file.get_buffer(BYTES)
	if payload.size() != BYTES:
		return {}
	if version == VERSION:
		var expected := file.get_buffer(DIGEST_BYTES)
		if expected.size() != DIGEST_BYTES or digest(payload) != expected:
			return {}
	var generation := payload.decode_u32(8)
	if generation <= 0 or payload.decode_u32(12) != COUNT:
		return {}
	var values := payload.slice(16).to_float32_array()
	if not valid(values):
		return {}
	return {"generation": generation, "name": name, "values": values, "version": version}


func latest() -> Dictionary:
	var a := read_slot("a.bin")
	var b := read_slot("b.bin")
	if a.has("blocked"):
		return a
	if b.has("blocked"):
		return b
	if a.is_empty() and b.is_empty():
		for name in ["a.bin", "b.bin"]:
			if FileAccess.file_exists(directory.path_join(name)):
				return {"blocked": true, "reason": "damaged"}
		return {}
	if a.get("generation", 0) == b.get("generation", 0) and a.values != b.values:
		return {"blocked": true, "reason": "diverged"}
	return a if a.get("generation", 0) > b.get("generation", 0) else b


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
	var payload := PackedByteArray()
	payload.resize(16)
	payload.encode_u32(0, MAGIC)
	payload.encode_u32(4, VERSION)
	payload.encode_u32(8, generation)
	payload.encode_u32(12, COUNT)
	payload.append_array(values.to_byte_array())
	var checksum := digest(payload)
	if checksum.size() != DIGEST_BYTES:
		return FAILED
	var file := FileAccess.open(directory.path_join(target), FileAccess.WRITE)
	if file == null:
		return FileAccess.get_open_error()
	file.store_buffer(payload)
	file.store_buffer(checksum)
	file.flush()
	var error := file.get_error()
	file.close()
	if error != OK:
		return error
	var stored := read_slot(target)
	if stored.get("generation") != generation or stored.get("values") != values:
		return ERR_FILE_CORRUPT
	return OK
