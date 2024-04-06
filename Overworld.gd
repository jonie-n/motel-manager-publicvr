extends Node2D

var start_pos
@export var room1: Node2D

var player

var next_goal: Node2D
var moving = false;
var move_node: Node2D

var moving_stop

# Called when the node enters the scene tree for the first time.
func _ready():
 start_pos = $startPoint.get_position()
 room1 = $rooms/room1
 player = $Player
 move_node = $rooms/room1/room1path/room1pathfollow2D
 move_node.set_h_offset(0)
 player.set_position(start_pos)
 pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
 if moving == true:
  moving = true
  move_node.set_progress(move_node.get_progress() + delta * 100)
  player.set_global_position(move_node.get_global_position())
  if(move_node.get_progress()>=330):
   moving = false;
  print(player.get_position())
  pass 


func _goto_room1():
 next_goal = room1
 moving = true
 move_node = $rooms/room1/room1path/room1pathfollow2D
 pass # Replace with function body.

func _goto_goal(goal):
 
 pass
