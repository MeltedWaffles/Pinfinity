extends Node2D

const COL_WIDTH := 300.0
const ROWS: = 7
var ROW_HEIGHT = 0
const SAFE_AREA := 500.0
const ACTIVE_RADIUS := 2000.0
const OFFSET_RANGE := 100.0

@onready var player: RigidBody2D = $"../../Entities/Player"

var world_seed = 123425
var rng = RandomNumberGenerator.new()
var last_center = INF
var lane := FastNoiseLite.new()

var active: Dictionary = {}
var removed: Dictionary = {}

@export var obstacles: Array[PackedScene]

func reset() -> void:
	rng.randomize()
	world_seed = rng.seed
	
	for col in active.keys():
		free_column(col)

	active.clear()
	removed.clear()

func _ready() -> void:
	Main.level_gen = self
	
	ROW_HEIGHT = get_viewport_rect().size.y/ROWS
	lane.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	lane.seed = world_seed
	lane.frequency = 0.15
	
	var drums: AudioStreamPlayer = MusicPlayer.get_node("Drums")
	drums.volume_db = 0
	
func _physics_process(_delta: float) -> void:
	var center := floori(player.global_position.x / COL_WIDTH)
	if center == last_center:
		return
	last_center = center
	var first := center - ceili(ACTIVE_RADIUS / COL_WIDTH)
	var last := center + ceili(ACTIVE_RADIUS / COL_WIDTH)
	for c in range(first, last + 1):
		if not active.has(c):
			active[c] = generate_column(c)
	for c in active.keys():
		if c < first - 2 or c > last + 2:
			free_column(c) 
			
func safe(col: int) -> int:
	var n := lane.get_noise_1d(col) * 0.5 + 0.5
	return clampi(roundi(n * (ROWS - 1)), 0, ROWS - 1)
			
func generate_column(col: int) -> Array:
	var output: Array
	
	if col * COL_WIDTH < SAFE_AREA:
		return output
		
	var density := 0.2
	var safe := safe(col)
	var prev = false
	
	for row in ROWS:
		rng.seed = hash([world_seed, col, row])
		
		var rand := rng.randf()
		var ox := rng.randf_range(-OFFSET_RANGE, OFFSET_RANGE)
		var oy := rng.randf_range(-OFFSET_RANGE, OFFSET_RANGE)
		
		var bx = col * COL_WIDTH 
		var by = row * ROW_HEIGHT + ROW_HEIGHT/2
		
		if row == safe or rand > density or removed.has(Vector2i(col, row)) or prev:
			if row == safe:
				if randi_range(1,22) == 1:
					var booster: Area2D = obstacles[3].instantiate()
					booster.global_position = Vector2(bx, by)
					add_child(booster)
					output.append(booster)	
				else:
					var coin: Area2D = obstacles[1].instantiate()
					coin.global_position = Vector2(bx, by)
					add_child(coin)
					output.append(coin)	
			prev = false

			continue
		var obstacle: StaticBody2D
		
		if randi_range(1,5) == 1:
			obstacle = obstacles[2].instantiate()
		else:
			obstacle = obstacles[0].instantiate()
		
		obstacle.global_position = Vector2(ox + bx, oy + by)
		obstacle.collision_layer = 2
		obstacle.collision_mask = 2
		add_child(obstacle)
		output.append(obstacle)
		prev = true
		
	return output
	
func free_column(col: int) -> void:
	for obstacle in active[col]:
		if obstacle:
			obstacle.queue_free()
		else:
			active.erase(obstacle)
	active.erase(col)
