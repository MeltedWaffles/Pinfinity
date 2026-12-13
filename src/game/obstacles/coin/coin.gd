extends Area2D
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D


func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: CollisionObject2D):
	if body.is_in_group("Player"):
		Main.score += 10
		
		set_deferred("monitoring", false)
		hide()
		audio_stream_player_2d.play()
		await audio_stream_player_2d.finished
		queue_free()
		
