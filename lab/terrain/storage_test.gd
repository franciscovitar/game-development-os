extends SceneTree

const Snapshot := preload("res://snapshot.gd")
const Field := preload("res://field.gd")
var failures := 0
var checks := 0


func expect(ok: bool, label: String) -> void:
	checks += 1
	if not ok:
		printerr("FAIL ", label)
		failures += 1


func _initialize() -> void:
	var folder := OS.get_user_data_dir().path_join("scratch_%d_%d" % [OS.get_process_id(), Time.get_ticks_usec()])
	if DirAccess.make_dir_absolute(folder) != OK:
		quit(1)
		return
	var store := Snapshot.new(folder)
	var field := Field.new()
	expect(store.latest().is_empty(), "empty")
	expect(store.save(field.heights) == OK, "first")
	var first := field.heights.duplicate()
	field.sand(Vector2(64, 64), 3, 5)
	expect(store.save(field.heights) == OK, "second")
	expect(store.latest().values == field.heights, "round trip")
	var path := folder.path_join("b.bin")
	var file := FileAccess.open(path, FileAccess.WRITE)
	file.store_32(Snapshot.MAGIC)
	file.close()
	expect(store.latest().values == first, "interrupted write")
	expect(store.save(field.heights) == OK, "recover")
	file = FileAccess.open(path, FileAccess.READ_WRITE)
	file.seek(16)
	file.store_float(0.25)
	file.close()
	expect(store.latest().get("name") == "a.bin", "finite damage")
	expect(store.save(field.heights) == OK, "recover after finite damage")
	file = FileAccess.open(path, FileAccess.READ_WRITE)
	file.seek(16)
	file.store_float(NAN)
	file.close()
	expect(store.latest().values == first, "nonfinite")
	expect(store.save(PackedFloat32Array()) == ERR_INVALID_DATA, "wrong length")
	file = FileAccess.open(path, FileAccess.READ_WRITE)
	file.seek(4)
	file.store_32(99)
	file.close()
	expect(store.latest().has("blocked"), "version")
	expect(store.save(first) == ERR_UNAVAILABLE, "prevent downgrade")
	expect(store.read_slot("a.bin").values == first, "preserve previous")
	# Una v1 sintética sin suma de comprobación se migra conservando el original.
	file = FileAccess.open(path, FileAccess.WRITE)
	for number in [Snapshot.MAGIC, 1, 7, Snapshot.COUNT]:
		file.store_32(number)
	file.store_buffer(first.to_byte_array())
	file.close()
	expect(store.latest().get("generation") == 7, "legacy")
	expect(store.save(field.heights) == OK, "migrate on next write")
	expect(store.latest().get("generation") == 8, "continue generation")
	expect(store.latest().get("version") == 2, "new format")
	expect(store.latest().get("values") == field.heights, "migrated values")
	expect(store.read_slot("b.bin").get("generation") == 7, "preserve legacy")
	var path_a := folder.path_join("a.bin")
	file = FileAccess.open(path_a, FileAccess.READ_WRITE)
	file.seek(8)
	file.store_32(11)
	file.close()
	expect(store.latest().get("generation") == 7, "generation damage")
	file = FileAccess.open(path_a, FileAccess.WRITE)
	for number in [Snapshot.MAGIC, 1, 7, Snapshot.COUNT]:
		file.store_32(number)
	file.store_buffer(field.heights.to_byte_array())
	file.close()
	expect(store.latest().get("reason") == "diverged", "equal revision conflict")
	expect(store.save(first) == ERR_UNAVAILABLE, "do not resolve conflict silently")
	for name in ["a.bin", "b.bin"]:
		file = FileAccess.open(folder.path_join(name), FileAccess.WRITE)
		file.store_32(Snapshot.MAGIC)
		file.close()
	expect(store.latest().has("blocked"), "damaged is not empty")
	expect(store.save(first) == ERR_UNAVAILABLE, "preserve damaged slots")
	expect(FileAccess.get_file_as_bytes(path_a).size() == 4, "no overwrite")
	for name in ["a.bin", "b.bin"]:
		DirAccess.remove_absolute(folder.path_join(name))
	expect(DirAccess.remove_absolute(folder) == OK, "cleanup")
	print("storage=", checks, " failures=", failures)
	quit(1 if failures else 0)
