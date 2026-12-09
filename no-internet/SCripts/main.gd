extends Node

const DINO_START_POS := Vector2i(50,272)
const CAM_START_POS := Vector2i(288,162)

var speed : float
const START_SPEED : float = 1

var Score : int

var screen_size : Vector2i

var GameStarted = false

func _ready():
	screen_size = get_window().size
	new_game()

func new_game():
	$Gerald.position = DINO_START_POS
	$Gerald.velocity = Vector2i(0,0)
	$Camera2D.position = CAM_START_POS
	speed = START_SPEED
	Score = 0
	$HUD.get_node("TextFlicker").start
	HazardManager.NewGame()

func begin_game():
	GameStarted = true
	$HUD.get_node("StartLabel").visible = false
	$HUD.get_node("TextFlicker").stop()
	emit_signal("BeginGame")
	HazardManager.BEGIN_GAME()

 
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if GameStarted == true:
		speed = START_SPEED
		Score += speed
		$Gerald.position.x += speed
		$Camera2D.position.x += speed
		UpdateScore()

func UpdateScore():
	$HUD.get_node("ScoreLabel").text = "SCORE: " + str(Score/10)
