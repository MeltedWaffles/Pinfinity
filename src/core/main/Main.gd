extends Node

var player: RigidBody2D 
var level_gen: Node2D
var wall: Area2D
var camera: Camera2D

var score: int

var hud: Control
var game_over: Control

@onready var drums: AudioStreamPlayer = MusicPlayer.get_node("Drums")

func death() -> void:
	hud.hide()
	game_over.show()
	game_over.score.text = "Score: "+str(score)

	drums.volume_db = -80
	get_tree().paused = true
	
func reset_level() -> void:
	drums.volume_db = 0
	hud.show()
	game_over.hide()
	score = 0
	player.init()
	wall.init()
	level_gen.reset()
	camera.init()
	get_tree().paused = false
