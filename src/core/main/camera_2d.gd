extends Camera2D

@onready var player: RigidBody2D = $"../../Entities/Player"

var CLAMP_X = 200
var RESPONSIVENESS = 0.1
var ZOOM_RESPONSIVENESS = 10

func _ready() -> void:
	Main.camera = self

func init() -> void:
	position = Vector2(200, 540)
	reset_smoothing()
	offset = Vector2.ZERO

func _physics_process(delta: float) -> void:
	global_position.x = player.global_position.x
	var target: Vector2 = Vector2(max(0, player.linear_velocity.x) ** 0.6,0) * 5
	offset = lerp(offset, target, delta * RESPONSIVENESS)
	
	var zoom_target = Vector2.ONE / clamp((((player.linear_velocity.length() / 12000) + 1) ** 2 - 0.5), 1, 2)
	zoom = lerp(zoom, zoom_target, delta * ZOOM_RESPONSIVENESS)
