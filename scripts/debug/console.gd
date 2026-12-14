class_name Console
extends Node


const MAX_ENTRIES: int = 200
const WIDTH: int = 512
const HEIGHT: int = 150
const MARGIN: int = 16

var canvas_layer: CanvasLayer
var entries_container: Control
var scroll_container: ScrollContainer


func init() -> void:
	create_panel()
	canvas_layer.visible = false
	entry("[RSLib Console]", Color.DIM_GRAY, false)


func is_visible() -> bool:
	return canvas_layer.visible


func toggle_visible() -> void:
	set_visible(!canvas_layer.visible)


func set_visible(_visible: bool) -> void:
	canvas_layer.visible = _visible
	scroll_container.scroll_vertical = int(entries_container.size.y)


func create_panel() -> void:
	var screen_resolution: Vector2 = get_viewport().get_visible_rect().size

	canvas_layer = CanvasLayer.new()
	canvas_layer.layer = 1000
	add_child(canvas_layer)
	
	var control: Control = Control.new()
	control.z_index = 2 ^ 63 - 1
	canvas_layer.add_child(control)
	
	var background: ColorRect = ColorRect.new()
	background.color = Color(0.05, 0.05, 0.05, 0.5)
	background.size = Vector2(WIDTH, HEIGHT)
	background.position = Vector2(screen_resolution.x - WIDTH - MARGIN, screen_resolution.y - HEIGHT - MARGIN)
	background.set_anchors_preset(Control.PRESET_RIGHT_WIDE)
	background.mouse_entered.connect(func(): background.color = Color(background.color, 0.95))
	background.mouse_exited.connect(func(): background.color = Color(background.color, 0.5))
	control.add_child(background)
	
	scroll_container = ScrollContainer.new()
	scroll_container.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll_container.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_SHOW_ALWAYS
	scroll_container.set_anchors_preset(Control.PRESET_FULL_RECT)
	background.add_child(scroll_container)
	
	entries_container = VBoxContainer.new()
	entries_container.add_theme_constant_override('separation', 0)
	entries_container.set_anchors_preset(Control.PRESET_FULL_RECT)
	entries_container.custom_minimum_size = Vector2(WIDTH, 0)
	scroll_container.add_child(entries_container)


func add_entry_child(_entry: Label) -> void:
	entries_container.add_child(_entry)
	
	if entries_container.get_child_count() > MAX_ENTRIES:
		entries_container.get_child(0).free()


func entry(_text, _color: Color = Color.WHITE, _engine_print: bool = true) -> void:
	var label: Label = Label.new()
	label.text = '> %s' % [_text]
	label.self_modulate = _color
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.custom_minimum_size = Vector2(WIDTH, 0)
	label.add_theme_font_size_override('font_size', 12)
	label.add_theme_constant_override('line_spacing', -4)
	call_deferred('add_entry_child', label)
	
	if _engine_print:
		print(_text)
	
	#await Task.Delay(2) # TODO
	scroll_container.set_deferred('scroll_vertical', INF)


func warning(_text) -> void:
	entry(_text, Color.YELLOW, false)
	printerr(_text)


func error(_text) -> void:
	entry(_text, Color.RED, false)
	printerr(_text)
	push_error(_text)
	
	# TODO: && Debugger.Instance.DebugMode
	if !canvas_layer.visible:
		toggle_visible()
