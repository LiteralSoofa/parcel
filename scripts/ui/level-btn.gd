extends PanelContainer
class_name LevelButton

static var _scene := "uid://o72krg7fgh5b"

@export var elevation := 6
@export var active_star_color := Color("ffc400")
@export var deactive_star_color := Color("c4c4c4ff")

@onready var top_margin_container: MarginContainer = %TopMarginContainer
@onready var bottom_margin_container: MarginContainer = %BottomMarginContainer
@onready var audio_player: AudioStreamPlayer = %AudioStreamPlayer_Down
@onready var audio_player2: AudioStreamPlayer = %AudioStreamPlayer_AlreadyDown
@onready var level_name: Label = %LevelName
@onready var star1 := %Star1
@onready var star2 := %Star2
@onready var star3 := %Star3
@onready var lock_texture := %LockTexture
@onready var image_face := %ImageFace
@onready var chaos_icon := %ChaosPanel
@onready var fast_icon := %FastPanel
@onready var one_shot_icon := %OneShotPanel
@onready var anim := %ScaleAnimation
@onready var anim_control := %AnimControl

var level_data: LevelData
var is_down := false
var _text := ""

var text: String:
	set(value):
		_text = value
		if level_name:
			level_name.text = _text
	get:
		return _text


signal pressed


func _ready() -> void:
	level_name.text = str(level_data.level_id + 1)
	top_margin_container.add_theme_constant_override("margin_bottom", elevation)
	bottom_margin_container.add_theme_constant_override("margin_top", elevation)
	level_data = LevelManager.get_level_data(level_data.pack_id, level_data.level_id)
	
	var saved_score: Variant = SaveManager.data.level_scores.get(level_data.save_key)
	if saved_score:
		update_stars(saved_score)
	else:
		star1.modulate = deactive_star_color
		star2.modulate = deactive_star_color
		star3.modulate = deactive_star_color
	
	if not level_data.is_chaos_level:
		chaos_icon.hide()
	
	if not level_data.is_fast_level:
		fast_icon.hide()
	
	if not level_data.is_one_shot_level:
		one_shot_icon.hide()
	
	update_locked_state()
	
	Events.level_ended.connect(on_level_ended)
	Settings.sfx_volume_changed.connect(on_sfx_volume_changed)
	on_sfx_volume_changed()
	
	anim_control.scale = Vector2.ZERO
	anim.delay = level_data.level_id * .025
	anim.play_animation()


static func create(lvl_data: LevelData) -> LevelButton:
	var btn: LevelButton = SceneManager.factory_scenes[_scene].instantiate()
	btn.level_data = lvl_data
	return btn


func _on_button_button_down() -> void:
	if is_down or LevelManager.is_level_locked(level_data):
		audio_player2.play()
		return

	deactivate_button()
	audio_player.play()


func update_stars(score: int) -> void:
	#if not score:
		#star1.modulate = deactive_star_color
		#star2.modulate = deactive_star_color
		#star3.modulate = deactive_star_color
		#return
	
	var cur_lvl_save_id: String = SaveManager.get_level_save_key_from_level_data(level_data)
	var saved_score: Variant = SaveManager.data.level_scores.get(cur_lvl_save_id)

	if not saved_score:
		return
	
	if saved_score > score:
		return
	
	if score >= level_data.star_3_score:
		star1.modulate = active_star_color
		star2.modulate = active_star_color
		star3.modulate = active_star_color
	elif score >= level_data.star_2_score:
		star1.modulate = active_star_color
		star2.modulate = active_star_color
		star3.modulate = deactive_star_color
	elif score >= level_data.star_1_score:
		star1.modulate = active_star_color
		star2.modulate = deactive_star_color
		star3.modulate = deactive_star_color
	else:
		star1.modulate = deactive_star_color
		star2.modulate = deactive_star_color
		star3.modulate = deactive_star_color


func _on_button_button_up() -> void:
	if is_queued_for_deletion():
		return

	activate_button()


func deactivate_button() -> void:
	is_down = true
	top_margin_container.add_theme_constant_override("margin_bottom", 0)
	top_margin_container.add_theme_constant_override("margin_top", elevation)


func activate_button() -> void:
	is_down = false
	top_margin_container.add_theme_constant_override("margin_bottom", elevation)
	top_margin_container.add_theme_constant_override("margin_top", 0)


func _on_button_pressed() -> void:
	if LevelManager.is_level_locked(level_data):
		return
	
	var play_popup := PlayLevelPopup.create(level_data.pack_id, level_data.level_id)
	SceneManager.push_node(play_popup, false)


func on_level_ended(level: PLevel) -> void:
	if level.pack_id != level_data.pack_id:
		return
		
	if level.level_id == level_data.level_id:
		update_stars(level.score)
	
	if level.level_id == level_data.level_id - 1:
		update_locked_state()


func on_sfx_volume_changed() -> void:
	audio_player.volume_linear = Settings.sfx_volume
	audio_player2.volume_linear = Settings.sfx_volume


func update_locked_state() -> void:
	if LevelManager.is_level_locked(level_data):
		image_face.modulate.a = 0
		lock_texture.modulate.a = 1
	else:
		image_face.modulate.a = 1
		lock_texture.modulate.a = 0
