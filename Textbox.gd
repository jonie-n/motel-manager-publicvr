extends CanvasLayer
const CHAR_READ_RATE = 30

signal isFinish
@onready var textbox_container = $TextboxContainer
@onready var label_text= $TextboxContainer/MarginContainer/HBoxContainer/Label
@onready var label_character= $CharacterContainer/Label2
#not sure if this is the proper way to store the dialogues
var tasks = [
	#task index[0]
	[
	{"character": "Lillie", "text": "Good morning! 
"},
	{"character": "Moose", "text": "Good morning miss.
"},
	{"character": "Lillie", "text": "oh yeah GREAT MORNING! it's such a lovely day yeah? and most of us! Are sooo excited to explore the forest and the beds were so mm comfortable and the windows are so big and the sun is so… round.. and um speaking of this beautiful establishment i was also just wondering if it's possible to maybe help us find our kids i did a nose count and i think josh #3, #5 #43 and #87 are missing…
"},
	{"character": "Tad", "text": "Not 87! She’s always been my favorite, gone too soon

"},
	{"character": "Lillie", "text": "Tad!! PLEASE STOP JOSHING AROUND! They're not gone! oi they must be so scared!!

"},
	{"character": "Moose", "text": " Oh goodness, I'm sure they couldn't have gone far! I'll take a look around the room!  

"},

],
	#task index 1
	[{"character":"moose","text":"1"}],
	#task index 2
	[{"character":"moose","text":"2"}],
	#task index 3
	[{"character":"moose","text":"3"}],
	#task index 4
	[{"character":"moose","text":"4"}],
	#task index 5
	[{"character":"moose","text":"5"}]
]
# the index of task starting from 0
var current_task_index
# the current array that stores the character name and dialogues
var current_room
# the index of the conversation
var current_conversation = -1

func _ready():
	hide_textbox()
	add_text("","")
	#set_process_input(true)

# 
func hide_textbox():
	label_text.text = ""
	label_character.text = ""
	textbox_container.hide()
	
func show_textbox():
	textbox_container.show()

# prints the new text on the textbox
func add_text(next_character, next_text):
	var tween = create_tween()
	label_character.text = next_character
	label_text.text = next_text
	show_textbox()
	#var duration = len(next_text) * CHAR_READ_RATE
	#tween.tween_property(label, "visible_characters", len(next_text), len(next_text)*0.1)

# on each click, get the current room, current conversation, and print the next text. 
func _input(event):
	if textbox_container.visible:
		if event is InputEventMouseButton:
			if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
				current_room = tasks[current_task_index]
				current_conversation += 1
				if current_conversation < len(current_room):
					var display_character = current_room[current_conversation]["character"] + ":"
					var display_text = current_room[current_conversation]["text"]
					add_text("","")
					show_character()
					add_text(display_character, display_text)
				else:
					print("should move to next scene, signal isFinish emitted")
					var parent = get_parent()
					parent.hide_all()
					current_conversation = -1
					emit_signal("isFinish")  # Emit the signal when dialogue ends

# a switch to show the character accroding to the tasks dictionary
func show_character():
	var current_dialogue = current_room[current_conversation]
	var character_name = current_dialogue["character"]
	var parent = get_parent()

	if character_name == "Lillie":
		parent.show_character1()
	elif character_name == "Moose":
		parent.show_character2()
	elif character_name == "Tad":
		parent.show_character3()

# sets the current number
func set_room(room):
	current_room = room
	current_task_index = room
