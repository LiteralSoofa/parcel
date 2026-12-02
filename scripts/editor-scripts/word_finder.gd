@tool
extends EditorScript
class_name WordFinder

const PACK_ID := 4
const LEVEL_ID := 4

static var lvl_scene := preload("res://scenes/level.tscn")

static var PACKS: Dictionary[int, PackData]
static var LEVELS: Dictionary[int, Dictionary]
static var dictionary: Dictionary = preload("res://assets/data/word-list-by-letter-and-length.json").data
static var letter_points := {
	"E": 1,
	"T": 1,
	"A": 1,
	"O": 1,
	"I": 1,
	"N": 2,
	"S": 2,
	"H": 2,
	"R": 2,
	"D": 2,
	"L": 3,
	"C": 3,
	"U": 3,
	"M": 3,
	"W": 4,
	"F": 4,
	"G": 4,
	"Y": 4,
	"P": 5,
	"B": 5,
	"V": 5,
	"K": 5,
	"J": 6,
	"X": 6,
	"Q": 6,
	"Z": 6,
}


func _run() -> void:
	initialize()
	

static func get_level_word_dict(pack_id: int, level_id: int) -> Dictionary:
	var level_data := get_level_data(pack_id, level_id)
	var rng := RandomNumberGenerator.new()
	rng.seed = level_data.rng_seed
	var current_poll = get_random_letters(level_data, rng)
	print("Poll: %s" % str(current_poll))
	var words: Dictionary = {}
	
	for length in range(3, 9):
		for word : String in dictionary[level_data.starting_letter][str(length)]:
			var copy_poll = []
			for letter in current_poll:
				copy_poll.append(letter)
				
			var is_valid := true
			for c in word.substr(1):
				if c in copy_poll:
					copy_poll.remove_at(copy_poll.find(c))
				else:
					is_valid = false
					break
			
			if is_valid:
				words[word] = calculate_word_value(word)

	var keys := words.keys()
	keys.sort_custom(func(a, b): return words[a] > words[b])
	
	var sorted_words := {}
	for key in keys:
		sorted_words[key] = words[key]
	
	print("Constructable Words:")
	print(sorted_words)
	
	return sorted_words
	
static func initialize() -> void:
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



static func get_level_data(pack_id: int, level_id: int) -> LevelData:
	if pack_id >= len(LEVELS) or pack_id < 0:
		return null
	
	var pack := LEVELS[pack_id]
	
	if level_id >= len(pack) or level_id < 0:
		return null
	
	var lvl_data: LevelData = pack[level_id]
	return lvl_data
	
	
static func get_random_letters(level_data: LevelData, rng: RandomNumberGenerator) -> Array[String]:
	var arr: Array[String] = []
	
	for n in range(level_data.poll_size):
		var idx := rng.randi() % len(level_data.poll)
		arr.append(level_data.poll[idx])
	
	arr.sort()
	
	return arr


static func calculate_word_value(word: String) -> int:
	var value := 0
	for c in word:
		value += letter_points[c]
	return value
