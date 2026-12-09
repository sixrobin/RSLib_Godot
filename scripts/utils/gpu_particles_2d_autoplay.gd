class_name GPUParticles2DAutoplay
extends GPUParticles2D


func _ready() -> void:
	# Wait for one frame to play to ensure particles are positioned before being drawn.
	visible = false
	await get_tree().process_frame
	visible = true
	restart()
