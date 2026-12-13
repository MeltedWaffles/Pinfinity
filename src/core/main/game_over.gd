extends Control

@onready var retry: Button = $VBoxContainer/MenuButtons/VBoxContainer/Retry
@onready var menu: Button = $VBoxContainer/MenuButtons/VBoxContainer/Menu
@onready var score: Label = $VBoxContainer/score

func _ready() -> void:
	Main.game_over = self
	retry.pressed.connect(Retry)
	menu.pressed.connect(Menu)

func Retry() -> void:
	Main.reset_level()
	
func Menu() -> void:
	Main.reset_level()
	get_tree().paused = false
	get_tree().change_scene_to_file("res://src/core/main/menu.tscn")
