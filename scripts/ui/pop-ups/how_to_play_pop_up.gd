extends Control
class_name HowToPlayPopup

static var _scene := "uid://bisdyiqa4hgkm"

static func create() -> HowToPlayPopup:
	var node: HowToPlayPopup = SceneManager.factory_scenes[_scene].instantiate()
	return node


func _on_elevated_button_back_pressed() -> void:
	SceneManager.pop()
