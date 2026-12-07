extends CharacterBody2D

var INITIAL_JUMP_SPEED = -300
var CONTINUED_JUMP_SPEED = -75
var timer = new().

var gravity : int = 3000

func _physics_process(delta):
	velocity.y += gravity * 0.02
	if is_on_floor():
		$RunCol.disabled = false
		if Input.is_action_just_pressed("Jump"):
			velocity.y = INITIAL_JUMP_SPEED 
			$AnimatedSprite2D.play("jump")
	else:
		if Input.is_action_pressed("Jump"):
			velocity.y += CONTINUED_JUMP_SPEED
	move_and_slide()
