extends Area2D


func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: CollisionObject2D):
	if body.is_in_group("Player"):
		queue_free()
