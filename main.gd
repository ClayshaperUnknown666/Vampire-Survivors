extends Node2D

@onready var Mplayer: CharacterBody2D = $Player
const ENEMY_1 = preload("uid://by7y0shmypwxl")


func _ready():
	addEnemy(randi_range(45, 60), Mplayer)
	addEnemy(randi_range(45, 60), Mplayer)
	addEnemy(randi_range(45, 60), Mplayer)
	addEnemy(randi_range(45, 60), Mplayer)
	addEnemy(randi_range(45, 60), Mplayer)
	
	




func addEnemy(fspeed, fplayer):
	var enemy = ENEMY_1.instantiate()
	enemy.global_position.x = randi_range(40, 300)
	enemy.global_position.y = randi_range(40, 300)
	
	enemy.speed = fspeed
	enemy.playerpos = fplayer
	add_child(enemy)
