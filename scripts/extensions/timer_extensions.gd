class_name TimerExtensions

 
static func get_completion_percentage(_timer: Timer) -> float:
	return clamp((1.0 - _timer.time_left / _timer.wait_time), 0.0, 1.0)
