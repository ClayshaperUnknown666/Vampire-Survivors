extends Node #Autoload: haanaas ch Sfx.play("ner") gej duudna

const SOUNDS = {
	"player_attack": preload("res://Sounds/player_attack.wav"),
	"enemy_hit": preload("res://Sounds/enemy_hit.ogg"),
	"punch_hit": preload("res://Sounds/punch_hit.ogg"),
	"game_over": preload("res://Sounds/game_over.ogg"),
	"menu_select": preload("res://Sounds/menu_select.ogg"),
}

const VOLUMES = { #dB, 0 = ug hemjee, baga baih tusam namuuhan
	"player_attack": -12.0,
	"enemy_hit": -8.0,
}

func play(sound: String) -> void:
	var p := AudioStreamPlayer.new()
	p.stream = SOUNDS[sound]
	p.volume_db = VOLUMES.get(sound, 0.0)
	p.finished.connect(p.queue_free)
	add_child(p)
	p.play()
