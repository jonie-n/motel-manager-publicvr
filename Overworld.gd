extends Node2D

signal progess_state(room)

var start_pos
@export var room1: Node2D
@export var room2: Node2D
@export var room3: Node2D
var player

var next_goal: Node2D
var moving = false;
var move_node: Node2D
var selected_room = 0

var moving_stop

# Called when the node enters the scene tree for the first time.
func _ready():
 start_pos = $startPoint.get_position()
 room1 = $rooms/room1
 room2 = $rooms/room2
 room3 = $rooms/room3
 player = $Player
 move_node = $rooms/room1/room1path/room1pathfollow2D
 move_node.set_h_offset(0)
 player.set_position(start_pos)
 pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
 if moving == true:
  moving = true
  move_node.set_progress_ratio(move_node.get_progress_ratio() + delta)
  player.set_global_position(move_node.get_global_position())
  if(move_node.get_progress_ratio()>=0.95):
   move_node.set_progress_ratio(0.0)
   moving = false
   player.set_position(start_pos)
   progess_state.emit(selected_room)
  pass 


func _goto_room1():
 selected_room = 1
 next_goal = room1
 moving = true
 move_node = $rooms/room1/room1path/room1pathfollow2D
 pass # Replace with function body.

func _goto_room2():
 selected_room = 2
 next_goal = room2
 moving = true
 move_node = $rooms/room2/room2path/room2pathfollow2D
 pass
	
func _goto_room3():
 selected_room = 3
 next_goal = room3
 moving = true
 move_node = $rooms/room3/room3path/room2pathfollow2D
 pass

func _goto_goal(goal):
 
 pass
