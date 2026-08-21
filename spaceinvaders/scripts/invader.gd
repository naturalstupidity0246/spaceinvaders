extends CharacterBody2D
class_name Invader

var config: Invader_Resource = preload("res://resources/invaders/invader3.tres")
@onready var sprites: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	sprites.sprite_frames = config.sprites
	sprites.play()

func _when_shot(body: Node2D) -> void:
	SignalBus.invader_down.emit()
	#print("egads! im dead")
	if get_parent().living_invaders <= 0:
		SignalBus.victory.emit()
	queue_free()
