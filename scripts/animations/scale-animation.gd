extends Node
class_name ScaleAnimation


@export var duration: float = 1.0
@export var transition_type: Tween.TransitionType = Tween.TRANS_LINEAR
@export var ease_type: Tween.EaseType = Tween.EASE_IN_OUT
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
	parent.pivot_offset_ratio = Vector2(0.5, 0.5)
	parent.scale = Vector2.ONE if reverse else Vector2.ZERO
	
	tween = create_tween()
	
	var property_tween := tween.tween_property(
		parent,
		"scale",
		Vector2.ZERO if reverse else Vector2.ONE,
		duration
	)
	
	property_tween.set_trans(transition_type as Tween.TransitionType)
	property_tween.set_ease(ease_type as Tween.EaseType)
	await tween.finished
