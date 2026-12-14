extends Node

var playing: bool = false
var level_data: LevelData = load("res://resources/level_data/level 1.tres")

@onready var ui: UI = get_tree().get_first_node_in_group("UI")
@onready var bullet_list: VBoxContainer = get_tree().get_first_node_in_group("BulletList")

signal game_started(level_data : LevelData)

func start_game(data: LevelData = load("res://resources/level_data/level 1.tres")):
	level_data = data
	ui.state = UI.State.GAME
	bullet_list.bullets = data.available_bullets
	
	game_started.emit(level_data)
