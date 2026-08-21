extends CanvasLayer

@onready var lives: Label = $MarginContainer/VBoxContainer/LIVES
var current_life: int = 1;
const MAX_lives: int = 4

@onready var points: Label = $MarginContainer/VBoxContainer/POINTS
var player_points: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalBus.player_shot.connect(_player_took_damage)
	SignalBus.invader_down.connect(_add_points)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	lives.text = ("LIVES: " + str(current_life) + "/" + str(MAX_lives))
	points.text = ("POINTS: " + str(player_points))

func _player_took_damage():
	current_life += 1
	if (current_life >= MAX_lives):
		current_life = MAX_lives

func _add_points():
	player_points += 1
