extends Timer
class_name Spawn_Timer

@export var min_time: float = 5.0;
@export var max_time: float = 10.0;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_setup_timer()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _setup_timer():
	var random_time: float = randf_range(min_time, max_time)
	wait_time = random_time;
	stop();
	start();
