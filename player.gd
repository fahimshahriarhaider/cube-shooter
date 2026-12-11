extends CharacterBody3D

@export var walk_speed = 5.0
@export var sprint_speed = 8.0
@export var mouse_sensitivity = 0.002
@export var jump_velocity = 4.5

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")
var score = 0
var health = 3

var shake_amount = 0.0
var default_cam_pos = Vector3.ZERO

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	add_to_group("player")
	$Camera3D/RayCast3D.add_exception(self)
	
	default_cam_pos = $Camera3D.position
	
	var high_score = 0
	if FileAccess.file_exists("user://highscore.save"):
		var f = FileAccess.open("user://highscore.save", FileAccess.READ)
		if f:
			high_score = f.get_var()
			f.close()
	var label = get_tree().current_scene.find_child("LiveHighScoreLabel", true, false)
	if label:
		label.text = "High Score: " + str(high_score)

func _process(delta):
	# Camera Shake
	if shake_amount > 0.0:
		$Camera3D.position = default_cam_pos + Vector3(
			randf_range(-shake_amount, shake_amount),
			randf_range(-shake_amount, shake_amount),
			0
		)
		shake_amount = move_toward(shake_amount, 0.0, delta * 2.0)
	else:
		$Camera3D.position = default_cam_pos

func _unhandled_input(event):
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * mouse_sensitivity)
		$Camera3D.rotate_x(-event.relative.y * mouse_sensitivity)
		$Camera3D.rotation.x = clamp($Camera3D.rotation.x, -1.5, 1.5)
	
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:
			shoot()

func _physics_process(delta):
	if not is_on_floor():
		velocity.y -= gravity * delta
	
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_velocity
	
	# Sprint Logic
	var current_speed = walk_speed
	if Input.is_action_pressed("sprint"):
		current_speed = sprint_speed
	
	var input_dir = Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if direction:
		velocity.x = direction.x * current_speed
		velocity.z = direction.z * current_speed
	else:
		velocity.x = move_toward(velocity.x, 0, current_speed)
		velocity.z = move_toward(velocity.z, 0, current_speed)
		
	# --- SAFETY NET: If you glitch through the floor, teleport back to the center ---
	if global_position.y < -5.0:
		global_position = Vector3(0, 2, 0)
		velocity = Vector3.ZERO
	# -------------------------------------------------------------------------------
	
	move_and_slide()

func shoot():
	$ShootSound.pitch_scale = randf_range(0.9, 1.1)
	$ShootSound.play()
	shake_amount = 0.05

	var flash = get_node_or_null("Camera3D/Gun/MuzzleFlash")
	if flash:
		flash.visible = true

	var crosshair = get_tree().current_scene.find_child("Crosshair", true, false)

	$Camera3D/RayCast3D.force_raycast_update()
	if $Camera3D/RayCast3D.is_colliding():
		var target = $Camera3D/RayCast3D.get_collider()
		
		if target.is_in_group("enemies"):
			target.die()
			score += 1
			
			var label = get_tree().current_scene.find_child("ScoreLabel", true, false)
			if label:
				label.text = "Score: " + str(score)
				
			if crosshair:
				crosshair.modulate = Color(1, 0, 0)
		else:
			if crosshair:
				crosshair.modulate = Color(0.7, 0.7, 0.7)
	else:
		if crosshair:
			crosshair.modulate = Color(1, 1, 1)

	await get_tree().create_timer(0.05).timeout
	if flash:
		flash.visible = false
	if crosshair:
		crosshair.modulate = Color(1, 1, 1)

func take_damage():
	$HurtSound.play()
	shake_amount = 0.3
	
	var flash_ui = get_tree().current_scene.find_child("DamageFlash", true, false)
	if flash_ui:
		flash_ui.modulate.a = 0.5
		var tween = create_tween()
		tween.tween_property(flash_ui, "modulate:a", 0.0, 0.5)

	health -= 1
	var label = get_tree().current_scene.find_child("HealthLabel", true, false)
	if label:
		label.text = "Health: " + str(health)
		
	if health <= 0:
		end_game()

func end_game():
	$GameOverSound.play()
	
	var flash_ui = get_tree().current_scene.find_child("DamageFlash", true, false)
	if flash_ui:
		flash_ui.modulate.a = 0.0
	
	var high_score = 0
	if FileAccess.file_exists("user://highscore.save"):
		var f = FileAccess.open("user://highscore.save", FileAccess.READ)
		if f:
			high_score = f.get_var()
			f.close()
	if score > high_score:
		var f2 = FileAccess.open("user://highscore.save", FileAccess.WRITE)
		if f2:
			f2.store_var(score)
			f2.close()
	
	var game_over_label = get_tree().current_scene.find_child("GameOverLabel", true, false)
	if game_over_label:
		game_over_label.visible = true
	var restart_button = get_tree().current_scene.find_child("RestartButton", true, false)
	if restart_button:
		restart_button.visible = true
	var menu_button = get_tree().current_scene.find_child("MainMenuButton", true, false)
	if menu_button:
		menu_button.visible = true
		
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	get_tree().paused = true
