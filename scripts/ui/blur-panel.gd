extends Control
class_name BlurPanel

@export var blur_power: float = 1

@onready var blur_panel: ColorRect = %BlurPanel
@onready var blur_panel2: ColorRect = %BlurPanel2


func _ready() -> void:
	var blur_material := blur_panel.material as ShaderMaterial
	blur_material.set_shader_parameter("blur_size", blur_power)
	
	var blur_material2 := blur_panel2.material as ShaderMaterial
	blur_material2.set_shader_parameter("blur_size", blur_power)
