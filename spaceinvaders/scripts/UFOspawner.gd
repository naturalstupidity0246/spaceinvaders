extends Node2D

@onready var spawn_timer: Timer = $spawnTimer

var ufo_scene: PackedScene = preload("res://scenes/UFO.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	(spawn_timer as Spawn_Timer)._setup_timer()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_spawn_timer_timeout() -> void:
	var ufo_inst := ufo_scene.instantiate()
	ufo_inst.global_position = global_position;
	get_tree().root.add_child(ufo_inst)
