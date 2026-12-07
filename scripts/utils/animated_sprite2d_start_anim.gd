class_name AnimatedSprite2DStartAnim
extends AnimatedSprite2D


@export var animation_name: String
@export var randomize_frame_progress: bool


func _ready() -> void:
	if !animation_name.is_empty():
		play(animation_name)
		
		if randomize_frame_progress:
			frame_progress = randf()
