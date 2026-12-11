extends Button

func _ready():
	pressed.connect(restart_game)

func restart_game():
	$ClickSound.play()
	await get_tree().create_timer(0.15).timeout # Wait for the click to be heard
	get_tree().paused = false
	get_tree().reload_current_scene()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
