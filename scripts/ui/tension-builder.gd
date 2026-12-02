extends Control
class_name TensionBuilder

@export var level: PLevel
@export var tension_start_time := 10
@export var volume_factor: float = 1

@onready var border := %Border
@onready var tick_player := %TickPlayer
@onready var tock_player := %TockPlayer

var tension_time := 0.0
var last_second := -1
var is_tick := true


func _ready() -> void:
	border.modulate.a = 0
	Settings.sfx_volume_changed.connect(on_sfx_volume_changed)
	tick_player.volume_linear = 0
	tock_player.volume_linear = 0

func _process(delta: float) -> void:
	if level.remaining_time <= tension_start_time and not level.is_game_ended:
		tension_time += delta
		border.modulate.a = (sin(tension_time * PI * 2) + 1) / 4
		tick_player.volume_linear = clamp(tension_time * volume_factor, 0, Settings.sfx_volume)
		tock_player.volume_linear = clamp(tension_time * volume_factor, 0, Settings.sfx_volume)
		
		var current_second := ceili(tension_time)

		if current_second > last_second:
			last_second = current_second

			if is_tick:
				tick_player.play()
			else:
				tock_player.play()

			is_tick = not is_tick

	else:
		tension_time = 0.0
		border.modulate.a = 0.0
		last_second = -1
		is_tick = true


func on_sfx_volume_changed() -> void:
	tick_player.volume_linear = Settings.sfx_volume
	tock_player.volume_linear = Settings.sfx_volume
