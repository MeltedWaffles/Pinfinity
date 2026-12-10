extends Area2D

@onready var player: RigidBody2D = $"../Player"
@export var SPEED = 600.0         
@export var COMFORT_DIST = 600.0  
@export var CATCH_UP = 0.4        

func _ready() -> void:
	Main.wall = self
	body_entered.connect(_on_body_entered)

func init() -> void:
	global_position = Vector2(-1000,0)

func _physics_process(delta: float) -> void:
	var dist = player.global_position.x - global_position.x
	var catch_up = max(0, dist - COMFORT_DIST) * CATCH_UP
	position.x += (SPEED + catch_up) * delta

func _on_body_entered(body: CollisionObject2D) -> void:
	if body.is_in_group("Player"):
		body.death()
