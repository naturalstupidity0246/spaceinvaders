extends CanvasLayer

@onready var START: Button = $MarginContainer2/VBoxContainer/MarginContainer/Vbox/START
@onready var game: PackedScene = preload("res://scenes/game.tscn")
@onready var invaders_reveal: AnimationPlayer = $invadersReveal

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	START.grab_focus()
	invaders_reveal.play("reveal")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_starting() -> void:
	SceneManager.change_scene(game, {
		"pattern": "squares",
		"color": Color("00ff00")
	})
