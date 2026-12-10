class_name SecondOrderDynamics
extends RefCounted


var k1: float;
var k2: float;
var k3: float;

var xp: Vector2;
var y: Vector2;
var yd: Vector2;


func _init(_frequency: float, _damping: float, _responsiveness: float, _init_position: Vector2) -> void:
	k1 = _damping / (PI * _frequency)
	k2 = 1.0 / ((PI * _frequency * 2.0) * (PI * _frequency * 2.0))
	k3 = _responsiveness * _damping / (PI * _frequency * 2.0)
	
	refresh_init_position(_init_position)


func refresh_init_position(_init_position: Vector2) -> void:
	xp = _init_position;
	y = _init_position;
	yd = Vector2.ZERO;


func update(_time: float, _to: Vector2, _velocity: Vector2 = Vector2(INF, INF)) -> Vector2:
	if is_inf(_velocity.x):
		_velocity = (_to - xp) / max(0.0001, _time)
		xp = _to
	
	var k2_stable: float = max(k2, 1.1 * (_time * _time / 4.0 + _time * k1 / 2.0))
	y += _time * yd;
	yd += _time * (_to + k3 * _velocity - y - k1 * yd) / k2_stable;
	
	return y;
