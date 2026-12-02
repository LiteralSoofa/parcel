extends Control

@onready var pack_list: VBoxContainer = %Packs
@onready var anim_left := %SlideLeftAnimator
@onready var anim_right := %SlideRightAnimator
@onready var anim_mod := %ModulateAnimator


func _ready() -> void:
	for pack in LevelManager.get_all_packs():
		var pack_widget: LevelPack = LevelPack.create(pack.pack_id)
		pack_list.add_child(pack_widget)
	
	anim_mod.play_animation()
	anim_right.play_animation(true)
	offset_transform_position = Vector2.ZERO


func load_level(pack_id: int, lvl_id: int) -> void:
	var play_popup := PlayLevelPopup.create(pack_id, lvl_id)
	SceneManager.push_node(play_popup, false)


func _handle_back() -> void:
	anim_mod.play_animation(true)
	await anim_left.play_animation()
	offset_transform_position = Vector2.ZERO
	modulate = Color.WHITE
	SceneManager.pop()
