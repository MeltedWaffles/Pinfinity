extends StaticBody2D

@onready var area_2d: Area2D = $Area2D
@onready var sprite: Sprite2D = $Sprite2D
@onready var base_scale = sprite.scale
@onready var radius: Area2D = $Radius
@onready var fling_radius: Area2D = $FlingRadius

@onready var charge: AudioStreamPlayer2D = $charge
@onready var boom: AudioStreamPlayer2D = $boom

@onready var exploderadius: Sprite2D = $exploderadius
@onready var flingradius: Sprite2D = $flingradius
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

var tween: Tween
var tween2: Tween

func _ready() -> void:
	area_2d.body_entered.connect(_on_body_entered)

func _on_body_entered(body: CollisionObject2D):
	if body.is_in_group("Player"):
		area_2d.body_entered.disconnect(_on_body_entered)
		
		var size1 = flingradius.scale
		var size2 = exploderadius.scale
		flingradius.scale = Vector2.ZERO
		exploderadius.scale = Vector2.ZERO
		var size_tween1 = create_tween()
		var size_tween2 = create_tween()
		var opacity_tween1 = create_tween()
		var opacity_tween2 = create_tween()
		
		flingradius.show()
		exploderadius.show()
		
		opacity_tween1.tween_property(flingradius, "modulate", Color("FFFFFF00"), 1).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_IN)
		opacity_tween2.tween_property(exploderadius, "modulate", Color("FFFFFF00"), 1).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_IN)
		size_tween1.tween_property(flingradius, "scale", size1, 0.8).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
		size_tween2.tween_property(exploderadius, "scale", size2, 0.5).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
		
		tween = create_tween()
		tween2 = create_tween()
		charge.play()
		tween.tween_property(sprite, "scale", base_scale * 1.4, 1).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
		tween2.tween_property(sprite, "modulate", Color("f70056"), 1).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
		await tween.finished
		
		boom.play()

		for body2 in fling_radius.get_overlapping_bodies():
			if body2.is_in_group("Player"):
				for body3 in radius.get_overlapping_bodies():
					if body3.is_in_group("Player"):
						body3.death()
				body.apply_central_impulse((body.global_position - area_2d.global_position).normalized() * 2000)
				
		collision_shape_2d.set_deferred("disabled", true)
		hide()
		await boom.finished
		
		queue_free()
