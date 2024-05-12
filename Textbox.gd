extends CanvasLayer
const CHAR_READ_RATE = 30

signal isFinish
@onready var textbox_container = $TextboxContainer
@onready var label_text= $TextboxContainer/MarginContainer/HBoxContainer/Label
@onready var label_character= $CharacterContainer/Label2
#not sure if this is the proper way to store the dialogues
var tasks = [
	# task index[0]
	[
		{"character": "Lillie", "text": "Good morning! "},
		{"character": "Moose", "text": "Good morning miss. "},
		{"character": "Lillie", "text": "oh yeah GREAT MORNING! it's such a lovely day yeah? and most of us! Are sooo excited to explore the forest and the beds were so mm comfortable and the windows are so big and the sun is so… round.. and um speaking of this beautiful establishment i was also just wondering if it's possible to maybe help us find our kids i did a nose count and i think josh #3, #5 #43 and #87 are missing…"},
		{"character": "Tad", "text": "Not 87! She’s always been my favorite, gone too soon"},
		{"character": "Lillie", "text": "Tad!! PLEASE STOP JOSHING AROUND! They're not gone! oi they must be so scared!!"},
		{"character": "Moose", "text": " Oh goodness, I'm sure they couldn't have gone far! I'll take a look around the room! "},
	],
	
	[],
	# task index[1]
	[
		{"character": "Moose", "text": "Welcome to the Moo-"},
		{"character": "bernard", "text": "Good Morning Atlas! Oh, long time no see, it's great to be back!"},
		{"character": "bernard", "text": "The trip here was such a breeze! I slept the whole way on the train and I sat next to this lovely young lady who had the most adoring smile, she would be a great match for you."},
		{"character": "bernard", "text": "You will not believe – I’ve finally retired from my business and sold it to my niece. It’s in great care now. I brought you my signature Beary Sweet Honey from back home."},
		{"character": "bernard", "text": "I’m so glad to stay here and finally retire in peace."},
		{"character": "Moose", "text": "Sir – it’s actually Winston…not Atlas. I’m glad you had a safe trip."},
		{"character": "bernard", "text": "Oh my apologies Winston! You and Atlas look so similar, especially when you were children! You’re so lovely to provide me with such a humble abode, I am so touched by your hospitality."},
		{"character": "bernard", "text": "I remember the last time I came here, it was in the summer and it was just the perfect weather to go fishing and bask in the sun! We should go sometime during my stay, accompanied by your old pal."},
		{"character": "bernard", "text": "Wow, it still is hard for me to process how old you’ve grown! I still recollect housing you and your brother in my old apartment when your parents were working in the city."},
		{"character": "bernard", "text": "Oh, the memories…anyway, I’ll get settled in this comfy space. It would be great if you checked in with me from time to time!"},
		{"character": "Moose", "text": "Of course, I will check up on you. Enjoy your room!"}
	],
	
	[],
	# task index[4]
	[
		{"character": "everyone", "text": "Surprise! "},
		{"character": "bernard", "text": "Thank you again young Atlas! You’ve done a great job as usual. Your brother Winston must be so proud of you. I wonder how the little guy’s doing…."},
		{"character": "Tinker", "text": "Thanks for listening to my ideas. Maybe I really can make it in the city."},
		{"character": "Tad", "text": "we’ve had a wonderful time, and really connected with our roots. Thank you Winston!!"},
		{"character": "Moose", "text": "Tha-thank you! This party is for me?"},
		{"character": "Tad", "text": "But of course! We know we’ve been a huge pain – yet you’ve treated us with endless patience."},
		{"character": "Tinker", "text": "I think your brother would be proud of you. You’re filling big shoes!"},
		{"character": "Moose", "text": "I don’t know what to say."},
		{"character": "Bernard", "text": "Don’t say anything! Just enjoy the party, son!"}
	],
	[]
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
					emit_signal("isFinish")  # Emit the signal when dialogue ends
					current_conversation = -1 # restart current dialouge index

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
	else:
		pass

# sets the current number
func set_room(room):
	current_room = room
	current_task_index = room
