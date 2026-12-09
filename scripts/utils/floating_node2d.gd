class_name FloatingNode2D
extends Node2D


@export var amplitude: float = 30
@export var speed: float = 3

var moved_node: Node2D
var init_y: float
var timer: float


func  _ready() -> void:
	process_thread_group = Node.PROCESS_THREAD_GROUP_SUB_THREAD
	
	moved_node = get_parent() as Node2D
	init_y = moved_node.position.y
	timer = randf() * PI


func _process(_delta: float) -> void:
	timer += _delta * speed;

	var wave: float = sin(timer) * amplitude
	var target_position: Vector2 = Vector2(moved_node.position.x, init_y + wave)
	moved_node.call_deferred('set_position', target_position)
