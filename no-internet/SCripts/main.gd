extends Node

const DINO_START_POS := Vector2i(50,272)
const CAM_START_POS := Vector2i(288,162)

var speed : float
const START_SPEED : float = 1

var screen_size : Vector2i

func _ready():
	screen_size = get_window().size
	new_game()

func new_game():
	$Gerald.position = DINO_START_POS
	$Gerald.velocity = Vector2i(0,0)
	$Camera2D.position = CAM_START_POS
	speed = START_SPEED

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	speed = START_SPEED
	
	$Gerald.position.x += speed
	$Camera2D.position.x += speed
