extends Marker2D

@export var laser: PackedScene = preload("res://scenes/invaderlaser.tscn")
@onready var laser_cooldown: Timer = $laser_cooldown

#func _input(event: InputEvent) -> void:
	#if event.is_action_pressed('ui_accept') and (laser_cooldown.is_stopped()):
		#var laser_inst := laser.instantiate();
		#laser_inst.global_position = self.global_position - Vector2(0, 5)
		#get_tree().get_current_scene().add_child(laser_inst)
		#laser_cooldown.start()
