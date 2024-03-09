extends Node2D

var start_pos
@export var room1: Sprite2D

var player

var next_goal: Sprite2D
var moving = false;

# Called when the node enters the scene tree for the first time.
func _ready():
	start_pos = $startPoint.get_position()
	room1 = $rooms/room1
	player = $Player
	player.set_position(start_pos)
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
