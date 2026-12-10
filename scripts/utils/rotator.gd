class_name Rotator
extends Node2D


enum RotationMode
{
	NONE,
	CONTINUOUS,
	PENDULUM,
}


@export var mode: RotationMode = RotationMode.CONTINUOUS
@export var speed_min_max: Vector2 = Vector2(90.0, 90.0)
@export_range(0.0, 360.0) var max_pendulum_angle: float = 15.0
@export var clockwise: bool = true

var rotated_node: Node2D
var pendulum_timer: float
var init_rotation_degrees: float
var speed: float


func rotate_continuous(_delta: float) -> void:
	var rotation_speed: float = (speed if clockwise else -speed) * _delta
	rotated_node.rotation_degrees += rotation_speed


func rotate_pendulum(_delta: float) -> void:
	var rotation_speed: float = speed if clockwise else -speed
	var angle: float = max_pendulum_angle * sin(pendulum_timer * rotation_speed)
	rotated_node.rotation_degrees = angle


func _ready() -> void:
	rotated_node = get_parent() as Node2D
	if rotated_node == null:
		# TODO: Debugger.Console.Warning($"No valid {nameof(Node2D)} parent for {nameof(Rotator)}.")
		queue_free()
	
	pendulum_timer = randf() * 10.0
	init_rotation_degrees = rotation_degrees
	speed = randf_range(speed_min_max.x, speed_min_max.y)


func _process(_delta: float) -> void:
	match mode:
		RotationMode.CONTINUOUS:
			rotate_continuous(_delta)
		RotationMode.PENDULUM:
			pendulum_timer += _delta
			rotate_pendulum(_delta)
		_:
			pass # TODO: Debugger.Console.Warning($"Unhandled {nameof(Rotator)} mode {_mode}.")
