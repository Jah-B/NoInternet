extends Node

var small_cactus_scene = preload("res://SmallHazard.tscn")
var obstacle_types := [small_cactus_scene]

var CURRENT_SPAWN_CHANCE
var BASE_SPAWN_CHANCE = 0.02
var SPAWN_CHANCE_INCREASE
var SPAWN_AVAILABLE = false

var BEGIN_SPAWN_TIMER : Timer

@onready var AllowSpawnTimer = $AllowSpawnTimer

func SET_TIMER_PARAMETERS():
	

func _ready():
	NewGame()

func NewGame():
	RESET_SPAWN_CHANCE()

func BEGIN_GAME():
	DISABLE_SPAWNING()

func RESET_SPAWN_CHANCE():
	CURRENT_SPAWN_CHANCE = BASE_SPAWN_CHANCE

func ALLOW_HAZARD_SPAWNS():
	SPAWN_AVAILABLE = true

func INCREASE_SPAWN_CHANCE():
	CURRENT_SPAWN_CHANCE += SPAWN_CHANCE_INCREASE

func DISABLE_SPAWNING():
	SPAWN_AVAILABLE = false
	AllowSpawnTimer.start()

func SPAWN_HAZARD():
		var obs_type = obstacle_types.pick_random()
		var obs
		obs = obs_type.instantiate()
		obs.position = self.position

func _process(delta):
	if SPAWN_AVAILABLE == true:
		if CURRENT_SPAWN_CHANCE >= randf():
			SPAWN_HAZARD()
			RESET_SPAWN_CHANCE()
			DISABLE_SPAWNING()
