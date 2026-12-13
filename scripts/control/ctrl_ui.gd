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
	GAME
}

@export var state: State = State.MAINMENU:
	set = set_state

@export_group("UI Layers")
@export var main_menu: Control
@export var level_select: Control
@export var game: Control

@onready var all_layers: Array[Node] = get_children()


func _ready() -> void:
	set_state(state)

func set_state(newState):
	state = newState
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
