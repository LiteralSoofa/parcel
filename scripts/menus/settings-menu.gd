extends Control
class_name SettingsMenu


@onready var music_vol_slider: HSlider = %MusicVolSlider
@onready var sfx_vol_slider: HSlider = %SFXVolSlider
@onready var ambience_vol_slider: HSlider = %AmbienceVolSlider



func _ready() -> void:
	music_vol_slider.value = Settings.music_volume
	ambience_vol_slider.value = Settings.ambience_volume
	sfx_vol_slider.value = Settings.sfx_volume
	

func _on_button_pressed() -> void:
	SceneManager.pop()


func _on_music_vol_slider_value_changed(value: float) -> void:
	Settings.music_volume = value


func _on_sfx_vol_slider_value_changed(value: float) -> void:
	Settings.sfx_volume = value


func _on_ambience_vol_slider_value_changed(value: float) -> void:
	Settings.ambience_volume = value

func _on_music_vol_slider_drag_ended(value_changed: bool) -> void:
	if value_changed:
		SaveManager.data.music_volume = Settings.music_volume
		SaveManager.save_game()


func _on_sfx_vol_slider_drag_ended(value_changed: bool) -> void:
	if value_changed:
		SaveManager.data.sfx_volume = Settings.sfx_volume
		SaveManager.save_game()


func _on_ambience_vol_slider_drag_ended(value_changed: bool) -> void:
	if value_changed:
		SaveManager.data.ambience_volume = Settings.ambience_volume
		SaveManager.save_game()

func _handle_back() -> void:
	SceneManager.pop()
