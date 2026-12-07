class_name AnimationPlayerStartAnim
extends AnimationPlayer


@export var animation_name: String


func _ready() -> void:
	if !animation_name.is_empty():
		play(animation_name)
