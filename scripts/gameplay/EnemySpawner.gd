extends Node2D

## Spawns the enemies in the level based on the level data
class_name EnemySpawner

static var instance : EnemySpawner

@export var enemy_packed_scene : PackedScene

func _init() -> void:
	instance = self

func _ready() -> void:
	GameState.game_started.connect(_game_started)

func _game_started(level_data : LevelData) -> void:
	spawn_enemies(level_data)

## Returns the nodes that are used to as parents for the enemy nodes
func get_spawn_nodes() -> Array[Node2D]:
	return get_children() as Array[Node2D]

func spawn_enemy(enemy_data : EnemyData, parent_node : Node2D) -> Enemy:
	var enemy : Enemy = enemy_packed_scene.instantiate() as Enemy
	enemy.enemy_data = enemy_data
	parent_node.add_child(enemy)
	enemy.position = Vector2.ZERO
	return enemy

func spawn_enemies(level_data : LevelData = GameState.level_data) -> void:
	clear_enemies()
	var spawn_nodes = get_spawn_nodes()
	for i in range(len(level_data.enemy_order)):
		var enemy_data = level_data.enemy_order[i]
		var spawn_node = spawn_nodes[i]
		spawn_enemy(enemy_data, spawn_node)

func clear_enemies() -> void:
	for spawn_node in get_spawn_nodes():
		if spawn_node.get_child_count() > 0:
			var enemy = spawn_node.get_child(0)
			enemy.queue_free()

func get_enemies() -> Array[Enemy]:
	var enemies : Array[Enemy]
	for spawn_node in get_spawn_nodes():
		if spawn_node.get_child_count() > 0:
			var enemy = spawn_node.get_child(0)
			enemies.push_back(enemy)
	
	return enemies
