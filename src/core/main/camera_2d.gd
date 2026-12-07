extends Camera2D

@export var player: RigidBody2D

func _process(delta: float) -> void:
	global_position.x = player.global_position.x
