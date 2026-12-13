extends RigidBody2D

var mousePos: Vector2 
var to_mouse: Vector2
@onready var shape_node = $"CollisionShape2D"
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

@export var FORCE = 1500.0
@export var TURN = 0.03
var lives: int = 2

var ghost_active := false
var iframe_id := 0

func iframes(duration: float) -> void:
	if ghost_active:
		return
	ghost_active = true
	iframe_id += 1
	var my_id := iframe_id

	set_collision_layer_value(2, false)
	set_collision_mask_value(2, false)

	await get_tree().create_timer(duration, false).timeout
	if my_id != iframe_id or not is_inside_tree():
		return

	var query := PhysicsShapeQueryParameters2D.new()
	query.shape = shape_node.shape
	query.collision_mask = 1 << 1
	query.collide_with_bodies = true
	query.collide_with_areas = true
	query.exclude = [get_rid()]

	while true:
		await get_tree().physics_frame
		if my_id != iframe_id or not is_inside_tree():
			return
		query.transform = shape_node.global_transform
		if get_world_2d().direct_space_state.intersect_shape(query, 1).is_empty():
			break

	set_collision_layer_value(2, true)
	set_collision_mask_value(2, true)
	ghost_active = false

func cancel_iframes() -> void:
	iframe_id += 1
	ghost_active = false
	set_collision_layer_value(2, true)
	set_collision_mask_value(2, true)
	
var farthest: int = 0

func _ready() -> void:
	Main.player = self
	add_to_group("Player")

func init() -> void:
	cancel_iframes()
	lives = 2
	farthest = 0
	set_collision_layer_value(2, true)
	set_collision_mask_value(2, true)
	ghost_active = false
	global_position = Vector2(200, 540)
	rotation = 0
	linear_velocity = Vector2.ZERO
	angular_velocity = 0

func death() -> void: 
	lives -= 1
	audio_stream_player_2d.play()
	if lives == 0:
		Main.death()

	
func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	var round = 100
	
	mousePos = get_global_mouse_position()
	if ceili(global_position.x/round)*round > farthest:
		Main.score += (ceili(global_position.x/round)*round-farthest) / 50
		farthest = ceili(global_position.x/round)*round
	
	if ghost_active:
		modulate = Color("ffffff82")
	else:
		modulate = Color("ffffff")
	
	if Input.is_action_just_pressed("Boost"):
		linear_velocity = Vector2.ZERO
		apply_central_impulse((mousePos - global_position).normalized() * FORCE)
	
	if Input.is_action_pressed("Boost"):
		to_mouse = mousePos - state.transform.origin
		state.apply_central_force(to_mouse.normalized() * clamp(linear_velocity.length() * 2, 1000, 2000))
		state.linear_velocity = state.linear_velocity.rotated(clamp(state.linear_velocity.angle_to(to_mouse), -TURN, TURN))
