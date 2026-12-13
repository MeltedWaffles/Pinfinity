extends Control

@onready var score: Label = $MarginContainer/HBoxContainer/Score/Label
@onready var speed: Label = $MarginContainer/HBoxContainer/Speed/Label
@onready var lives: Label = $MarginContainer/HBoxContainer/Lives/Label

func _ready() -> void:
	Main.hud = self

func _process(delta: float) -> void:
	score.text = "Score: "+str(Main.score)
	speed.text = "Speed: "+str(ceili(Main.player.linear_velocity.length())/20)
	lives.text = "Lives: "+str(Main.player.lives)
