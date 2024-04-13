extends Node2D

# keep track of whether area is draggable
var draggable = false
# keep track of whether inside droppable area
var is_inside_droppable = false 
var body_ref
var offset: Vector2
var initialPos: Vector2

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if draggable:
		if Input.is_action_just_pressed("click"):
			offset = get_global_mouse_position() - global_position
			Global.terraria_dragged = true
		if Input.is_action_pressed("click"):
			global_position = get_global_mouse_position() - offset
		elif Input.is_action_just_released("click"):
			Global.terraria_dragged = false
			var tween = get_tree().create_tween()
			if is_inside_droppable:
				tween.tween_property(self, "position", body_ref.position,0.2).set_ease(Tween.EASE_OUT)
			else:
				tween.tween_property(self,"global_position",initialPos,0.2).set_ease(Tween.EASE_OUT)

func _on_area_2d_body_entered():
	# if not dragging anything else
	if not Global.terraria_dragged:
		draggable = true
		# feedback effect
		Sprite2D.scale = Vector2(1.05, 1.05)


func _on_area_2d_body_exited(body):
	if not Global.terraria_dragged:
		draggable = false
		Sprite2D.scale = Vector2(1,1)


func _on_area_2d_mouse_entered(body:StaticBody2D):
	if body.is_in_group('droppable'):
		is_inside_droppable = true
		body.modulate = Color(Color.WHEAT,1)
		body_ref = body
		


func _on_area_2d_mouse_exited(body):
	if body.is_in_group('droppable'):
		is_inside_droppable = false
		body.modulate = Color(Color.WHEAT, 0.7)
