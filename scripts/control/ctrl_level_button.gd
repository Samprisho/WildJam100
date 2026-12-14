extends Button

@export var level_data: LevelData

func _ready() -> void:
	pressed.connect(
		func():
			GameState.start_game(level_data)
	)
	
