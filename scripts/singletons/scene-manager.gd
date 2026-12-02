extends Node
class_name SceneManager

static var SCENE_MAIN_MENU: PackedScene
static var SCENE_PLAY_MENU: PackedScene
static var SCENE_ABOUT_MENU: PackedScene
static var SCENE_TUTORIAL_MENU: PackedScene
static var SCENE_SETTINGS_MENU: PackedScene
static var SCENE_LEVEL: PackedScene
static var SCENE_OUT_OF_LIVES_POPUP: PackedScene
static var SCENE_END_GAME_QUESTION_POPUP: PackedScene

static var factory_scenes: Dictionary[String, PackedScene] = {
	"uid://b5m5kx6pphblo": load("uid://b5m5kx6pphblo"),
	"uid://cl5j7prulihly": load("uid://cl5j7prulihly"),
	"uid://b2b2igffuet8c": load("uid://b2b2igffuet8c"),
	"uid://o72krg7fgh5b": load("uid://o72krg7fgh5b"),
	"uid://ca6iyeekxjxdb": load("uid://ca6iyeekxjxdb"),
	"uid://fxlq8evnowpf": load("uid://fxlq8evnowpf"),
	"uid://cxpekxoh42722": load("uid://cxpekxoh42722"),
	"uid://djhtpd7pdjmv5": load("uid://djhtpd7pdjmv5"),
	"uid://c4y8ebvey2hpf": load("uid://c4y8ebvey2hpf"),
	"uid://dm8gwqww16h3c": load("uid://dm8gwqww16h3c"),
	"uid://du5mtgsrcatc8": load("uid://du5mtgsrcatc8"),
	"uid://dyjfnhrl43lbo": load("uid://dyjfnhrl43lbo"),
	"uid://bisdyiqa4hgkm": load("uid://bisdyiqa4hgkm")
}

static var _stack: Array[Node] = []
static var _self: Node



func _ready() -> void:
	if _self:
		return
	
	_self = self
	
	SCENE_MAIN_MENU = load("uid://bk5u2ex2elfcw")
	SCENE_PLAY_MENU = load("uid://d2bt4grgr5p4d")
	SCENE_ABOUT_MENU = load("uid://bw5o24kr5ov8i")
	SCENE_TUTORIAL_MENU = load("uid://bf1gsb0mtb016")
	SCENE_SETTINGS_MENU = load("uid://dousuxbyybq1q")
	SCENE_LEVEL = load("uid://bh1lbk3k5ehg1")
	SCENE_OUT_OF_LIVES_POPUP = load("uid://bh77nf3htensa")
	SCENE_END_GAME_QUESTION_POPUP = load("uid://djhtpd7pdjmv5")
	

static func push(scene: PackedScene, deactivate_stack := true) -> void:
	var scene_node: Node = scene.instantiate()
	push_node(scene_node, deactivate_stack)


static func push_node(scene: Node, deactivate_stack := true) -> void:
	_stack.append(scene)
	
	if deactivate_stack:
		for child in _self.get_children():
			_self.remove_child(child)
	
	_self.add_child(scene)


static func pop() -> void:
	if len(_stack) < 2:
		return
	
	var scene := _stack[-1]
	_stack.remove_at(-1)
	scene.queue_free()
	
	if not _self == _stack[-1].get_parent():
		_self.add_child(_stack[-1])


static func pop_and_push(scene: Resource) -> void:
	pop()
	push(scene)


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		_handle_back()


func get_current_scene() -> Node:
	return _stack[-1]


func _handle_back() -> void:
	var current := get_current_scene()

	if current.has_method("_handle_back"):
		current._handle_back()
		print(_stack)


func _unhandled_input(event: InputEvent) -> void:
	if OS.is_debug_build() and event.is_action_pressed("ui_cancel"):
		notification(NOTIFICATION_WM_GO_BACK_REQUEST)
