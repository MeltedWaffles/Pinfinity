extends RigidBody2D

var mousePos: Vector2 
@export var FORCE = 1500

func _ready() -> void:
	add_to_group("Player")

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	mousePos = get_viewport().get_mouse_position()
	
	if Input.is_action_just_pressed("Boost"):
		linear_velocity = Vector2.ZERO
		apply_central_impulse((mousePos - global_position).normalized() * FORCE)
