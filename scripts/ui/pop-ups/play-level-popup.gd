extends Control
class_name PlayLevelPopup

static var _scene := "uid://c4y8ebvey2hpf"


@onready var level_name := %LevelName
@onready var level_desc := %LevelDescription
@onready var score_list := %Scores
@onready var letter_poll := %LetterPoll
@onready var starting_letter := %StartingLetter
@onready var poll_size := %PollSize
@onready var chaos_panel := %ChaosPanel
@onready var fast_panel := %FastPanel
@onready var one_shot_panel := %OneShotPanel


var level_data: LevelData
var num_of_scene_pops := 1

static func create(pack_id: int, level_id: int) -> PlayLevelPopup:
	var lvl_data: LevelData = LevelManager.get_level_data(pack_id, level_id)
	
	if not lvl_data:
		return null
	
	var node: PlayLevelPopup = SceneManager.factory_scenes[_scene].instantiate()
	node.level_data = lvl_data
	return node


func _ready() -> void:
	level_name.text = "Level %d" % (level_data.level_id + 1)
	score_list.text = "1 Star: %d\n2 Stars: %d\n3 Stars: %d" % [level_data.star_1_score, level_data.star_2_score, level_data.star_3_score]
	level_desc.text = "Use any words to reach the target scores in %d seconds." % level_data.max_time
	starting_letter.text = "Starting Letter: " + level_data.starting_letter
	
	letter_poll.text = "Letters:"
	for letter in level_data.poll:
		letter_poll.text += " " + letter
	
	poll_size.text = "Poll Size: %d" % level_data.poll_size
	
	if level_data.is_chaos_level:
		chaos_panel.show()
		level_desc.text += "\n\nChaos Level: Some letters will be shuffled every time a key is pressed."
	
	if level_data.is_fast_level:
		fast_panel.show()
		level_desc.text += "\n\nFast Level: This level's timer is lower than usual."
	
	if level_data.is_one_shot_level:
		one_shot_panel.show()
		level_desc.text = "Use only one word to reach the target scores in %d seconds." % level_data.max_time
	
	
func _on_back_button_pressed() -> void:
	SceneManager.pop()


func _on_play_button_pressed() -> void:
	if not LifeManager.check_lives():
		SceneManager.push(SceneManager.SCENE_OUT_OF_LIVES_POPUP, false)
		return
	
	var lvl: PLevel = LevelManager.load_level(level_data.pack_id, level_data.level_id)
	for i in num_of_scene_pops:
		SceneManager.pop()
	if lvl:
		SceneManager.push_node(lvl)


func _handle_back() -> void:
	SceneManager.pop()
