extends Node2D

var start_pos
@export var room1: Sprite2D

var player

var next_goal: Sprite2D
var moving = false;
var move_node: Node2D
var move_val = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	start_pos = $startPoint.get_position()
	room1 = $rooms/room1
	player = $Player
	move_node = $rooms/room1/room1path/room1pathfollow2D
	player.set_position(start_pos)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if moving == true:
		moving = true
		move_node.set_progress_ratio(move_val)
		move_val += 0.00005
		player.set_position(move_node.get_position())
		print(move_node.get_position())
	if move_val >= 0.95:
		moving = false
	pass


func _goto_room1():
	next_goal = room1
	moving = true
	move_node = $rooms/room1/room1path/room1pathfollow2D
	move_val = 0
	pass # Replace with function body.

func _goto_goal(goal):
	
	pass
