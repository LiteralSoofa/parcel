extends Node


const SAVE_PATH := "user://save.tres"
const CUR_SAVE_VERSION_CODE: int = 5
var data: SaveData


func _ready() -> void:
	load_save()
	Events.level_ended.connect(on_leved_ended)


func load_save() -> void:
	if ResourceLoader.exists(SAVE_PATH):
		data = load(SAVE_PATH)
		handle_diff_save_version(data)
	else:
		data = SaveData.new()
		save_game()


func save_game() -> void:
	ResourceSaver.save(data, SAVE_PATH)


func handle_diff_save_version(old_save: SaveData) -> void:
	if old_save.version_code != CUR_SAVE_VERSION_CODE:
		old_save.hearts = LifeManager.MAX_LIVES
	
	if old_save.version_code < CUR_SAVE_VERSION_CODE:
		for id: String in old_save.level_scores.keys():
			var score: int = old_save.level_scores[id]
			var pack_id = int(id.split("_")[0])
			var level_id = int(id.split("_")[1])
			var new_level_data: LevelData = LevelManager.get_level_data(pack_id, level_id)
			
			if not new_level_data:
					old_save.level_scores.erase("%d_%d" % [pack_id, level_id])
					break
					
			if score < new_level_data.star_1_score:
				old_save.level_scores[id] = new_level_data.star_1_score
	
	old_save.version_code = CUR_SAVE_VERSION_CODE


func on_leved_ended(level: PLevel) -> void:
	var lvl_key := get_level_save_key_from_level(level)
	
	if data.level_scores.keys().has(lvl_key):
		var old_score := data.level_scores[lvl_key]
		if level.score > old_score:
			data.level_scores[lvl_key] = level.score
			save_game()
	else:
		data.level_scores[lvl_key] = level.score
		Events.new_level_unlocked.emit(level.pack_id + (level.level_id + 1 / 30), level.level_id + 1 % 30)
		save_game()


func get_level_save_key_from_level(level: PLevel) -> String:
	return get_level_save_key_from_ids(level.pack_id, level.level_id)



func get_level_save_key_from_level_data(level: LevelData) -> String:
	return get_level_save_key_from_ids(level.pack_id, level.level_id)


func get_level_save_key_from_ids(pack_id: int, level_id: int) -> String:
	var result: String = "%d_%d" % [pack_id, level_id]
	return result
