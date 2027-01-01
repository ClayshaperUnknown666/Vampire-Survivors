extends CharacterBody2D

var damage = 10
var health: float = 100.0
var speed
var playerpos

func _ready() -> void:
	add_to_group("enemy")
	$ProgressBar.max_value = health
	$ProgressBar.value = health

func _physics_process(_delta: float) -> void:
	
	var direction = global_position.direction_to(playerpos.global_position)
	velocity = direction * speed
	var distance = global_position.distance_to(playerpos.global_position)
	if distance > 8.0: # Stop within 16 pixels of the player
		velocity = direction * speed
	else:
		velocity = Vector2.ZERO
	move_and_slide()
	$Sprite2D.flip_h = direction.x < 0
	


func take_damage(amount: int) -> void:
	health -= amount
	$ProgressBar.value = max(health, 0)
	if health <= 0:
		die()

func die():
	queue_free()


func _on_hurtbox_body_entered(body: Node2D) -> void:
	body.take_damage(damage)
