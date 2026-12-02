extends Node
class_name ModulateAnimation


@export var duration: float = 1.0
@export var transition_type: Tween.TransitionType = Tween.TRANS_LINEAR
@export var ease_type: Tween.EaseType = Tween.EASE_IN_OUT
@export var modulate_before: Color = Color.WHITE
@export var modulate_after: Color = Color.WHITE
@export var play_on_ready: bool = false
@export var delay: float = 0

var tween: Tween

func _ready() -> void:
	if play_on_ready:
		play_animation()


func play_animation(reverse := false) -> void:
	if tween:
		tween.kill()
	
	if delay > 0:
		await get_tree().create_timer(delay).timeout
	
	var parent := get_parent() as Control
	parent.modulate = modulate_after if reverse else modulate_before
	
	tween = create_tween()
	var property_tween := tween.tween_property(
		parent,
		"modulate",
		modulate_before if reverse else modulate_after,
		duration
	)
	
	property_tween.set_trans(transition_type)
	property_tween.set_ease(ease_type)
	await tween.finished
