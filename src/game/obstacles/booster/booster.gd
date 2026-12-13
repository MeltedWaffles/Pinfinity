extends Area2D

@onready var audio: AudioStreamPlayer2D = $AudioStreamPlayer2D

@onready var sprite: Sprite2D = $Sprite2D
@onready var base_scale = sprite.scale
var tween: Tween

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: CollisionObject2D):
	
	if body.is_in_group("Player"):
		body.apply_central_impulse(Vector2.RIGHT * 1000)
		audio.play()
		body.iframes(0.3)
