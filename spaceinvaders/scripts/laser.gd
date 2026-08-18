extends Area2D

@export var speed: int
@onready var death_timer: Timer = $death_timer

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.y -= (delta * speed)

func _on_body_entered(body: Node2D) -> void:
	#print("i am gone now! please forget about me!")
	
	death_timer.start()
	await death_timer.timeout
	queue_free()
