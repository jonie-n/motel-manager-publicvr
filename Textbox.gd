extends CanvasLayer
const CHAR_READ_RATE = 0.8

@onready var textbox_container = $TextboxContainer
@onready var label = $TextboxContainer/MarginContainer/HBoxContainer/Label
var dialogues = ["dialouge 1", "dialouge 2", "dialouge 3", "dialouge 4"]
var current_conversation = -1

func _ready():
	hide_textbox()
	set_process_input(true)
	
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
			current_conversation += 1
			if current_conversation < len(dialogues):
				add_text(dialogues[current_conversation])
			else:
				print("No more dialogues")
