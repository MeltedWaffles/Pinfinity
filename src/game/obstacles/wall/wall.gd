extends Area2D

@onready var player: RigidBody2D = $"../Player"
@onready var armtop: Sprite2D = $"armtop" 
@onready var armbottom: Sprite2D = $"armbottom" 

@export var SPEED = 600.0
@export var COMFORT_DIST = 600.0
@export var CATCH_UP = 0.4
@export var START_DELAY = 3.0 

var original1
var original2

var tween1: Tween
var tween2: Tween

var delay_left := 0.0

func _ready() -> void:
	Main.wall = self
	body_entered.connect(_on_body_entered)
	delay_left = START_DELAY
	
	original1 = armbottom.rotation
	original2 = armtop.rotation

func init() -> void:
	global_position = Vector2(-1000, 0)
	delay_left = START_DELAY

func _physics_process(delta: float) -> void:
	if delay_left > 0.0:
		delay_left -= delta
		return

	var dist = player.global_position.x - global_position.x
	var catch_up = max(0, dist - COMFORT_DIST) * CATCH_UP
	position.x += (SPEED + catch_up) * delta

func _on_body_entered(body: CollisionObject2D) -> void:
	if body.is_in_group("Player"):	
		if tween1:
			tween1.kill()
			tween2.kill()
		
		tween1 = create_tween()
		tween2 = create_tween()

		body.apply_central_impulse(Vector2.RIGHT * 5000)

		tween1.tween_property(armbottom, "rotation", deg_to_rad(90), 0.2).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		tween2.tween_property(armtop, "rotation", deg_to_rad(90), 0.2).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		
		await tween1.finished
		
		tween1 = create_tween()
		tween2 = create_tween()
		tween1.tween_property(armbottom, "rotation", original1, 1).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		tween2.tween_property(armtop, "rotation", original2, 1).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		body.death()
		
		body.iframes(1)
