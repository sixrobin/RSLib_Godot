class_name ControlExtensions


const SELF_NODE_PATH: NodePath = NodePath('.')


static func disable_neighbours_focus(_control: Control) -> void:
	_control.focus_neighbor_left = SELF_NODE_PATH
	_control.focus_neighbor_right = SELF_NODE_PATH
	_control.focus_neighbor_top = SELF_NODE_PATH
	_control.focus_neighbor_bottom = SELF_NODE_PATH


static func release_if_has_focus(_control: Control) -> void:
	if _control.has_focus():
		_control.release_focus()


static func set_focus_left(_control: Control, _target: Node) -> void:
	_control.focus_neighbor_left = _control.get_path_to(_target)
	pass


static func set_focus_right(_control: Control, _target: Node) -> void:
	_control.focus_neighbor_right = _control.get_path_to(_target)


static func set_focus_top(_control: Control, _target: Node) -> void:
	_control.focus_neighbor_top = _control.get_path_to(_target)


static func set_focus_bottom(_control: Control, _target: Node) -> void:
	_control.focus_neighbor_bottom = _control.get_path_to(_target)
