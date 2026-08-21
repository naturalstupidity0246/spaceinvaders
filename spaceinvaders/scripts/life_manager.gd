extends Node2D
class_name Life_Manager

@export var MAX_lives: int = 4
var current_life: int = 1

func _ready() -> void:
	SignalBus.player_shot.connect(_player_took_damage)

func _player_took_damage():
	current_life += 1;
	#print("ouch! im on my" + str(current_life) + "st life right now.")
	if current_life >= MAX_lives:
		
		_player_dead()

func _player_dead():
	SignalBus.player_dead.emit()
	
	get_parent()._game_over()
