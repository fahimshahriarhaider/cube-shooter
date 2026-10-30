extends Node3D

@export var enemy_scene: PackedScene

var difficulty = 1
var spawn_count = 0

func _ready():
	$SpawnTimer.timeout.connect(spawn_enemy)

func spawn_enemy():
	if enemy_scene == null:
		return
	
	var enemy = enemy_scene.instantiate()
	var player = get_tree().get_first_node_in_group("player")
	
	var x = 0.0
	var z = 0.0
	
	# Try 10 times to find a spot that is far from the player
	for i in range(10):
		x = randf_range(-9, 9)
		z = randf_range(-9, 9)
		if player == null or Vector3(x, 1, z).distance_to(player.global_position) > 5.0:
			break
	
	enemy.position = Vector3(x, 1, z)
	
	# Increase enemy speed based on difficulty
	enemy.speed = 2.0 + (difficulty * 0.3)
	
	get_parent().add_child(enemy)
	
	# Increase difficulty every 5 enemies
	spawn_count += 1
	if spawn_count >= 5:
		difficulty += 1
		spawn_count = 0
		# Make spawn timer faster (but not faster than 0.5 seconds)
		$SpawnTimer.wait_time = max(0.5, $SpawnTimer.wait_time - 0.2)
		print("Difficulty Up! Level: ", difficulty, " | Spawn Rate: ", $SpawnTimer.wait_time, "s")
