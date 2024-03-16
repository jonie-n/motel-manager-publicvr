extends TextureButton


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

# Called when amongus button is pressed, send message to terminal
func _on_pressed():
	if Global.plant_clicked == true:
		print("imposter clicked!")
		Global.amongus_clicked = true
	else:
		print("hey click the plant first")
