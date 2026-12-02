extends Control
class_name EndGamePopup


static var _scene := "uid://cxpekxoh42722"

@export var score_fill_duration: float = 1.5

@onready var score_bar: ProgressBar = %ScoreBar
@onready var score := %Score
@onready var next_button := %ElevButton_Next
@onready var back_button := %ElevButton_Back
@onready var retry_button := %ElevButton_Retry
@onready var star_1 := %Star1
@onready var star_2 := %Star2
@onready var star_3 := %Star3
@onready var star_1_anim := %Star1Animator
@onready var star_2_anim := %Star2Animator
@onready var star_3_anim := %Star3Animator

var level: PLevel
var next_level: PLevel
var tween: Tween


func _ready() -> void:
	_show_valid_button()
	score_bar.max_value = level.star_3_score
	tween = create_tween()
	tween.tween_property(score_bar, "value", level.score, score_fill_duration)
	tween.set_ease(Tween.EASE_OUT)
	
	if level.score >= level.star_1_score:
		star_1.show()
		star_1_anim.play_animation()
	
	if level.score >= level.star_2_score:
		star_2.show()
		star_2_anim.play_animation()
	
	if level.score >= level.star_3_score:
		star_3.show()
		star_3_anim.play_animation()


func _process(delta: float) -> void:
	score.text = str(roundi(score_bar.value))


static func create(lvl: PLevel) -> EndGamePopup:
	var node: EndGamePopup = SceneManager.factory_scenes[_scene].instantiate()
	node.level = lvl
	return node


func _show_valid_button() -> void:
	if level.score < level.star_1_score or LevelManager.get_level_data(level.pack_id, level.level_id + 1) == null:
		next_button.hide()
	else:
		retry_button.hide()
		next_level = LevelManager.load_level(level.pack_id, level.level_id + 1)
		if next_level == null:
			next_button.hide()


func _on_back_button_pressed() -> void:
	SceneManager.pop()
	SceneManager.pop()


func _on_next_button_pressed() -> void:
	var next_pop := PlayLevelPopup.create(next_level.pack_id, next_level.level_id)
	next_pop.num_of_scene_pops = 3
	SceneManager.push_node(next_pop, false)
	#SceneManager.pop()
	#SceneManager.pop()
	#SceneManager.push_node(next_level)
	

func _on_retry_button_pressed() -> void:
	if not LifeManager.check_lives():
		SceneManager.push(SceneManager.SCENE_OUT_OF_LIVES_POPUP, false)
		return

	var lvl_copy: PLevel = LevelManager.load_level(level.pack_id, level.level_id)
	if lvl_copy:
		SceneManager.pop()
		SceneManager.pop()
		SceneManager.push_node(lvl_copy)


func _handle_back() -> void:
	SceneManager.pop()
	SceneManager.pop()
	
