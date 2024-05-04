extends Node2D
@onready var character1 = $Lillie
@onready var character2 = $Moose
@onready var character3 = $Tad
@onready var room_background = $room
@onready var textbox = $Textbox

# Called when the node enters the scene tree for the first time.
func _ready():
	hide()
	character1.hide()
	character2.hide()
	character3.hide()
	room_background.hide()
	textbox.hide()
	textbox.set_process_input(false)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func _on_room_trigger_pressed():
	show()
	textbox.show()
	textbox.set_process_input(true)
	room_background.show()
	#$room_trigger.hide()
	
func show_character1():
	character1.show()
	character2.hide()
	character3.hide()
	
func show_character2():
	character2.show()
	character1.hide()
	character3.hide()
	
func show_character3():
	character3.show()
	character2.hide()
	character1.hide()


func _on_game_manager_start_room(room, status):
	_on_room_trigger_pressed()
	pass # Replace with function body.
