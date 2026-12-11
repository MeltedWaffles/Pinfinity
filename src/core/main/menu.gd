extends Control

@onready var play_button: Button = $VBoxContainer/MenuButtons/VBoxContainer/Play

func _ready() -> void:
	play_button.pressed.connect(play)

func play() -> void:
	get_tree().change_scene_to_file("res://src/core/main/main.tscn")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
