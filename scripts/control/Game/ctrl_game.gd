extends Control

@onready var drum = get_tree().get_first_node_in_group("Drum")
@onready var bullet_list = get_tree().get_first_node_in_group("BulletList")

# Load bullet button
func _on_button_pressed() -> void:
	
	if drum.loaded_bullets.size() < 6:
		drum.loaded_bullets.append(bullet_list.selected_bullet)
	
	drum.fill_drum()

func start_execution():
	UI.instance.state = UI.State.EXECUTION
	Duel.instance.start_duel()
