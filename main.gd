extends Node2D

@onready var Mplayer: CharacterBody2D = $Player
var enemytypeindex = 0
@export var est = 3.0
const ENEMY_1 = preload("uid://by7y0shmypwxl")
const ARCHER_ENEMY = preload("uid://cik2r22ontgll")
const MAP_RECT = Rect2(-790, -790, 1580, 1580) #Enemy garch boloh talbai


func _ready():
	enemyspawntimer()
	addEnemy(randi_range(45, 60), Mplayer, enemy_type_selecter(enemytypeindex))


func enemyspawntimer():
	await get_tree().create_timer(est).timeout
	addEnemy(randi_range(45, 90), Mplayer, enemy_type_selecter(enemytypeindex))
	enemyspawntimer()
	
func enemy_type_selecter(en):
	en = [0, 1, 2, 3].pick_random()
	match en:
		0:
			return ENEMY_1
		1:
			return ARCHER_ENEMY
		_:
			return ENEMY_1
	


func random_spawn_pos(center: Vector2) -> Vector2: #Player-ees 250-400 pixel zaid, map dotor
	for i in 30:
		var pos = center + Vector2.from_angle(randf() * TAU) * randf_range(250, 400)
		if MAP_RECT.has_point(pos):
			return pos
	return center + center.direction_to(Vector2.ZERO) * 250


func addEnemy(fspeed, fplayer, enemytype):
	var enemy = enemytype.instantiate()
	enemy.global_position = random_spawn_pos(fplayer.global_position)
	
	enemy.speed = fspeed
	enemy.playerpos = fplayer
	add_child(enemy, true)
