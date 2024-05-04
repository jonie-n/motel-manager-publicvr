extends Sprite2D

var dragging = false
var objectoffset = Vector2(0,0)

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if dragging:
		var newPos = get_global_mouse_position() - objectoffset
		position = newPos

func _on_button_button_down():
	dragging = true
	objectoffset = get_global_mouse_position() - global_position

func _on_button_button_up():
	dragging = false
