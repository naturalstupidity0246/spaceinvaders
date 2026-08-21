extends Marker2D

var laser_scn: PackedScene = preload("res://scenes/invaderlaser.tscn")
@onready var spawn_timer: Spawn_Timer = $Spawn_Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	(spawn_timer as Spawn_Timer)._setup_timer()



func _on_spawn_timer_timeout() -> void:
	var laser_inst := laser_scn.instantiate()
	var sprite: Sprite2D = laser_inst.get_node("Sprite2D")
	sprite.modulate = Color(0.67, 0.2, 0.2, 1)
	laser_inst.global_position = global_position;
	get_tree().root.add_child(laser_inst)
	spawn_timer._setup_timer()
	#print("FAGGOT INCOMING")
