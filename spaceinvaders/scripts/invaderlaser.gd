extends Area2D
class_name Invader_Laser

var laser_sounds: Array[AudioStream] = [preload("res://Assets/LASER/Laser1.wav"), preload("res://Assets/LASER/Laser3.wav"), preload("res://Assets/LASER/Laser3.wav"), preload("res://Assets/LASER/Laser4.wav"), preload("res://Assets/LASER/Laser5.wav"), preload("res://Assets/LASER/Laser6.wav"), preload("res://Assets/LASER/Laser7.wav"), preload("res://Assets/LASER/Laser8.wav"),preload("res://Assets/LASER/Laser9.wav"),preload("res://Assets/LASER/Laser10.wav")]

@export var speed: int = 200
@onready var death_timer: Timer = $death_timer
# Called every frame. 'delta' is the elapsed time since the previous frame.

func _ready() -> void:
	var new_SFX: AudioStream = _random_laser_SFX()
	GlobalMusicPlayer._play_FX(new_SFX, -5.0)

func _process(delta: float) -> void:
	position.y += (delta * speed)

func _on_body_entered(body: Node2D) -> void:
	#print("i am gone now! please forget about me!")
	if body is Player:
		SignalBus.player_shot.emit()
	
	death_timer.start()
	await death_timer.timeout
	queue_free()

func _random_laser_SFX() -> AudioStream:
	var random_ind: int = randi_range(0, (laser_sounds.size() -1 ))
	var new_SFX: AudioStream = laser_sounds[random_ind]
	
	return new_SFX
