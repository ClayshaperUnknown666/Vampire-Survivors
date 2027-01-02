extends Control
class_name MENU

static var paused: bool = false

func _input(event: InputEvent) -> void:
	
	if event.is_action_pressed("pause") && paused == false:
		_on_button_pressed()
	elif event.is_action_pressed("pause") && paused:
		_on_resume_pressed()
	elif event.is_action_pressed("r") && paused:
		_on_restart_pressed()

func _ready() -> void:
	var bus = AudioServer.get_bus_index("Master")
	$Panel/HSlider.value = db_to_linear(AudioServer.get_bus_volume_db(bus)) #Restart hiisnii daraa ch zuv utga haruulna

func _on_restart_pressed() -> void:
	Sfx.play("menu_select")
	Engine.time_scale = 1
	get_tree().reload_current_scene()


func _on_exit_pressed() -> void:
	get_tree().quit()


func _on_h_slider_value_changed(value: float) -> void:
	var bus = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_volume_db(bus, linear_to_db(value))
	

func _on_button_pressed() -> void:
	paused = true
	Sfx.play("menu_select")
	Engine.time_scale = .05
	$Panel.visible = true
	$Button.visible = false


func _on_resume_pressed() -> void:
	Sfx.play("menu_select")
	Engine.time_scale = 1
	$Panel.visible = false
	$Button.visible = true
	paused = false
