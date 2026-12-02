@tool
extends Button
class_name ElevatedButton


@export var corner_radius: int = 8
@export var corner_detail: int = 8
@export var elevation: int = 6
@export var is_down: bool = false
@export var left_margin: int = 0
@export var top_margin: int = 0
@export var right_margin: int = 0
@export var bottom_margin: int = 0
@export var icon_texture: Texture2D 
@export var icon_tint: Color = Color.WHITE
@export var label_text: String = ""
@export var label_font_size: int = 16
@export var label_font_color: Color = Color("3f5366")
@export var button_tint: Color = Color.WHITE

@onready var top_margin_cont: MarginContainer = %TopMargin
@onready var bot_margin_cont: MarginContainer = %BottomMargin
@onready var top_panel: PanelContainer = %TopPanel
@onready var bot_panel: PanelContainer = %BottomPanel
@onready var content_margin: MarginContainer = %ContentMargin
@onready var icon_texture_rect: TextureRect = %Icon
@onready var text_label: Label = %Text
@onready var audio_player: AudioStreamPlayer = %AudioStreamPlayer_Down
@onready var audio_player2: AudioStreamPlayer = %AudioStreamPlayer_AlreadyDown


func _ready() -> void:
	top_margin_cont.add_theme_constant_override("margin_bottom", elevation)
	bot_margin_cont.add_theme_constant_override("margin_top", elevation)
	
	modulate = button_tint
	
	var stylebox := top_panel.get_theme_stylebox("panel").duplicate() as StyleBoxFlat
	stylebox.corner_radius_top_left = corner_radius
	stylebox.corner_radius_top_right = corner_radius
	stylebox.corner_radius_bottom_left = corner_radius
	stylebox.corner_radius_bottom_right = corner_radius
	stylebox.corner_detail = corner_detail
	top_panel.add_theme_stylebox_override("panel", stylebox)
	
	stylebox = bot_panel.get_theme_stylebox("panel").duplicate() as StyleBoxFlat
	stylebox.corner_radius_top_left = corner_radius
	stylebox.corner_radius_top_right = corner_radius
	stylebox.corner_radius_bottom_left = corner_radius
	stylebox.corner_radius_bottom_right = corner_radius
	stylebox.corner_detail = corner_detail
	bot_panel.add_theme_stylebox_override("panel", stylebox)
	
	content_margin.add_theme_constant_override("margin_left", left_margin)
	content_margin.add_theme_constant_override("margin_top", top_margin)
	content_margin.add_theme_constant_override("margin_right", right_margin)
	content_margin.add_theme_constant_override("margin_bottom", bottom_margin)
	
	icon_texture_rect.texture = icon_texture
	icon_texture_rect.modulate = icon_tint
	
	text_label.text = label_text
	text_label.add_theme_font_size_override("font_size", label_font_size)
	text_label.modulate = label_font_color
	
	if is_down:
		deactivate_button()
	
	Settings.sfx_volume_changed.connect(on_sfx_volume_changed)
	on_sfx_volume_changed()


func deactivate_button() -> void:
	is_down = true
	top_margin_cont.add_theme_constant_override("margin_bottom", 0)
	top_margin_cont.add_theme_constant_override("margin_top", elevation)


func activate_button() -> void:
	is_down = false
	top_margin_cont.add_theme_constant_override("margin_bottom", elevation)
	top_margin_cont.add_theme_constant_override("margin_top", 0)


func _on_button_down() -> void:
	if is_down:
		audio_player2.play()
		return

	deactivate_button()
	audio_player.play()


func _on_button_up() -> void:
	if is_queued_for_deletion():
		return
	
	activate_button()


func on_sfx_volume_changed() -> void:
	audio_player.volume_linear = Settings.sfx_volume
	audio_player2.volume_linear = Settings.sfx_volume
