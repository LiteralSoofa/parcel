extends Control
class_name EndGameQuestionPopup


var level: PLevel

static var _scene := "uid://djhtpd7pdjmv5"


static func create(level: PLevel) -> EndGameQuestionPopup:
	var scene: EndGameQuestionPopup = SceneManager.factory_scenes[_scene].instantiate()
	scene.level = level
	return scene


func _on_back_button_pressed() -> void:
	level.is_quit_pop_up_active = false
	SceneManager.pop()


func _on_quit_button_pressed() -> void:
	SceneManager.pop()
	LifeManager.kill_locked_lives()
	SceneManager.pop()


func _handle_back() -> void:
	level.is_quit_pop_up_active = false
	SceneManager.pop()
