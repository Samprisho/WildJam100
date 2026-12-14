@tool
class_name UI
extends CanvasLayer

## Manages which control layers to show to the player, depending on [member state]
## To change which ui to show, simply set state. [br]
## to add a new layer, add a child [Control] to UI [br]
## add the state to the [enum State] enum [br]
## make sure to change [method set_state] to show your new control

enum State {
	MAINMENU = 0,
	LEVELSELECT,
	GAME,
	EXECUTION
}

@export var state: State:
	set = _set_state

@onready var main_menu: Control = $MainMenu
@onready var level_select: Control = $LevelSelect
@onready var game: Control = $Game

@onready var all_layers: Array[Node] = get_children()

static var instance : UI

func _init() -> void:
	instance = self

func _ready() -> void:
	_set_state(state)

func _set_state(newState):
	state = newState
	
	## set_state gets called somewhere when the controls (except for main menu)
	# arent loaded yet this avoids the game crashing at the start when
	# loading anything else 
	if not is_node_ready():
		return
	
	hide_all()
	
	match(state):
		State.MAINMENU:
			main_menu.show()
		State.LEVELSELECT:
			level_select.show()
		State.GAME:
			game.show()


func hide_all():
	for child in all_layers:
		if child is Control:
			child.hide()
