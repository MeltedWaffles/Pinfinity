extends Node2D

const COL_WIDTH := 200
const ROWS: = 8
const SAFE_AREA := 500
const ACTIVE_RADIUS := 50

@onready var player: RigidBody2D = $World/Entities/Player

var active: Dictionary = {}
var removed: Dictionary = {}
