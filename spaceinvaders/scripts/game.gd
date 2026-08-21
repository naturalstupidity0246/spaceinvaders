extends Node
var game_over_scn: PackedScene = preload("res://scenes/game_over.tscn")
var victory_scn: PackedScene = preload("res://scenes/victory.tscn")

func _ready() -> void:
	SignalBus.victory.connect(_victory)

func _on_leftwall_hit(area: Area2D) -> void:
	SignalBus.touched_left.emit()

func _on_rightwall_hit(area: Area2D) -> void:
	SignalBus.touched_right.emit()

func _on_base_breached(area: Area2D) -> void:
	_game_over()

func _game_over():
	var game_over_inst := game_over_scn.instantiate()
	
	get_tree().root.add_child(game_over_inst)
	get_tree().paused = true

func _victory():
	var victory_inst := victory_scn.instantiate()
	
	get_tree().root.add_child(victory_inst)
	print("gay")
	get_tree().paused = true
