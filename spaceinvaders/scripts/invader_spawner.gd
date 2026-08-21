extends Node2D
class_name InvaderSpawner

const ROWS: int = 5; #5
const COLUMNS: int = 8; #8
const ROW_SPACING: int = 8;
const COLUMN_SPACING: int = 8;
const INVADER_HEIGHT: int = 6;
const START_Y_POSITION: int = -12;

var direction: int = 1

var invaders: Array[Invader_Resource] = [preload("res://resources/invaders/invader3.tres"), preload("res://resources/invaders/invader2.tres"), preload("res://resources/invaders/invader1.tres")]
var invader_scene: PackedScene = preload("res://scenes/invader.tscn")
var invader_laser_scene: PackedScene = preload("res://scenes/invaderlaser.tscn")

var invaders_speed_x: float = 4.0
var invaders_speed_y: float = 1

var living_invaders: int

@onready var movement_timer: Timer = $movement_timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalBus.invader_down.connect(_move_faster)
	SignalBus.touched_left.connect(_move_forward.bind(1))
	SignalBus.touched_right.connect(_move_forward.bind(-1))
	movement_timer.timeout.connect(_move_invaders)
	
	_initialize()
	print(living_invaders)

func _initialize():
	var invader: Invader_Resource
	
	for row in ROWS:
		if row == 0:
			invader = invaders[2]
		elif row <= 2:
			invader = invaders[1]
		elif row <= 5:
			invader = invaders[0]
		
		var row_width: float = (COLUMNS * invader.width * 3) + ((COLUMNS - 1) * ROW_SPACING)
		var start_x: float = (position.x - row_width) / 2
		
		for column in COLUMNS:
			var x = start_x + (column * ((invader.width * 3) / 2)) + (column * ROW_SPACING)
			var y = START_Y_POSITION + (row * INVADER_HEIGHT) + (row * COLUMN_SPACING)
			var spawn_position = Vector2(x, y)
			
			_spawn_invader(invader, spawn_position)

func _spawn_invader(invader: Invader_Resource, spawn_position: Vector2):
	var invader_inst = invader_scene.instantiate() as Invader
	invader_inst.config = invader
	invader_inst.global_position  = spawn_position
	add_child(invader_inst)
	living_invaders += 1

func _move_invaders(): 
	global_position.x += invaders_speed_x * direction

func _move_forward(new_direction: int):
	global_position.y += invaders_speed_y
	direction = new_direction

var invader_speed_multiplier: Curve = preload("res://resources/invader_speed_multiplier.tres")

func _move_faster():
	#movement_timer.wait_time -= 0.02
	#invaders_speed_x += 0.05
	#invaders_speed_y += 0.05
	living_invaders -= 1;
	var final_speed_x: float = invaders_speed_x * invader_speed_multiplier.sample_baked(living_invaders)
	var final_speed_y: float = invaders_speed_y * invader_speed_multiplier.sample(living_invaders)
	
	invaders_speed_x = final_speed_x
	invaders_speed_y = final_speed_y


func _on_invader_shooting() -> void:
	if (!living_invaders <= 0):
		var random_child_pos = get_children().filter(func (child): return child is Invader).map(func (invader): return invader.global_position).pick_random() #selects and invader and gets the invader's location
		var invader_laser_inst := invader_laser_scene.instantiate() as Invader_Laser
		
		invader_laser_inst.global_position = random_child_pos
		get_tree().root.add_child(invader_laser_inst)
