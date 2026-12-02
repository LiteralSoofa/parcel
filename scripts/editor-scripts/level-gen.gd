@tool
extends EditorScript

const COPY_DIR := "res://assets/level-packs/pack-0/levels"
const PASTE_DIR := "res://assets/level-packs/pack-4/levels"


func _run() -> void:
	WordFinder.initialize()
	
	var dir_copy := DirAccess.open(COPY_DIR)
	var dir_paste := DirAccess.open(PASTE_DIR)
	
	if dir_copy == null or dir_paste == null:
		push_error("Could not open directories.")
		return

	dir_copy.list_dir_begin()
	dir_paste.list_dir_begin()
	
	var file_name := dir_paste.get_next()

	while file_name != "":
		if not dir_paste.current_is_dir() and file_name.ends_with(".tres"):
			_edit_resource(COPY_DIR.path_join(file_name), PASTE_DIR.path_join(file_name))

		file_name = dir_paste.get_next()

	dir_copy.list_dir_end()
	dir_paste.list_dir_end()

	print("Batch edit finished. %s" % PASTE_DIR)


func _edit_resource(path_copy: String, path_paste: String) -> void:
	var res_copy: LevelData = load(path_copy)
	var res_paste: LevelData = load(path_paste)
	
	if res_copy == null or res_paste == null:
		push_error("Failed to load.")
		return

	if res_paste.level_id < 5:
		return
	
	var chars: Array[String] = []
	for c in "QWERTYUIOPASDFGHJKLZXCVBNM":
		chars.append(c)
	
	# Modify properties here
	res_paste.starting_letter = chars.pick_random()
	res_paste.max_time = res_copy.max_time - 10
	res_paste.poll_size = clampi(res_copy.poll_size - 5 + randi_range(0, 15), 13, 25)
	
	
	res_copy.poll.remove_at(randi() % len(res_copy.poll))
	res_paste.poll = res_copy.poll
	
	print("BBBBBBBBBBBBBBBBB: %d" % res_paste.star_1_score)
	res_paste.rng_seed = res_copy.rng_seed + randi_range(0, 200)
	res_paste.star_1_score = round((res_copy.star_1_score + 25) / 5.0) * 5
	res_paste.star_2_score = round((res_copy.star_2_score + 35) / 5.0) * 5
	res_paste.star_3_score = round((res_copy.star_3_score + 45) / 5.0) * 5
	
	print("AAAAAAAAAAAAAAA: %d" % (round((res_copy.star_1_score + 25) / 5.0) * 5))
	
	res_paste.is_fast_level = false
	res_paste.is_chaos_level = false
	res_paste.is_one_shot_level = false
	
	match randi() % 6:
		0:
			res_paste.is_fast_level = true
			res_paste.max_time = 30 + randi_range(0, 4) * 10
			res_paste.star_1_score = round((res_paste.star_1_score * .7) / 5.0) * 5
			res_paste.star_2_score = round((res_paste.star_2_score * .7) / 5.0) * 5
			res_paste.star_3_score = round((res_paste.star_3_score * .7) / 5.0) * 5
		1:
			res_paste.is_chaos_level = true
		2:
			res_paste.is_one_shot_level = true
			res_paste.max_time = 20 + randi_range(0, 1) * 10
			var words := WordFinder.get_level_word_dict(res_paste.pack_id, res_paste.level_id)
			res_paste.star_3_score = words.values()[0]
			res_paste.star_1_score = words.values()[-1]
			res_paste.star_2_score = words.values()[int(len(words) / 2.0 - 1)]
			
			
	#res_paste.is_chaos_level = randi() % 3 == 0
	
	var error := ResourceSaver.save(res_paste, path_paste)

	if error != OK:
		push_error("Failed to save.")
	else:
		print("Edited.")
