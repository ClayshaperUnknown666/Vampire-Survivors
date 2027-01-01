extends CharacterBody2D

var damage = 10
var health = 100
var speed
var playerpos

func _physics_process(_delta: float) -> void:
	$ProgressBar.value = health
	if health < 0:
		die()
		
#placeholder damager====================
#	health = health - 10 * _delta
#====================================
	var distance = global_position.distance_to(playerpos.global_position)
	if distance > 8.0: # Stop within 16 pixels of the player
		var direction = global_position.direction_to(playerpos.global_position)
		velocity = direction * speed
	else:
		velocity = Vector2.ZERO
	move_and_slide()



func die():
	queue_free()
