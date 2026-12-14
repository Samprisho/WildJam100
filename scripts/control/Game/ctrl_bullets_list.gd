@tool
extends VBoxContainer

var selected_bullet: BulletData

@export var bullets: Array[BulletData]:
	set(newBullets):
		bullets = newBullets
		clear_children()
		
		for bullet in bullets:
			if not bullet:
				continue
				
			var newButton = BulletButton.new()
			newButton.icon = bullet.icon
			newButton.text = bullet.name
			newButton.bullet_data = bullet
			add_child(newButton)


func clear_children():
	for node in get_children():
		node.queue_free()
