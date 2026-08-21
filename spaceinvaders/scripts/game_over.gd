extends CanvasLayer

@onready var restart: Button = $MarginContainer/VBoxContainer/RESTART
var startScreen: PackedScene = preload("res://scenes/start_screen.tscn")
var failed: AudioStream = preload("res://Assets/failed.wav")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	restart.grab_focus()
	GlobalMusicPlayer._play_music(failed)

func _on_restart() -> void:
	SceneManager.change_scene(startScreen, {
		"pattern": "squares",
		"color": Color("0000")
	})
	
	get_tree().paused = false
	queue_free()
