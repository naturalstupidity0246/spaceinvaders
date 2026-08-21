extends CanvasLayer

@onready var goback: Button = $MarginContainer/VBoxContainer/GOBACK
var startScreen: PackedScene = preload("res://scenes/start_screen.tscn")
var completed: AudioStream = preload("res://Assets/completed.wav")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalMusicPlayer._play_music(completed)
	goback.grab_focus()

func _on_going_back() -> void:
	SceneManager.change_scene(startScreen, {
		"pattern": "squares",
		"color": Color("0000")
	})
	
	get_tree().paused = false
	queue_free()
