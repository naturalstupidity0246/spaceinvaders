extends CharacterBody2D
class_name Player

@onready var sprite: AnimatedSprite2D = $sprite

const SPEED = 4000.0

func _ready() -> void:
	SignalBus.player_dead.connect(_death)

func _physics_process(delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = ((direction * SPEED) * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

func _death():
	sprite.play("death")
