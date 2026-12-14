class_name BulletButton
extends Button

@onready var bullet_name: Label = get_tree().get_first_node_in_group("BulletName")
@onready var bullet_description: Label = get_tree().get_first_node_in_group("BulletDescription")
@onready var bullet_list: VBoxContainer = get_tree().get_first_node_in_group("BulletList")

var bullet_data: BulletData

func _ready() -> void:
	pressed.connect(_pressed)


func _pressed() -> void:
	bullet_name.text = bullet_data.name
	bullet_description.text = bullet_data.description
	bullet_list.selected_bullet = bullet_data
