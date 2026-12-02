extends AudioStreamPlayer
class_name AmbiencePlayer

var vol_tween := create_tween()


func _ready() -> void:
	setup()


func setup() -> void:
	if not stream:
		return
		
	Settings.ambience_volume_changed.connect(on_ambience_volume_changed)
	
	play()
	seek(randf_range(0.0, stream.get_length()))
	
	volume_linear = 0
	vol_tween.tween_property(self, "volume_linear", Settings.ambience_volume_factored, 10.0)


func on_ambience_volume_changed() -> void:
	vol_tween.stop()
	volume_linear = Settings.ambience_volume_factored
