extends Node

var current_scene = null
var progress_tracker = 0
var room_order = 1
var tracker = [false, false, false]

signal start_room(room, status)

var menu
var menuButton

@export var overworld: Node2D
@export var testSprite: Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	menu = $mainMenu
	menuButton = $menuButton
	var root = get_tree().get_root()
	current_scene = root.get_child(root.get_child_count() - 1)
	print("main menu")
	overworld.hide()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	pass

#TO-DO: make these functional so they don't interfere with minigames
func _hide_buttons():
	overworld.hide()
	pass

func _show_buttons():
	
	pass

func _progress_stuff():
	#TO-DO: add opening cutscene code here, then once it is done, progress state
	_progress_state(0)

	#called whenever the guy reaches the door. 
func _progress_state(room):
	#if it is not in the main menu rn
	if (progress_tracker !=0):
		#if the  room is selected in right order
		if room == room_order:
			overworld.hide()
			start_room.emit(room,false)
			#TO-DO: START CORRECT SPEECH AND MINIGAME, STOP THIS UNTIL IT'S DONE
			#this should be done so that it can recieve a number and a boolean,
			#signifying which room is being visited, and if it is the correct order
			#dworks since you will finish the minigame before you can leave room
			print("correct!")
			#advances trackers
			if room != 0:
				tracker[room - 1] = true
			progress_tracker += 1
			room_order += 1
		else:
			#TO-DO: show incorrect order text box
			#same requirements as the last to-do 
			print("out of order!")
	else:
		#if in main menu, advance to overworld
		progress_tracker += 1
	print(progress_tracker)
	if progress_tracker == 1:
		print("overworld")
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
		testSprite.show()
		overworld.hide()
		
	pass

func _restart_overworld():
	print("hello")
	pass
