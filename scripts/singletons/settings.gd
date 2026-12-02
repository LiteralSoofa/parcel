extends Node

const AMBIENCE_VOL_FACTOR = .2
var _music_volume := 1.0
var _ambience_volume := 1.0
var _sfx_volume := 1.0
var is_mute : bool = false

var music_volume:
	set(value):
		_music_volume = value
		music_volume_changed.emit()
	get():
		if is_mute:
			return 0
		return _music_volume


var ambience_volume:
	set(value):
		_ambience_volume = value
		ambience_volume_changed.emit()
	get():
		if is_mute:
			return 0
		return _ambience_volume

var ambience_volume_factored:
	get():
		if is_mute:
			return 0
		return _ambience_volume * AMBIENCE_VOL_FACTOR

var sfx_volume:
	set(value):
		_sfx_volume = value
		sfx_volume_changed.emit()
	get():
		if is_mute:
			return 0
		return _sfx_volume


func _ready() -> void:
	music_volume = SaveManager.data.music_volume
	ambience_volume = SaveManager.data.ambience_volume
	sfx_volume = SaveManager.data.sfx_volume
	

func mute_sounds() -> void:
	is_mute = true
	music_volume_changed.emit()
	sfx_volume_changed.emit()
	ambience_volume_changed.emit()


func unmute_sounds() -> void:
	is_mute = false
	music_volume_changed.emit()
	sfx_volume_changed.emit()
	ambience_volume_changed.emit()
	

signal music_volume_changed
signal sfx_volume_changed
signal ambience_volume_changed
