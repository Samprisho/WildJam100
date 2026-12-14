extends Control


func _on_start_pressed() -> void:
	var ui: UI = get_tree().get_first_node_in_group("UI")
	ui.state = UI.State.LEVELSELECT
	
