extends Node2D

@onready var Mplayer: CharacterBody2D = $Player
var enemytypeindex = 0
@export var est = 3.0
const ENEMY_1 = preload("uid://by7y0shmypwxl")
const ARCHER_ENEMY = preload("uid://cik2r22ontgll")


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
	


func addEnemy(fspeed, fplayer, enemytype):
	var enemy = enemytype.instantiate()
	enemy.global_position.x = fplayer.global_position.x - randi_range(-300, 400)
	enemy.global_position.y = fplayer.global_position.y - randi_range(-300, 400)
	
	enemy.speed = fspeed
	enemy.playerpos = fplayer
	add_child(enemy, true)
