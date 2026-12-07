extends StaticBody2D

@onready var area_2d: Area2D = $Area2D

func _ready() -> void:
	area_2d.body_entered.connect(_on_body_entered)

func _on_body_entered(body: CollisionObject2D):
	if body.is_in_group("Player"):
		body.apply_central_impulse((body.global_position - area_2d.global_position).normalized() * 500)
