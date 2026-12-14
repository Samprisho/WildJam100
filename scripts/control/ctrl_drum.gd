extends Sprite2D

## Set 

@onready var bullets = get_children() as Array[Rectangle2D]


func _ready() -> void:
	clear_bullets()
	pass
	#load_bullet(2, Color.RED)
	#load_bullet(4, Color.BLACK)
	#clear_bullets()


func load_bullet(index: int, color: Color):
	if index < 0 or index >= bullets.size():
		return
	
	bullets[index].color = color

func clear_bullets():
	for rect in bullets:
		rect.color = Color(0, 0, 0, 0)
