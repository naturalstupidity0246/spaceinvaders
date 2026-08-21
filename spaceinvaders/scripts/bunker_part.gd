extends Area2D

@onready var sprite: AnimatedSprite2D = $sprite

var damage: int = 0
const MAXdmg: int = 3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area_entered.connect(_on_hit)

func _on_hit(area):
	sprite.play(str(1 + damage))
	damage += 1
	
	if (damage >= MAXdmg) or (area is Invader):
		queue_free()
