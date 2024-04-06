extends Node

var current_scene = null
var progress_tracker = 0
var tracker = [false, false, false]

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

func _progress_stuff():
	_progress_state(0)

func _progress_state(room):
	progress_tracker += 1
	print(progress_tracker)
	if progress_tracker >= 1:
		print("overworld")
		overworld.show()
		menu.hide()
		menuButton.hide()
		if room != 0:
			tracker[room - 1] = true
	var check_rooms = true
	for n in range(tracker.size()):
		if tracker[n] == false:
			check_rooms = false
	if check_rooms:
		print("ending")
		testSprite.show()
		overworld.hide()
		
	pass
