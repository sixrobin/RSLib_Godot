class_name CommandPanel
extends Node


const WIDTH: int = 150
const HEIGHT: int = 700
const MARGIN: int = 16

var category_containers: Dictionary[String, VBoxContainer] = {}
var folded_categories: Array[String] = []
var commands: Array[PanelCommand] = []
var commands_count_per_source: Dictionary[Node, int] = {}
var canvas_layer: CanvasLayer
var buttons_container: Control
var background: ColorRect

var is_hovered: bool


func init() -> void:
	create_panel()
	
	canvas_layer.Visible = false
##if !TOOLS
	#ProcessMode = ProcessModeEnum.Disabled;
##endif


func is_visible() -> bool:
	return canvas_layer.visible


func toggle_visible() -> void:
	set_visible(!canvas_layer.visible)


func set_visible(_visible: bool) -> void:
	canvas_layer.visible = _visible
	##if !TOOLS
	#ProcessMode = _canvasLayer.Visible ? ProcessModeEnum.Inherit : ProcessModeEnum.Disabled;
	##endif


func create_panel() -> void:
	var screen_resolution: Vector2 = get_viewport().get_visible_rect().size
	
	canvas_layer = CanvasLayer.new()
	canvas_layer.layer = 1000
	add_child(canvas_layer)
	
	var control: Control = Control.new()
	control.z_index = 2 ^ 63 - 1
	canvas_layer.add_child(control)
	
	background = ColorRect.new()
	background.color = Color(0.05, 0.05, 0.05, 0.5)
	background.size = Vector2(WIDTH, HEIGHT)
	background.position = Vector2(screen_resolution.x - WIDTH - MARGIN, MARGIN)
	background.set_anchors_preset(Control.PRESET_RIGHT_WIDE)
	control.add_child(background)
	
	var scroll_container: ScrollContainer = ScrollContainer.new()
	scroll_container.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll_container.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_SHOW_ALWAYS
	scroll_container.set_anchors_preset(Control.PRESET_FULL_RECT)
	background.add_child(scroll_container)
	
	var vbox: VBoxContainer = VBoxContainer.new()
	vbox.custom_minimum_size = Vector2(WIDTH, 0)
	vbox.add_theme_constant_override('separation', 0)
	vbox.set_anchors_preset(Control.PRESET_FULL_RECT)
	scroll_container.add_child(vbox)
	buttons_container = vbox


func add(_source: Node, _category: String, _action_name: String, _action: Callable, _key: int = -1) -> void:
	var command: PanelCommand = PanelCommand.new(_source.get_instance_id(), _action_name, _action, _key)
	commands.append(command)
	
	if _category == null:
		_category = 'General'
	
	if !category_containers.has(_category):
		add_category(_category)
	
	var button: BaseButton = add_button(_category, command.label, _key)
	button.button_down.connect(command.execute)
	command.set_button(button)
	
	if commands_count_per_source.has(_source):
		commands_count_per_source[_source] += 1
	else:
		_source.tree_exited.connect(func(): on_source_tree_exited(_source))
		commands_count_per_source[_source] = 1


func remove(_command: PanelCommand) -> void:
	_command.on_removed()
	commands.erase(_command)
	
	for category in category_containers.keys():
		if !category_containers.has(category):
			continue
		
		var category_container: VBoxContainer = category_containers[category]
		
		# > 2 as label and spacing are never destroyed.
		#if category_container.get_children().Count(o => !o.IsQueuedForDeletion()) > 2)
			#continue;
		
		category_container.queue_free()
		category_containers.erase(category)


func on_source_tree_exited(_source: Node) -> void:
	var removed_commands: Array[PanelCommand] = []
	
	for command in commands:
		if command.source_instance_id == _source.get_instance_id():
			removed_commands.append(command)
	
	for command in removed_commands:
		remove(command)


func add_category(_id: String) -> VBoxContainer:
	var vbox: VBoxContainer = VBoxContainer.new()
	vbox.add_theme_constant_override('separation', 0)
	
	var label: Label = Label.new()
	label.text = _id.to_upper()
	label.self_modulate = Color.YELLOW
	label.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
	label.add_theme_font_size_override('font_size', 12)
	vbox.add_child(label)
	
	var button: Button = Button.new()
	button.focus_mode = Control.FOCUS_NONE
	button.show_behind_parent = true
	button.pressed.connect(func(): toggle_category_fold(_id))
	button.set_anchors_preset(Control.PRESET_FULL_RECT)
	label.add_child(button)
	
	var spacing: Control = Control.new()
	spacing.custom_minimum_size = Vector2(0, 12)
	vbox.add_child(spacing)
	
	category_containers[_id] = vbox
	buttons_container.add_child(vbox)
	
	toggle_category_fold(_id)
	
	return vbox


func toggle_category_fold(_id: String) ->  void:
	var container: VBoxContainer = category_containers[_id]
	
	var folded: bool = folded_categories.has(_id)
	if folded:
		folded_categories.erase(_id)
	else:
		folded_categories.append(_id)
	
	folded = !folded
	
	var children: Array[Node] = container.get_children()
	for i in children.size():
		var child: Control = children[i]
		child.visible = !folded


func add_button(_category: String, _text: String, _key: int = -1) -> BaseButton:
	var button: Button = Button.new()
	button.custom_minimum_size = Vector2(0, 16)
	button.focus_mode = Control.FOCUS_NONE
	
	var label: Label = Label.new()
	label.text = _text + ("" if _key == -1 else OS.get_keycode_string(_key as Key)) # TODO: Parsing
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override('font_size', 12)
	button.add_child(label)
	
	var category_container: VBoxContainer = category_containers[_category]
	category_container.add_child(button)
	category_container.move_child(button, category_container.get_child_count() - 2)
	
	if folded_categories.has(_category):
		button.visible = false
	
	return button


func _unhandled_key_input(_input_event: InputEvent) -> void:
	#if (!Debugger.Instance.DebugMode)
		#return;
	
	if _input_event is not InputEventKey or !_input_event.is_pressed():
		return
	
	for command in commands:
		if command.key == (_input_event as InputEventKey).keycode: # TODO: int comparison?
			command.execute()


func _process(_delta: float) -> void:
	if is_visible():
		is_hovered = background.get_global_rect().has_point(background.get_global_mouse_position())
		background.modulate.a = 1.0 if is_hovered else 0.25
	else:
		is_hovered = false
