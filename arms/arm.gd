extends Area2D

var dragging = false
var previous_pos := Vector2.ZERO

var has_mouse = false

func _process(delta):
	if Input.is_action_pressed("left_click") and has_mouse:
		if not dragging:
			previous_pos = global_position
			global_position = get_global_mouse_position()
			dragging = true
		else:
			global_position = previous_pos
			dragging = false
	if dragging:
		global_position = global_position.lerp(get_global_mouse_position(), 50*delta)


func _on_mouse_entered() -> void:
	has_mouse = true
	print(has_mouse, self)

func _on_mouse_exited() -> void:
	has_mouse = false
	print(has_mouse, self)
	
