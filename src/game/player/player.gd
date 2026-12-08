extends RigidBody2D

var mousePos: Vector2 
var to_mouse: Vector2
@export var FORCE = 1500

func _ready() -> void:
	add_to_group("Player")

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	mousePos = get_global_mouse_position()
	
	if Input.is_action_just_pressed("Boost"):
		linear_velocity = Vector2.ZERO
		apply_central_impulse((mousePos - global_position).normalized() * FORCE)
		
	to_mouse = mousePos - state.transform.origin
	state.apply_central_force(to_mouse.normalized() * clamp(linear_velocity.length() * 2, 1000, 2000))
