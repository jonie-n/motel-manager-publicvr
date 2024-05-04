class_name MainMenu
extends Control

@onready var start_button = $MarginContainer/HBoxContainer/VBoxContainer/Start_Button as Button
@onready var exit_button = $MarginContainer/HBoxContainer/VBoxContainer/Exit_Button as Button
@onready var credit_button = $MarginContainer/HBoxContainer/VBoxContainer/Credits_Button as BaseButton
@onready var exit_credit_button = $Node/HBoxContainer/VBoxContainer/Exit_Credits as BaseButton

#this is the start scene that opens when the start_button is pressed
@onready var start_scene = preload("res://main_scene.tscn");
@onready var credits_text = $CreditsText;

# Called when the node enters the scene tree for the first time.
func _ready():
	start_button.button_down.connect(on_start_pressed)
	exit_button.button_down.connect(on_exit_pressed)
	credit_button.button_down.connect(on_credit_pressed)
	exit_credit_button.button_down.connect(on_exit_credits_pressed)
	

func on_start_pressed() -> void:
	get_tree().change_scene_to_packed(start_scene)

func on_exit_pressed() -> void:
	get_tree().quit()
	
func on_credit_pressed() -> void:
	credits_text.visible = true;
	exit_credit_button.visible = true;
	
func on_exit_credits_pressed() -> void:
	exit_credit_button.visible = false;
	credits_text.visible = false;
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass





