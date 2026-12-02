extends AspectRatioContainer
class_name HeartWidget

static var _scene := "uid://b2b2igffuet8c"



static func create() -> HeartWidget:
	var scene: HeartWidget = SceneManager.factory_scenes[_scene].instantiate()
	return scene
