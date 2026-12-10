extends Node

var player: RigidBody2D 
var level_gen: Node2D
var wall: Area2D
var camera: Camera2D

func reset_level() -> void:
	player.init()
	wall.init()
	level_gen.reset()
	camera.init()
