extends Node

var current_scene = null
var progress_tracker = 0
var room_order = 1

var tracker = [false, false, false]

var textRoom

signal start_room(room, status)

var endflag = false

var menu
var menuButton

@export var overworld: Node2D
@export var testSprite: Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	menu = $mainMenu
	textRoom = $TextRoom
	menuButton = $menuButton
	var root = get_tree().get_root()
	current_scene = root.get_child(root.get_child_count() - 1)
	print("main menu")
	#overworld.hide()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if (endflag):
		testSprite.show()
		overworld.hide()
	pass

func _progress_stuff():
	#TO-DO: add opening cutscene code here, then once it is done, progress state
	_progress_state(0)

	#called whenever the guy reaches the door. 
func _progress_state(room):
	#if it is not in the main menu rn
	if (true):
		overworld.hide()
		if (room == 0) && (tracker[room] == false):
			start_room.emit(0, false)
			tracker[room] = true
		elif (room == 0) && (tracker[room] == true):
			start_room.emit(1, false)
		elif (room == 1) && (tracker[room] == false):
			start_room.emit(2, false)
			tracker[room] = true
		elif (room == 1) && (tracker[room] == true):
			start_room.emit(3, false)
		elif (room == 2) && (tracker[room] == false):
			start_room.emit(4, false)
			tracker[room] = true
		elif (room == 2) && (tracker[room] == true):
			start_room.emit(5, false)
		print("correct!")
		#advances trackers
		if room != 0:
			tracker[room - 1] = true
		progress_tracker += 1
		room_order += 1
	else:
		#if in main menu, advance to overworld
		progress_tracker += 1
	#print(progress_tracker)
	if progress_tracker == 1:
		#print("overworld")
		overworld.show()
		menu.hide()
		menuButton.hide()
		
	var check_rooms = true
	for n in range(tracker.size()):
		if tracker[n] == false:
			check_rooms = false
	if check_rooms:
		#TO-DO: insert ending sequences and button to main menu
		#maybe also reset this script. idk
		print("ending")
		endflag = true
	print(room)
	pass

func _restart_overworld():
	overworld.show()
	textRoom.hide()
	print("hello")
	pass
