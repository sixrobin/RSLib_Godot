class_name InputEventExtensions


static func simplified_name(_evt: InputEvent) -> String:
	match _evt:
		InputEventKey:
			return str(DisplayServer.keyboard_get_keycode_from_physical(_evt.PhysicalKeycode))
		InputEventMouseButton:
			return str(_evt.button_index)
		InputEventMouseMotion:
			return str(_evt.button_mask)
		InputEventJoypadButton:
			return str(_evt.button_index)
		InputEventJoypadMotion:
			return str(_evt.axis)
		_:
			return _evt.as_text()


#static func localizedName(this InputEvent inputEvent) -> String:
	#// TODO: Fix Localizer that should not be accessed here as it's not part of RSLib_Godot.
	#return inputEvent switch
	#{
		#InputEventKey key                   => Localizer.TryGet($"key_{DisplayServer.KeyboardGetKeycodeFromPhysical(key.PhysicalKeycode).ToString().ToLower()}", out string result) ? result : inputEvent.SimplifiedName(),
		#InputEventMouseButton mouseButton   => Localizer.TryGet($"mouse_button_{mouseButton.ButtonIndex.ToString().ToLower()}", out string result) ? result : inputEvent.SimplifiedName(),
		#InputEventMouseMotion mouseMotion   => Localizer.TryGet($"mouse_motion_{mouseMotion.ButtonMask.ToString().ToLower()}", out string result) ? result : inputEvent.SimplifiedName(),
		#InputEventJoypadButton joypadButton => Localizer.TryGet($"joypad_button_{joypadButton.ButtonIndex.ToString().ToLower()}", out string result) ? result : inputEvent.SimplifiedName(),
		#InputEventJoypadMotion joypadMotion => Localizer.TryGet($"joypad_motion_{joypadMotion.Axis.ToString().ToLower()}", out string result) ? result : inputEvent.SimplifiedName(),
		#_                                   => inputEvent.SimplifiedName(),
	#};


static func is_left_click(_evt: InputEvent) -> bool:
	return _evt.is_pressed() && !_evt.is_echo() && _evt is InputEventMouseButton && _evt.button_index == MouseButton.MOUSE_BUTTON_LEFT


static func is_right_click(_evt: InputEvent) -> bool:
	return _evt.is_pressed() && !_evt.is_echo() && _evt is InputEventMouseButton && _evt.button_index == MouseButton.MOUSE_BUTTON_RIGHT


static func is_middle_click(_evt: InputEvent) -> bool:
	return _evt.is_pressed() && !_evt.is_echo() && _evt is InputEventMouseButton && _evt.button_index == MouseButton.MOUSE_BUTTON_MIDDLE
