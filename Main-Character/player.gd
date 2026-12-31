extends CharacterBody2D #CharacterBody2D turliin node iig udirdana

@export var speed: float = 100 #Hurd, @export Inspector deerees uurchluh bolomj ugnu
@onready var sprite: Sprite2D = $Sprite2D #Sprite2D node iig olj, sprite nereer hadgalna

func _physics_process(delta: float) -> void: #Secondud 60 udaa automataar ajillana
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down") #WASD eer chigluuleh
	velocity = direction * speed #chiglel * hurd = hudulguunii hurd
	move_and_slide() #Duriig hudulgunu, hanand tulwul gulgana
	
	if direction.x != 0:
		sprite.flip_h = direction.x < 0 #Zuun tiish bol zurgiig erguulne
		
	if direction.y != 0:
		sprite.flip_h = direction.y < 0 #Baruun tiish bol zurgiig erguulne
