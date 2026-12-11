extends CharacterBody3D

const EXPLOSION = preload("res://explosion.tscn")

var speed = 3.0
var player = null
var is_dead = false
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

@onready var agent = get_node_or_null("NavigationAgent3D")

func _ready():
	add_to_group("enemies")
	player = get_tree().get_first_node_in_group("player")

func _physics_process(delta):
	if is_dead or player == null:
		return

	# 1. Apply gravity
	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		velocity.y = 0

	var direction = Vector3.ZERO
	
	# 2. Navigation Logic
	if agent and not agent.is_navigation_finished():
		var nav_pos = player.global_position
		nav_pos.y = global_position.y 
		agent.target_position = nav_pos
		
		var next_pos = agent.get_next_path_position()
		direction = (next_pos - global_position).normalized()

	# 3. Fallback
	if direction == Vector3.ZERO:
		direction = (player.global_position - global_position).normalized()
		direction.y = 0

	# 4. Move
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	move_and_slide()

	# 5. Explode when touching (1.2 is the perfect number for the boxes to touch)
	var dx = player.global_position.x - global_position.x
	var dz = player.global_position.z - global_position.z
	var flat_distance = sqrt(dx*dx + dz*dz)
	
	if flat_distance < 1.2:
		player.take_damage()
		die()

func die():
	if is_dead:
		return
	is_dead = true
	
	var current_pos = global_position
	var boom = EXPLOSION.instantiate()
	get_parent().add_child(boom)
	boom.global_position = current_pos
	queue_free()
