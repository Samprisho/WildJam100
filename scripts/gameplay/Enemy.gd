extends Node2D

class_name Enemy

enum State {
	STANDING = 0,
	SPARED = 1,
	DEAD = 2
}

@export var sprite : AnimatedSprite2D
@export var standing_animation_name : String = "default"
@export var spared_animation_name : String = "spared"
@export var death_animation_name : String = "death"

var enemy_data : EnemyData
var state : State = State.STANDING

func _ready() -> void:
	apply_enemy_data()

func set_state(new_state : State) -> void:
	state = new_state
	
	match state:
		State.STANDING:
			sprite.animation = standing_animation_name
		
		State.SPARED:
			sprite.animation = spared_animation_name
		
		State.DEAD:
			sprite.animation = death_animation_name
	
	sprite.play()

func apply_enemy_data(data : EnemyData = enemy_data) -> void:
	sprite.sprite_frames = data.texture
	sprite.play()

func get_shot(bullet_data : BulletData) -> void:
	if bullet_data.spares.find(enemy_data) != -1:
		state = State.SPARED
	if bullet_data.kills.find(enemy_data) != -1:
		state = State.DEAD
	if bullet_data == enemy_data.transforming_bullet:
		enemy_data = enemy_data.transformation_target
		apply_enemy_data()
