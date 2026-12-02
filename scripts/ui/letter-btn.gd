extends PanelContainer
class_name LetterButton

static var _scene := "uid://cl5j7prulihly"

enum LetterButtonType {
	Letter,
	Backspace,
	Enter
}

signal pressed

@export var letter: String = "A"
@export var button_type := LetterButtonType.Letter
@export var elevation := 6

@onready var top_margin_container: MarginContainer = %TopMarginContainer
@onready var bottom_margin_container: MarginContainer = %BottomMarginContainer
@onready var audio_player: AudioStreamPlayer = %AudioStreamPlayer_Down
@onready var audio_player2: AudioStreamPlayer = %AudioStreamPlayer_AlreadyDown
@onready var letter_label: Label = %LetterLabel
@onready var letter_score: Label = %LetterScore
@onready var anim_node: ScaleAnimation = %ReadyScaleAnimation

var is_timer_going := false
var is_down := false
var cooldown: float = 0.0
var repeat_id := 0

func _ready() -> void:
	set_letter(letter)
	top_margin_container.add_theme_constant_override("margin_bottom", elevation)
	bottom_margin_container.add_theme_constant_override("margin_top", elevation)
	Settings.sfx_volume_changed.connect(on_sfx_volume_changed)
	on_sfx_volume_changed()


static func create(text: String) -> LetterButton:
	var btn: LetterButton = SceneManager.factory_scenes[_scene].instantiate()
	btn.letter = text.to_upper()
	return btn


func set_letter(letter: String):
	self.letter = letter.to_upper()
	
	if self.letter == "<":
		button_type = LetterButtonType.Backspace
		cooldown = .15
	elif self.letter == "ENTER":
		button_type = LetterButtonType.Enter
	else:
		letter_score.text = str(Wordbook.letter_points.get(letter))
	
	letter_label.text = self.letter


func _on_button_button_down() -> void:
	if is_down:
		audio_player2.play()
		return
	
	pressed.emit()
	deactivate_button()
	audio_player.play()
	
	if cooldown > 0:
		repeat_id += 1
		_repeat_action(repeat_id)


func _on_button_button_up() -> void:
	if is_queued_for_deletion():
		return
	
	if button_type != LetterButtonType.Letter:
		activate_button()


func _repeat_action(id: int) -> void:
	is_timer_going = true

	await get_tree().create_timer(cooldown).timeout

	while is_down and id == repeat_id:
		pressed.emit()
		audio_player.play()

		await get_tree().create_timer(cooldown).timeout

	is_timer_going = false


func deactivate_button() -> void:
	is_down = true
	top_margin_container.add_theme_constant_override("margin_bottom", 0)
	top_margin_container.add_theme_constant_override("margin_top", elevation)
	
	
func activate_button() -> void:
	is_down = false
	top_margin_container.add_theme_constant_override("margin_bottom", elevation)
	top_margin_container.add_theme_constant_override("margin_top", 0)
	
	
func on_sfx_volume_changed() -> void:
	audio_player.volume_linear = Settings.sfx_volume
	audio_player2.volume_linear = Settings.sfx_volume
