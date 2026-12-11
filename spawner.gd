extends Node3D

# Forces Godot to load the exact enemy file, ignoring the Inspector slot
const ENEMY_SCENE = preload("res://enemy.tscn")

var difficulty = 1
var spawn_count = 0

func _ready():
	$SpawnTimer.timeout.connect(spawn_enemy)

func spawn_enemy():
	var enemy = ENEMY_SCENE.instantiate()
	var player = get_tree().get_first_node_in_group("player")
	
	var x = 0.0
	var z = 0.0
	
	# Try 10 times to find a spot far from the player
	for i in range(10):
		x = randf_range(-20, 20)
		z = randf_range(-20, 20)
		if player == null or Vector3(x, 1, z).distance_to(player.global_position) > 8.0:
			break
	
	# Spawn at y: 0.5 so they sit perfectly on the floor
	enemy.position = Vector3(x, 0.5, z)
	enemy.speed = 2.0 + (difficulty * 0.3)
	
	get_parent().add_child(enemy)
	
	# Difficulty scaling
	spawn_count += 1
	if spawn_count >= 5:
		difficulty += 1
		spawn_count = 0
		$SpawnTimer.wait_time = max(0.5, $SpawnTimer.wait_time - 0.2)
		
		# Safely play the level up sound ONLY if the node exists
		var level_sound = get_node_or_null("LevelUpSound")
		if level_sound:
			level_sound.play()
			
		print("Difficulty Up! Level: ", difficulty)
