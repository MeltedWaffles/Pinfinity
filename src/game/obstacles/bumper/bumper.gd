extends StaticBody2D

@onready var audio: AudioStreamPlayer2D = $AudioStreamPlayer2D

@onready var area_2d: Area2D = $Area2D
@onready var sprite: Sprite2D = $Sprite2D
@onready var base_scale = sprite.scale
var tween: Tween

func _ready() -> void:
	area_2d.body_entered.connect(_on_body_entered)
	rotation = rad_to_deg(randf_range(0,360))

func _on_body_entered(body: CollisionObject2D):
	
	if body.is_in_group("Player"):
		body.apply_central_impulse((body.global_position - area_2d.global_position).normalized() * 500)
		audio.play()
		
		if tween:
			tween.kill()
		sprite.scale = base_scale * 2
		tween = create_tween()
		tween.tween_property(sprite, "scale", base_scale, 0.3).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
