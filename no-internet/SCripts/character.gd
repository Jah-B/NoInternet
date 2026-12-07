extends CharacterBody2D

var INITIAL_JUMP_SPEED = -500
var CONTINUED_JUMP_SPEED = -40
var JUMP_EXTENSION_ACTIVE = false
var JUMP_EXTENSION_TIMER : Timer
var FIRST_JUMP = true

var Sliding = false

var gravity : int = 3000
var slideGravity : int = 4500

func _ready():
	JUMP_EXTENSION_TIMER = Timer.new()
	add_child(JUMP_EXTENSION_TIMER)
	JUMP_EXTENSION_TIMER.one_shot = true
	JUMP_EXTENSION_TIMER.autostart = false
	JUMP_EXTENSION_TIMER.wait_time = .25
	JUMP_EXTENSION_TIMER.timeout.connect(ToggleJumpExtension.bind(false))

func ToggleJumpExtension(Active):
	JUMP_EXTENSION_ACTIVE = Active
	print(Active)

func DetermineAnimState():
	if FIRST_JUMP == false:
		if is_on_floor() == false:
			$AnimatedSprite2D.play("jump")
		else:
			if Sliding == true:
				$AnimatedSprite2D.play("slide")
			else:
				$AnimatedSprite2D.play("walk")
	else:
		$AnimatedSprite2D.play("idle")

func _physics_process(delta):
	if Input.is_action_pressed("Slide"):
		velocity.y += slideGravity * 0.02
		Sliding = true
	else:
		velocity.y += gravity * 0.02
		Sliding = false

	if is_on_floor():
		$RunCol.disabled = false
		if Input.is_action_just_pressed("Jump"):
			if FIRST_JUMP == true:
				$"..".begin_game()
				FIRST_JUMP = false
			velocity.y = INITIAL_JUMP_SPEED 
			ToggleJumpExtension(true)
			JUMP_EXTENSION_TIMER.start()
		#else:
			#$AnimatedSprite2D.play("walk")
	else:
		if Input.is_action_pressed("Jump") and JUMP_EXTENSION_ACTIVE == true:
			velocity.y += CONTINUED_JUMP_SPEED
	DetermineAnimState()
	move_and_slide()
