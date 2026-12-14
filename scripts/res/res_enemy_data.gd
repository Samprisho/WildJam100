extends Resource
class_name EnemyData

@export var name: StringName = "bandit"
@export var texture: SpriteFrames
@export var icon: Texture

## If hit by this bullet, the enemy turns into a different one, like a bandit dropping their gun and turning unarmed.
@export var transforming_bullet : BulletData
## The enemy to transform to in case hit by the transforming bullet
@export var transformation_target : EnemyData
