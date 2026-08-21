extends CanvasLayer

@onready var CONTINUE: Button = $MarginContainer/VBoxContainer/CONTINUE
var startScreen: PackedScene = preload("res://scenes/start_screen.tscn")
var intro_SFX: AudioStream = preload("res://Assets/intro_SFX.mp3")
var burning_amenBreaks: AudioStream = preload("res://Assets/burning-eyes-with-amen-breaks.mp3")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await SceneManager.transition_finished
	get_tree().paused = true
	CONTINUE.grab_focus()

func _on_continue() -> void:
	visible = false
	await GlobalMusicPlayer._play_FX(intro_SFX)
	
	get_tree().paused = false
	GlobalMusicPlayer._play_music(burning_amenBreaks)
	queue_free()
