class_name FocusArea
extends Node2D


@export var target: Node2D
@export var size: Vector2 = Vector2(100.0, 100.0)
@export var debug_color: Color = Color.BLUE


func focus_target() -> void:
	var half_size: Vector2 = size * 0.5
	var offset: Vector2 = target.global_position - global_position
	
	if offset.x > half_size.x:
		global_position += Vector2.RIGHT * (offset.x - half_size.x)
	elif offset.x < -half_size.x:
		global_position += Vector2.RIGHT * (offset.x + half_size.x)
	
	if (offset.y > half_size.y):
		global_position += Vector2.DOWN * (offset.y - half_size.y)
	elif (offset.y < -half_size.y):
		global_position += Vector2.DOWN * (offset.y + half_size.y)


func _ready() -> void:
	top_level = true
	global_position = target.global_position


func _process(_delta: float) -> void:
	focus_target()
	
	# TODO
	#Debugger.Drawer?.Marker(_target, _debugColor, 2f)
	#Debugger.Drawer?.Rect(this, _size, _debugColor, 2f)
