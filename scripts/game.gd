extends Node2D


@onready var scene_manager := %SceneManager
@onready var background := %Background
@onready var splash := %Splash
@onready var music_player := %MusicPlayer
@onready var meow_player := %MeowPlayer

@export var background_ids: Array[int] = []

static var num: int = 0
var vol_tween: Tween


func _ready() -> void:
	background.texture = BackgroundManager.BACKGROUND[background_ids.pick_random()]
	remove_after_delay(splash, 1)
	Settings.music_volume_changed.connect(on_music_volume_changed)
	meow_player.volume_linear = Settings.sfx_volume
	
	music_player.volume_linear = 0
	vol_tween = create_tween()
	vol_tween.tween_property(music_player, "volume_linear", Settings.music_volume, 15.0)


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		pass


func remove_after_delay(node: Node, delay: float) -> void:
	await get_tree().create_timer(delay).timeout
	music_player.play()
	if is_instance_valid(node):
		node.queue_free()
		music_player.play()
	SceneManager.push(SceneManager.SCENE_MAIN_MENU)
	

func on_music_volume_changed() -> void:
	if vol_tween and vol_tween.is_valid():
		vol_tween.kill()
	music_player.volume_linear = Settings.music_volume
	
