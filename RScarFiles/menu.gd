extends Control

func _on_restart_pressed() -> void:
	Engine.time_scale = 1
	get_tree().reload_current_scene()


func _on_exit_pressed() -> void:
	get_tree().quit()


func _on_h_slider_value_changed(value: float) -> void:
	var bus = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_volume_db(bus, linear_to_db(value))
	


func _on_button_pressed() -> void:
	Engine.time_scale = .05
	$Panel.visible = true
	$Button.visible = false


func _on_resume_pressed() -> void:
	Engine.time_scale = 1
	$Panel.visible = false
	$Button.visible = true
