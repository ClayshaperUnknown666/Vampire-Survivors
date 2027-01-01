extends Control


func _on_button_pressed() -> void:
	Sfx.play("menu_select")
	Engine.time_scale = 1
	get_tree().reload_current_scene()


func _on_button_2_pressed() -> void:
	get_tree().quit()
