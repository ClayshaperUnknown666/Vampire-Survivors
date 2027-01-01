extends Node2D

@export var damage: int = 25
@export var attack_interval: float = 0.7
@export var projectile_speed: float = 320.0

const PROJECTILE := preload("res://Main-Character/projectile.tscn")

var _timer: float = 0.0
	
func _physics_process(delta: float) -> void:
	_timer -= delta
	var target := _nearest_enemy()
	if target == null:
		return
	look_at(target.global_position) #Zevseg hamgiin oir enemy ruu bainga harna
	if _timer <= 0.0:
		_timer = attack_interval
		_shoot(target)
		
func _shoot(target: Node2D) -> void:
	var shot := PROJECTILE.instantiate()
	get_tree().current_scene.add_child(shot)
	shot.global_position = global_position
	shot.direction = (target.global_position - global_position).normalized()
	shot.speed = projectile_speed
	shot.damage = damage
	Sfx.play("player_attack")
		
func _nearest_enemy() -> Node2D:
	var best: Node2D = null
	var best_dist := INF
	for e in get_tree().get_nodes_in_group("enemy"):
		var d := global_position.distance_squared_to(e.global_position)
		if d < best_dist:
			best_dist = d
			best = e
	return best
