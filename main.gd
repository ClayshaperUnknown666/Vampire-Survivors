extends Node2D

@onready var Mplayer: CharacterBody2D = $Player
const ENEMY_1 = preload("uid://by7y0shmypwxl")


func _ready():
	enemyspawntimer()
	addEnemy(randi_range(45, 60), Mplayer)


func enemyspawntimer():
	await get_tree().create_timer(2).timeout
	addEnemy(randi_range(45, 60), Mplayer)
	enemyspawntimer()


func addEnemy(fspeed, fplayer):
	var enemy = ENEMY_1.instantiate()
	enemy.global_position.x = fplayer.global_position.x - randi_range(-300, 400)
	enemy.global_position.y = fplayer.global_position.y - randi_range(-300, 400)
	
	enemy.speed = fspeed
	enemy.playerpos = fplayer
	add_child(enemy, true)
