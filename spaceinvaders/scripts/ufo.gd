extends Area2D
class_name UFO

@onready var sprite: AnimatedSprite2D = $sprite

@export var SPEED: int = 200

func _process(delta: float) -> void:
	position.x -= (delta * SPEED)

func _on_area_entered(area: Area2D) -> void:
	queue_free()
