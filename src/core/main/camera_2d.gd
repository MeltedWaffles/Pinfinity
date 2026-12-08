extends Camera2D

@onready var player: RigidBody2D = $"../../Entities/Player"

var CLAMP_X = 200
var RESPONSIVENESS = 0.1

func _physics_process(delta: float) -> void:
	global_position.x = player.global_position.x
	var target: Vector2 = Vector2(max(0, player.linear_velocity.x) ** 0.6,0) * 5
	offset = lerp(offset, target, delta * RESPONSIVENESS)
