class_name Helpers


static func random_bool(_rng: RandomNumberGenerator = null) -> bool:
	return randf() < 0.5 if _rng == null else _rng.randf() < 0.5


static func random_vector2() -> Vector2:
	return Vector2.RIGHT.rotated(randf() * TAU)


static func random_vector3() -> Vector3:
	# TODO: Distribution is not normal, implement a method similar to RandomVector2.
	return Vector3(randf_range(-1.0, 1.0), randf_range(-1.0, 1.0), randf_range(-1.0, 1.0))


static func random_vector4() -> Vector4:
	# TODO: Distribution is not normal, implement a method similar to RandomVector2.
	return Vector4(randf_range(-1.0, 1.0), randf_range(-1.0, 1.0), randf_range(-1.0, 1.0), randf_range(-1.0, 1.0))


static func random_color(_random_alpha: bool = false) -> Color:
	return Color(randf(), randf(), randf(), randf() if _random_alpha else 1.0)


static func format_byte_size(_bytes: int, _decimals: int = 2) -> String:
	var suffixes: Array[String] = ['bytes', 'KB', 'MB', 'GB', 'TB', 'PB']
	var counter: int = 0
	var number: float = _bytes
	
	while round(number / 1024.0) >= 1.0:
		number /= 1024.0
		counter += 1
	
	return '%.*f%s' % [_decimals, number, suffixes[counter]]
