extends Control
class_name ScoreBar

@export var level: PLevel
@onready var star1_control: Control = %Star1Control
@onready var star2_control: Control = %Star2Control
@onready var star3_control: Control = %Star3Control
@onready var star1_anim: ScaleAnimator = %Star1Animator
@onready var star2_anim: ScaleAnimator = %Star2Animator
@onready var star3_anim: ScaleAnimator = %Star3Animator
@onready var star1: Control = %Star1
@onready var star2: Control = %Star2
@onready var star3: Control = %Star3
@onready var panel: Panel = %Panel
@onready var fg_panel: Panel = %FGPanel
var pixel_per_score: float


func _ready() -> void:
	fg_panel.size.x = 0


func init_bar(level: PLevel) -> void:
	self.level = level
	await get_tree().process_frame
	pixel_per_score = panel.size.x / level.star_3_score
	star1_control.position.x = pixel_per_score * level.star_1_score
	star2_control.position.x = pixel_per_score * level.star_2_score
	star3_control.position.x = pixel_per_score * level.star_3_score


func set_score(score: int) -> void:
	fg_panel.size.x = min(pixel_per_score * score, panel.size.x)
	
	if score >= level.star_1_score and not star1.visible:
		star1.show()
		star1_anim.play_animation()
	if score >= level.star_2_score and not star2.visible:
		star2.show()
		star2_anim.play_animation()
	if score >= level.star_3_score and not star3.visible:
		star3.show()
		star3_anim.play_animation()
