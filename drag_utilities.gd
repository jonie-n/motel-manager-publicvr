extends TextureRect


func _get_drag_data(at_position):
	''' settings for icon that follows the mouse when dragging '''
	# create another texture rect when drag
	var preview_texture = TextureRect.new()
	
	# set rect properties
	preview_texture.texture = texture
	preview_texture.expand_mode = 1
	preview_texture.size = Vector2(100,150)
	
	# create control node
	var preview = Control.new()
	preview.add_child(preview_texture)
	
	# set the control node to drag preview
	set_drag_preview(preview)
	texture = null
	
	return preview_texture.texture
	
func _can_drop_data(global_position, data):
	return data is Texture2D
	
func _drop_data(global_position, data):
	texture = data
