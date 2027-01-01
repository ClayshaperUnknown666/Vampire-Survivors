extends CharacterBody2D
const ARROW = preload("uid://bofxaf4wapukp")

var damage = 10
var health = 100
var speed
var playerpos
var cornerpickerx = 100
var cornerpickery = 100
var switch : bool

func _ready() -> void:
	change_pos()
	add_to_group("enemy")
	$ProgressBar.max_value = health
	$ProgressBar.value = health

func _physics_process(delta: float) -> void:
		
#	health = health - 20 * delta

	var target_pos = Vector2(playerpos.global_position.x - cornerpickerx,
		playerpos.global_position.y - cornerpickery)
	var direction = global_position.direction_to(target_pos) if global_position.distance_to(target_pos) > 8.0 else Vector2.ZERO
	velocity = direction * (speed + 20)
	move_and_slide()
	$Sprite2D.flip_h = direction.x < 0
	

func die():
	queue_free()

func take_damage(amount: int) -> void:
	health -= amount
	$ProgressBar.value = max(health, 0)
	if health <= 0:
		die()

func change_pos():
	cornerpickerx = (cornerpickerx - randi_range(0, 30))* [-1, 1].pick_random()
	cornerpickery = (cornerpickery - randi_range(0, 30))* [-1, 1].pick_random()
	await get_tree().create_timer(3).timeout
	change_pos()

func _on_shootzone_body_entered(body: Node2D) -> void:
	switch = 1
	shoot_arrow(body)

func _on_shootzone_body_exited(body: Node2D) -> void:
	switch = 0

func shoot_arrow(pos):
	while switch:
		var arrow = ARROW.instantiate()
		arrow.global_position = $".".global_position
		arrow.p_pos = pos.global_position
		get_tree().current_scene.add_child.call_deferred(arrow)
		await get_tree().create_timer(2.5).timeout
