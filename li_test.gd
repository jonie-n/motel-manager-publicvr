extends Node2D
@onready var character1 = $Lillie
@onready var character2 = $Moose
@onready var character3 = $Tad
@onready var room_background = $room
@onready var textbox = $Textbox2
@onready var room_trigger_button =  $room_trigger
var room_index = 0
# Called when the node enters the scene tree for the first time.
func _ready():
	#hide it later!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
	#hide()
	character1.hide()
	character2.hide()
	character3.hide()
	room_background.hide()
	textbox.hide()
	textbox.set_process_input(false)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	#textbox.set_room(room_index)
	pass

# when room_trigger_button is pressed, show textbox, room, characters, and hide the button itself
func _on_room_trigger_pressed():
	show()
	#room_trigger_button.hide()
	textbox.set_room(room_index)
	textbox.show()
	textbox.set_process_input(true)
	room_background.show()
	#$room_trigger.hide()

# shows character 1	
func show_character1():
	character1.show()
	character2.hide()
	character3.hide()

# shows character 2 
func show_character2():
	character2.show()
	character1.hide()
	character3.hide()
	
# shows character 3	
func show_character3():
	character3.show()
	character2.hide()
	character1.hide()
	
# hide all assets
func hide_all():
	character1.hide()
	character2.hide()
	character3.hide()
	textbox.hide()
	textbox.set_process_input(false)
	room_background.hide()
	#room_trigger_button.hide()
	

# show the room from the overworld, instantiate the room number
func _on_game_manager_start_room(room, status):
	print("test")
	room_index = room
	_on_room_trigger_pressed()
	pass # Replace with function body.
