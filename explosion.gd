extends Node3D

func _ready():
	$GPUParticles3D.emitting = true
	$BoomSound.play()
	await get_tree().create_timer(0.8).timeout
	queue_free()
