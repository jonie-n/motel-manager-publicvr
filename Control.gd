extends Control

@onready var background = $MarginContainer/TextureRect
var num_pressed = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_button_pressed():
	var scroll_speed = 100
	var new_x = background.position.x + scroll_speed
	var new_position = Vector2(new_x,background.position.y)
	background.position.x = new_x
	num_pressed+=1
	
	
	
