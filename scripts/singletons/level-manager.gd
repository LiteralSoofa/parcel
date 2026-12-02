extends Node


var lvl_scene := preload("res://scenes/level.tscn")

var PACKS: Dictionary[int, PackData]
var LEVELS: Dictionary[int, Dictionary]#[int, LevelData]


func _ready() -> void:
	for pack_id in range(5):
		PACKS[pack_id] = load("res://assets/level-packs/pack-" 
					+ str(pack_id) + "/pack.tres")
					
		LEVELS[pack_id] = {}
		
		for level_id in range(30):
			LEVELS[pack_id][level_id] = load("res://assets/level-packs/pack-" 
					+ str(pack_id) 
					+ "/levels/level-"
					+ str(level_id)
					+ ".tres")


func load_level(pack_id: int, level_id: int) -> PLevel:
	var lvl_data: LevelData = get_level_data(pack_id, level_id)
	
	if lvl_data == null:
		return null
	
	var lvl: PLevel = lvl_scene.instantiate()
	lvl.starting_letter = lvl_data.starting_letter
	lvl.max_time = lvl_data.max_time
	lvl.poll_size = lvl_data.poll_size
	lvl.poll = lvl_data.poll
	lvl.rng_seed = lvl_data.rng_seed
	lvl.star_1_score = lvl_data.star_1_score
	lvl.star_2_score = lvl_data.star_2_score
	lvl.star_3_score = lvl_data.star_3_score
	lvl.background_id = lvl_data.background_id
	lvl.ambience_id = lvl_data.ambience_id
	lvl.level_id = level_id
	lvl.pack_id = pack_id
	lvl.is_chaos_level = lvl_data.is_chaos_level
	lvl.is_fast_level = lvl_data.is_fast_level
	lvl.is_one_shot_level = lvl_data.is_one_shot_level
	return lvl


func get_level_data(pack_id: int, level_id: int) -> LevelData:
	if pack_id >= len(LEVELS) or pack_id < 0:
		return null
	
	var pack := LEVELS[pack_id]
	
	if level_id >= len(pack) or level_id < 0:
		return null
	
	
	var lvl_data: LevelData = pack[level_id]
	return lvl_data


func get_pack_data(pack_id: int) -> PackData:
	if pack_id >= len(LEVELS) or pack_id < 0:
		return null
	
	var pack_data: PackData = PACKS[pack_id]
	return pack_data


func get_all_packs() -> Array[PackData]:
	return PACKS.values()


func get_all_levels_for_pack(pack_id) -> Array[LevelData]:
	return LEVELS[pack_id].values()


func is_pack_locked(pack_data: PackData) -> bool:
	if OS.has_feature("editor"):
		return false
	
	if pack_data.pack_id == 0:
		return false
	
	var prev_lvl_data := get_level_data(pack_data.pack_id - 1, len(LEVELS[pack_data.pack_id]) - 1)
	
	if not prev_lvl_data:    # idk if this is necessary, will check later
		return true
	
	var prev_score: Variant = SaveManager.data.level_scores.get(SaveManager.get_level_save_key_from_level_data(prev_lvl_data))
	if not prev_score:
		return true
	
	if prev_score > prev_lvl_data.star_1_score:
		return false
	
	return true


func is_level_locked(level_data: LevelData) -> bool:
	if OS.has_feature("editor"):
		return false
		
	if level_data.level_id == 0:
		return false
	
	var prev_level_id: String = SaveManager.get_level_save_key_from_ids(level_data.pack_id, level_data.level_id - 1)
	var prev_lvl_score: Variant = SaveManager.data.level_scores.get(prev_level_id)
	
	if not prev_lvl_score:
		return true
	
	var prev_lvl_complete: bool = prev_lvl_score >= LevelManager.get_level_data(level_data.pack_id, level_data.level_id - 1).star_1_score
	
	return not prev_lvl_complete
