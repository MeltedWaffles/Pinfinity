extends Marker2D

@export var playerScene: PackedScene
@export var entities: Node2D

func _ready() -> void:
	var player = playerScene.instantiate()
	player.position = position
	entities.add_child(player)
