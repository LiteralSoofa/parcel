@tool
extends EditorScript

const ROOT := "res://assets/level-packs"


func _run():
	var packs_dir := DirAccess.open(ROOT)

	if packs_dir == null:
		push_error("Could not open: " + ROOT)
		return

	for pack_name in packs_dir.get_directories():
		if not pack_name.begins_with("pack-"):
			continue

		var pack_id := int(pack_name.trim_prefix("pack-"))
		var pack_path := ROOT + "/" + pack_name

		_process_pack(pack_path, pack_id)

	print("Finished updating all packs and levels.")


func _process_pack(pack_path: String, pack_id: int):
	# Process pack.tres
	var pack_path_file := pack_path + "/pack.tres"

	if ResourceLoader.exists(pack_path_file):
		var pack = load(pack_path_file)

		if pack != null:
			pack.pack_id = pack_id
			ResourceSaver.save(pack, pack_path_file)

	# Process levels
	var levels_path := pack_path + "/levels"
	var levels_dir := DirAccess.open(levels_path)

	if levels_dir == null:
		return

	for level_name in levels_dir.get_files():
		if not level_name.begins_with("level-") or not level_name.ends_with(".tres"):
			continue

		var level_id := int(
			level_name
				.trim_prefix("level-")
				.trim_suffix(".tres")
		)

		var level_path := levels_path + "/" + level_name
		var level = load(level_path)

		if level != null:
			level.pack_id = pack_id
			level.level_id = level_id
			ResourceSaver.save(level, level_path)
