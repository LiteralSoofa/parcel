extends Control
class_name QuitGamePopup



static var _scene := "uid://dm8gwqww16h3c"


static func create() -> QuitGamePopup:
	var scene: QuitGamePopup = SceneManager.factory_scenes[_scene].instantiate()
	return scene



func _on_back_button_pressed() -> void:
	SceneManager.pop()


func _on_quit_button_pressed() -> void:
	get_tree().quit()


func _handle_back() -> void:
	SceneManager.pop()
