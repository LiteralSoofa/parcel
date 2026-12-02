extends Control
class_name LevelPack


static var _scene := "uid://ca6iyeekxjxdb"

@onready var pack_name_lbl := %PackName
@onready var pack_desc_lbl := %PackDescription
@onready var play_image: TextureRect = %PlayImage
@onready var lock_image: TextureRect = %LockImage
@onready var background: TextureRect = %Background
@onready var anim := %SlideAnimator

var pack_data: PackData


static func create(pack_id: int) -> LevelPack:
	var node: LevelPack = SceneManager.factory_scenes[_scene].instantiate()
	var data = LevelManager.get_pack_data(pack_id)
	
	if not data:
		return null
	
	node.pack_data = data
	return node


func _ready() -> void:
	update_locked_state()
	Events.level_ended.connect(on_level_ended)


func _on_pressed() -> void:
	if LevelManager.is_pack_locked(pack_data):
		return
	
	await anim.play_animation()
	offset_transform_position = Vector2.ZERO
	var levels_menu: LevelsMenu = LevelsMenu.create(pack_data)
	SceneManager.push_node(levels_menu)


func on_level_ended(level: PLevel):
	update_locked_state()


func update_locked_state():
	if LevelManager.is_pack_locked(pack_data):
		play_image.hide()
		lock_image.show()
		pack_name_lbl.text = "LOCKED"
		pack_desc_lbl.hide()
		background.hide()
	else:
		play_image.show()
		lock_image.hide()
		pack_name_lbl.text = pack_data.name
		pack_desc_lbl.text = pack_data.description
		pack_desc_lbl.show()
		background.show()
		background.texture = load("res://assets/pack-backgrounds/" + str(pack_data.background_id) + ".png")
		
