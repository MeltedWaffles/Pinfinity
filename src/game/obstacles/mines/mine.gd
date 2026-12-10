extends StaticBody2D

@onready var area_2d: Area2D = $Area2D
@onready var sprite: Sprite2D = $Sprite2D
@onready var base_scale = sprite.scale
@onready var radius: Area2D = $Radius
@onready var fling_radius: Area2D = $FlingRadius

var tween: Tween
var tween2: Tween

func _ready() -> void:
	area_2d.body_entered.connect(_on_body_entered)

func _on_body_entered(body: CollisionObject2D):
	if body.is_in_group("Player"):
		tween = create_tween()
		tween2 = create_tween()
		tween.tween_property(sprite, "scale", base_scale * 1.4, 1).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
		tween2.tween_property(sprite, "modulate", Color("f70056"), 1).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
		await tween.finished

		for body2 in fling_radius.get_overlapping_bodies():
			if body2.is_in_group("Player"):
				for body3 in radius.get_overlapping_bodies():
					if body3.is_in_group("Player"):
						body3.death()
				body.apply_central_impulse((body.global_position - area_2d.global_position).normalized() * 2000)
		queue_free()
