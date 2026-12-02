extends PanelContainer
class_name ToastMessage

static var _scene := "uid://fxlq8evnowpf"
static var _cur_toast: ToastMessage


@export var time := 2.0
@export var text := "This is a toast message"


func _ready() -> void:
	%Label.text = text

func _process(delta: float) -> void:
	time -= delta
	
	modulate.a -= delta / time
	
	if time <= 0:
		queue_free()


static func create(parent: Node, txt: String) -> void:
	if _cur_toast:
		_cur_toast.queue_free()
	var toast_message: ToastMessage = SceneManager.factory_scenes[_scene].instantiate()
	toast_message.text = txt
	parent.add_child(toast_message)
	_cur_toast = toast_message
