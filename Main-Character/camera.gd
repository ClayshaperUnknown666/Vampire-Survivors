extends Camera2D

@export var look_distance: float = 60.0 #Cursor delgetsnii irmegt baihad camera heden pixel shiljih
@export var look_speed: float = 5.0 #Shiljih hurd, ih baih tusam hurdan

func _process(delta: float) -> void:
	var screen := get_viewport_rect().size
	var mouse := (get_viewport().get_mouse_position() / screen - Vector2(0.5, 0.5)) * 2.0 #Tuv = 0, irmeg = 1
	var goal := mouse.limit_length(1.0) * look_distance
	#offset bish position: offset ni camera limit-iig toodoggui, map-iin gadna haragdana
	position = position.lerp(goal, 1.0 - exp(-look_speed * delta))
