extends Node

func _on_leftwall_hit(area: Area2D) -> void:
	SignalBus.touched_left.emit()

func _on_rightwall_hit(area: Area2D) -> void:
	SignalBus.touched_right.emit()
