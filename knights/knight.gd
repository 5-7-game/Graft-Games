extends CharacterBody2D

var move_speed : float = 200
var character_direction : Vector2

var movement = "base"
var left_hand = ""

func _physics_process(delta: float) -> void:
	if movement == "base":
		character_direction.x = Input.get_axis("move_left", "move_right")
		character_direction.y = Input.get_axis("move_up", "move_down")
		
		if character_direction:
			velocity = character_direction * move_speed
		else: 
			velocity = velocity.move_toward(Vector2.ZERO, move_speed)
		move_and_slide()


#func _input(event: InputEvent) -> void:
#	if Input.is_action_just_pressed("q"):
#		left_attack()
#	elif Input.is_action_just_pressed("e"):
#		right_attack()
		

func left_attack():
	match left_hand:
		"mantis":
			pass

func right_attack():
	match left_hand:
		"mantis":
			pass
