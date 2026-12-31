extends CharacterBody2D

var damage = 10
var health = 100
var speed
var playerpos

func _physics_process(_delta: float) -> void:

	var direction = global_position.direction_to(playerpos.global_position)
	velocity = direction * speed
	move_and_slide()

	$Sprite2D.flip_h = direction.x < 0
