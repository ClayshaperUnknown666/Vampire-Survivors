extends CharacterBody2D
var speed = 120;
var damage = 5
var p_pos
var direction : Vector2
func _ready() -> void:
	direction = global_position.direction_to(p_pos)
	rotation = direction.angle() + PI / 2

	
func _physics_process(delta: float) -> void:
	velocity = direction * speed
	move_and_slide()

func _on_area_2d_body_entered(body: Node2D) -> void:
	body.health = body.health - damage
	self.queue_free()


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	self.queue_free()
