extends Control
class_name CreditsPopUp

static var _scene := "uid://dyjfnhrl43lbo"

static func create() -> CreditsPopUp:
	var node: CreditsPopUp = SceneManager.factory_scenes[_scene].instantiate()
	return node


func _on_elevated_button_back_pressed() -> void:
	SceneManager.pop()
