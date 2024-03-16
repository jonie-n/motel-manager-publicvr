extends TextureButton


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

# Called when plant button is pressed, hides button
func _on_pressed():
	visible = false
	Global.plant_clicked = true
