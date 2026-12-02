extends Control
class_name LevelsMenu

static var _scene := "uid://b5m5kx6pphblo"

@onready var levels: GridContainer = %Levels

var pack: PackData


static func create(pack_data: PackData) -> LevelsMenu:
	var node: LevelsMenu = SceneManager.factory_scenes[_scene].instantiate()
	node.pack = pack_data
	return node


func _ready() -> void:
	for lvl in LevelManager.get_all_levels_for_pack(pack.pack_id):
		var lvl_btn := LevelButton.create(lvl)
		levels.add_child(lvl_btn)


func _handle_back() -> void:
	SceneManager.pop()
