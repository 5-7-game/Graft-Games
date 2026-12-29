extends CharacterBody2D

var move_speed : float = 200
var character_direction : Vector2

var movement = "base"

func _physics_process(delta: float) -> void:
	return
	if movement == "base":
		character_direction.x = Input.get_axis("move_left", "move_right")
		character_direction.y = Input.get_axis("move_up", "move_down")
		
		if character_direction:
			velocity = character_direction * move_speed
		else: 
			velocity = velocity.move_toward(Vector2.ZERO, move_speed)
		move_and_slide()
