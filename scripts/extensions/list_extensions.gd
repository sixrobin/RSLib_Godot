class_name ListExtensions


static func shuffle_deterministic(_list: Array, _rng: RandomNumberGenerator) -> void:
	var n: int = _list.size()
	while n > 1:
		var k: int = _rng.randi_range(0, n - 1)
		
		var a = _list[k]
		var b = _list[n - 1]
		_list[k] = b
		_list[n - 1] = a
		
		n -= 1
