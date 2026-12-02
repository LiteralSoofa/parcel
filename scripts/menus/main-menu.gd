extends Control


@onready var anim_left := %SlideLeftAnimator
@onready var anim_right := %SlideRightAnimator
@onready var anim_mod := %ModulateAnimator
@onready var achievements_button := %Button_Achievements

func _ready() -> void:
	if not GodotPlayGameServices.android_plugin:
		achievements_button.hide()


func _on_play_button_pressed() -> void:
	anim_mod.play_animation(true)
	await anim_left.play_animation()
	offset_transform_position = Vector2.ZERO
	modulate = Color.WHITE
	SceneManager.push(SceneManager.SCENE_PLAY_MENU)


func _on_tutorial_button_pressed() -> void:
	var pop := HowToPlayPopup.create()
	SceneManager.push_node(pop, false)


func _on_settings_button_pressed() -> void:
	var pop := SettingsPopUp.create(null)
	SceneManager.push_node(pop, false)


func _handle_back() -> void:
	var pop := QuitGamePopup.create()
	SceneManager.push_node(pop, false)


func _on_button_credits_pressed() -> void:
	var pop := CreditsPopUp.create()
	SceneManager.push_node(pop, false)


func _on_achievements_button_pressed() -> void:
	AchievementsManager.show_achievements()
