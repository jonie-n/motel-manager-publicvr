extends CanvasLayer
const CHAR_READ_RATE = 30

@onready var textbox_container = $TextboxContainer
@onready var label = $TextboxContainer/MarginContainer/HBoxContainer/Label
#not sure if this is the proper way to store the dialogues
var task = [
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

]
var current_conversation = -1

func _ready():
	hide_textbox()
	add_text("initial text")
	#set_process_input(true)
	
func hide_textbox():
	label.text = ""
	textbox_container.hide()
	
func show_textbox():
	textbox_container.show()
	
func add_text(next_text):
	var tween = create_tween()
	label.text = next_text
	show_textbox()
	var duration = len(next_text) * CHAR_READ_RATE
	tween.tween_property(label, "visible_characters", len(next_text), len(next_text)*0.1)

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if textbox_container.visible:
				current_conversation += 1
				if current_conversation < len(task):
					var display_text = task[current_conversation]["character"] + ":" + task[current_conversation]["text"]
					add_text("")
					show_character()
					add_text(display_text)
				else:
					print("should move to next scene")

func show_character():
	var current_dialogue = task[current_conversation]
	var character_name = current_dialogue["character"]
	var parent = get_parent()

	if character_name == "Lillie":
		parent.show_character1()
	elif character_name == "Moose":
		parent.show_character2()
	elif character_name == "Tad":
		parent.show_character3()
