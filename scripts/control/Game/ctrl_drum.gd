extends Sprite2D

class_name Drum

## Set 
@export var loaded_bullets: Array[BulletData]

@onready var bullets = get_children() as Array[Rectangle2D]

static var instance : Drum

func _init() -> void:
	instance = self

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
	print("loaded bullet")


func clear_bullets():
	for rect in bullets:
		rect.color = Color(0, 0, 0, 0)


func fill_drum():
	clear_bullets()
	
	var i = 0
	for bullet in loaded_bullets:
		if i >= 6:
			break
		
		load_bullet(i, bullet.color)
		i += 1
