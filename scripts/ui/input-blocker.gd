extends Control
class_name InputBlocker

@export var duration := .5

func _ready() -> void:
	start_free_timer()


func start_free_timer() -> void:
	await get_tree().create_timer(duration).timeout
	queue_free()
