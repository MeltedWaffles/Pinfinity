extends RigidBody2D

var mousePos: Vector2 
var to_mouse: Vector2
@export var FORCE = 1500.0
@export var TURN = 0.03

func _ready() -> void:
	Main.player = self
	add_to_group("Player")

func init() -> void:
	global_position = Vector2(200, 540)
	linear_velocity = Vector2.ZERO

func death() -> void:
	Main.reset_level()

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	mousePos = get_global_mouse_position()
	
	if Input.is_action_just_pressed("Boost"):
		linear_velocity = Vector2.ZERO
		apply_central_impulse((mousePos - global_position).normalized() * FORCE)
	
	if Input.is_action_pressed("Boost"):
		to_mouse = mousePos - state.transform.origin
		state.apply_central_force(to_mouse.normalized() * clamp(linear_velocity.length() * 2, 1000, 2000))
		state.linear_velocity = state.linear_velocity.rotated(clamp(state.linear_velocity.angle_to(to_mouse), -TURN, TURN))
