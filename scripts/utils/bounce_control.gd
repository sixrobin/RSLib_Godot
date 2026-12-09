class_name BounceControl
extends Control


@export_group('Motion')
@export var duration: float = 0.5
@export var strength: float = 0.2
@export var easing: Tween.TransitionType = Tween.TransitionType.TRANS_ELASTIC

@export_group('Axis')
@export var strength_x: float = 1.0
@export var strength_y: float = 1.0

@export_group('Options')
@export var smaller_y: bool = true
@export var bounce_on_ready: bool = false

var tween: Tween


func play_bounce(_duration: float = duration, _strength: float = strength, _easing: Tween.TransitionType = easing) -> void:
	pivot_offset_ratio = Vector2.ONE * 0.5
	
	if tween != null:
		tween.stop()
	
	var bounced_scale: Vector2 = Vector2(1.0 + _strength * strength_x, 1.0 + (-_strength if smaller_y else strength) * strength_y)

	tween = create_tween()
	tween.tween_method(func(_s): scale = _s, bounced_scale, Vector2.ONE, _duration) \
			.set_trans(_easing) \
			.set_ease(Tween.EASE_OUT)
	tween.tween_callback(func(): tween = null)


func _ready() -> void:
	if bounce_on_ready:
		play_bounce()
