extends Node2D

## Executes the duel, including firing bullets and following interactions
class_name Duel

static var instance : Duel

@export var fire_rate : float = 1

var bullets : Array[BulletData]
var is_firing : bool = false
var time_since_fire : float = 999999999

func _init() -> void:
	instance = self

func start_duel() -> void:
	bullets = Drum.instance.loaded_bullets.duplicate()
	is_firing = true

func fire(bullet : BulletData) -> void:
	pass

func firing_cycle() -> void:
	if len(bullets) > 0 && time_since_fire > (1 / fire_rate):
		var bullet = bullets.pop_back()
		fire(bullet)
