extends Control
class_name OutOfLivesPopup


func _on_ad_button_pressed() -> void:
	AdManager.show_rewarded()
	SceneManager.pop()


func _on_back_button_pressed() -> void:
	SceneManager.pop()


func _handle_back() -> void:
	SceneManager.pop()
