class_name Shake
extends Node2D


@export var intensity: float = 1.0
@export var max_distance: float = 10.0
@export var max_skew: float = 0.0


func set_intensity(_intensity: float) -> void:
	intensity = _intensity


func _process(_delta: float) -> void:
	position = Helpers.random_vector2() * randf() * max_distance * intensity
	skew = deg_to_rad(randf() * max_skew) * intensity # TODO: Allow both signs for skew.
