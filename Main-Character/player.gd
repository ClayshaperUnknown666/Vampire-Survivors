extends CharacterBody2D #CharacterBody2D turliin node iig udirdana

@export var speed: float = 100 #Hurd, @export Inspector deerees uurchluh bolomj ugnu
@export var max_health: int = 100 #Niit tsus

var health: int #Odoogiin ami
var safe_time: float = 0.0 #Tsohiulaagui uyd uldsen hugatsaa

@onready var health_bar: ColorRect = $HealthBar #Ulaan zurwas
@onready var sprite: Sprite2D = $Sprite2D #Sprite2D node iig olj, sprite nereer hadgalna

func _ready() -> void: #Togloom ehelhd neg udaa ajillana
	health = max_health
	add_to_group("player")

func _physics_process(delta: float) -> void: #Secondud 60 udaa automataar ajillana
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down") #WASD eer chigluuleh
	velocity = direction * speed #chiglel * hurd = hudulguunii hurd
	move_and_slide() #Duriig hudulgunu, hanand tulwul gulgana
	
	if direction.x != 0:
		sprite.flip_h = direction.x < 0 #Zuun tiish bol zurgiig erguulne
		
	if direction.y != 0:
		sprite.flip_h = direction.y < 0 #Baruun tiish bol zurgiig erguulne
		
	safe_time = max(safe_time - delta, 0.0)
	
	if Input.is_action_just_pressed("ui_accept"):
		take_damage(10)

	
func take_damage(amount: int) -> void: #Daisan uuniig duudna
	if safe_time > 0 or health <= 0:
		return

	health = max(health - amount, 0)
	safe_time = 0.5
	health_bar.size.x = 16.0 * health / max_health
	
	if health == 0:
		die()
		
func die() -> void:
	self.visible = false
	Engine.time_scale = .05
	$"../CanvasLayer/deathScreen".visible = true
