extends Resource
class_name LevelData

@export var pack_id: int = 0
@export var level_id: int = 0
@export var starting_letter: String = "A"
@export var max_time: float = 120
@export var poll_size: int = 26
@export var poll: Array[String] = [
	"A", "B", "C", "D", "E", "F", "G",
	"H", "I", "J", "K", "L", "M", "N",
	"O", "P", "Q", "R", "S", "T", "U",
	"V", "W", "X", "Y", "Z"
	]
@export var rng_seed: int = 69
@export var star_1_score: int = 100
@export var star_2_score: int = 150
@export var star_3_score: int = 200
@export var background_id: int = 0
@export var ambience_id: String
@export var is_chaos_level: bool = false
@export var is_fast_level: bool = false
@export var is_one_shot_level: bool = false

var save_key:
	get:
		return "%d_%d" % [pack_id, level_id]
