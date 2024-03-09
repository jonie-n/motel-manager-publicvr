extends Node2D

@export var start_pos: Node2D
@export var room1: Sprite2D

var player

var next_goal: Sprite2D
var moving = false;

# Called when the node enters the scene tree for the first time.
func _ready():
	start_pos = $startPoint
	room1 = $rooms/room1
	player = $player
	player.set_position(position())
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _goto_room1():
	next_goal = room1
	moving = true
	pass # Replace with function body.

func _goto_goal(goal):
	
	pass
