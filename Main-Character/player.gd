extends CharacterBody2D #CharacterBody2D turliin node iig udirdana

@export var hit_distance: float = 14.0
@export var speed: float = 100 #Hurd, @export Inspector deerees uurchluh bolomj ugnu
@export var max_health: int = 100 #Niit tsus

var health: int #Odoogiin ami
var safe_time: float = 0.0 #Tsohiulaagui uyd uldsen hugatsaa

@onready var health_bar: ColorRect = $HealthBar #Ulaan zurwas
@onready var footsteps: AudioStreamPlayer = $Footsteps #Alhaanii duu
@onready var sprite: Sprite2D = $Sprite2D #Sprite2D node iig olj, sprite nereer hadgalna

func _ready() -> void: #Togloom ehelhd neg udaa ajillana
	health = max_health
	add_to_group("player")
	
	var bar_bg := ColorRect.new()
	bar_bg.color = Color(0.1, 0.1, 0.1)
	bar_bg.position = health_bar.position - Vector2(1, 1)
	bar_bg.size = Vector2(18, 4)
	add_child(bar_bg)
	move_child(bar_bg, health_bar.get_index())

func _physics_process(delta: float) -> void: #Secondud 60 udaa automataar ajillana
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down") #WASD eer chigluuleh
	velocity = direction * speed #chiglel * hurd = hudulguunii hurd
	move_and_slide() #Duriig hudulgunu, hanand tulwul gulgana
	
	if direction.x != 0:
		sprite.flip_h = direction.x < 0 #Zuun tiish bol zurgiig erguulne
		
	var walking := direction != Vector2.ZERO and health > 0 and Engine.time_scale == 1 #Menu neelttei, uhsen uyd duugui
	if walking != footsteps.playing:
		footsteps.playing = walking
		
	safe_time = max(safe_time - delta, 0.0)
	check_enemy_hit()
	health_bar.size.x = 16.0 * max(health, 0) / max_health
	if health <= 0:
		die()
	
func check_enemy_hit() -> void:
	for enemy in get_tree().get_nodes_in_group("enemy"):
		if global_position.distance_to(enemy.global_position) <= hit_distance:
			take_damage(enemy.damage)
			return

func take_damage(amount: int) -> void:
		if safe_time > 0 or health <= 0:
				return
		health -= amount
		safe_time = 0.5
		Sfx.play("game_over" if health <= 0 else "punch_hit")
		
func die() -> void:
	self.visible = false
	MENU.paused = true
	Engine.time_scale = .05
	$"../CanvasLayer/deathScreen".visible = true
