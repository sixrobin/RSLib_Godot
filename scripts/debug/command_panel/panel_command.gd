class_name PanelCommand


var action: Callable
var button: BaseButton

var source_instance_id: int
var label: String
var key: int


func _init(_source_instance_id: int, _label: String, _action: Callable, _key: int = -1) -> void:
	source_instance_id = _source_instance_id
	label = _label
	action = _action
	key = _key


func set_button(_button: BaseButton) -> void:
	button = _button


func execute() -> void:
	print('[RSLib] Executing command %s' % [label])
	action.call()


func on_removed() -> void:
	if button != null:
		button.queue_free()
