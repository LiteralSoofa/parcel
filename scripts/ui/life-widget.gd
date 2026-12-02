extends Control
class_name LifeWidget



@onready var life_container := %LifeContainer
@onready var time_label := %Label

func _ready() -> void:
	LifeManager.life_changed.connect(on_life_changed)
	fill_container()
	on_life_changed()
	update_time_label()


func _process(delta: float) -> void:
	update_time_label()

func on_life_changed() -> void:
	for child: HeartWidget in life_container.get_children():
		child.modulate.a = 1

	for i in LifeManager.MAX_LIVES - LifeManager.cur_lives:
		life_container.get_child(i).modulate.a = 0


func fill_container() -> void:
	for life in LifeManager.MAX_LIVES:
		life_container.add_child(HeartWidget.create())


func on_renew_started():
	time_label.modulate.a = 1


func on_renew_ended():
	time_label.modulate.a = 0


func update_time_label():
	if not LifeManager.is_renewing:
		time_label.modulate.a = 0
		return
		
	time_label.modulate.a = 1
	@warning_ignore("integer_division")
	var minutes: int = int(LifeManager.cur_renew_time) / 60
	var seconds: int = int(LifeManager.cur_renew_time) % 60
	time_label.text = "Renewing in\n%02d:%02d" % [minutes, seconds]
