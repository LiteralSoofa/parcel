extends Control
class_name SettingsPopUp

static var _scene := "uid://du5mtgsrcatc8"

@onready var music_vol_slider: HSlider = %MusicVolSlider
@onready var sfx_vol_slider: HSlider = %SFXVolSlider
@onready var ambience_vol_slider: HSlider = %AmbienceVolSlider
@onready var prev_music_vol: float = Settings.music_volume
@onready var prev_amb_vol: float = Settings.ambience_volume
@onready var prev_sfx_vol: float = Settings.sfx_volume

var lvl: PLevel

func _ready() -> void:
	music_vol_slider.value = Settings.music_volume
	ambience_vol_slider.value = Settings.ambience_volume
	sfx_vol_slider.value = Settings.sfx_volume


static func create(level: PLevel) -> SettingsPopUp:
	var node: SettingsPopUp = SceneManager.factory_scenes[_scene].instantiate()
	node.lvl = level
	return node


func _on_music_vol_slider_value_changed(value: float) -> void:
	Settings.music_volume = value


func _on_sfx_vol_slider_value_changed(value: float) -> void:
	Settings.sfx_volume = value


func _on_ambience_vol_slider_value_changed(value: float) -> void:
	Settings.ambience_volume = value


func _on_music_vol_slider_drag_ended(value_changed: bool) -> void:
	if value_changed:
		SaveManager.data.music_volume = Settings.music_volume


func _on_sfx_vol_slider_drag_ended(value_changed: bool) -> void:
	if value_changed:
		SaveManager.data.sfx_volume = Settings.sfx_volume


func _on_ambience_vol_slider_drag_ended(value_changed: bool) -> void:
	if value_changed:
		SaveManager.data.ambience_volume = Settings.ambience_volume


func _handle_back() -> void:
	Settings.music_volume = prev_music_vol
	Settings.ambience_volume = prev_amb_vol
	Settings.sfx_volume = prev_sfx_vol
	SceneManager.pop()
	if lvl:
		lvl.is_settings_pop_up_active = false


func _on_elevated_button_save_pressed() -> void:
	SaveManager.save_game()
	SceneManager.pop()
	if lvl:
		lvl.is_settings_pop_up_active = false
