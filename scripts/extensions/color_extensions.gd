class_name ColorExtensions


static func with_r(_color: Color, _r: float) -> Color:
	_color.r = _r
	return _color


static func with_g(_color: Color, _g: float) -> Color:
	_color.g = _g
	return _color


static func with_b(_color: Color, _b: float) -> Color:
	_color.b = _b
	return _color


static func with_a(_color: Color, _a: float) -> Color:
	_color.a = _a
	return _color


static func lerp(_a: Color, _b: Color, _t: float) -> Color:
	return Color(lerp(_a.r, _b.r, _t), lerp(_a.g, _b.g, _t), lerp(_a.b, _b.b, _t), lerp(_a.a, _b.a, _t))
