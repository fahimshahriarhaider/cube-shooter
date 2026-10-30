extends CharacterBody3D

const EXPLOSION = preload("res://explosion.tscn")

var speed = 2.0
var player = null
var is_dead = false

func _ready():
	add_to_group("enemies")
	player = get_tree().get_first_node_in_group("player")

func _physics_process(_delta):
	if is_dead:
		return
		
	if player:
		var direction = (player.global_position - global_position).normalized()
		velocity = direction * speed
		move_and_slide()
		
		if global_position.distance_to(player.global_position) < 1.5:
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
