class_name ValuesShow
extends Node


const MARGIN: int = 16
const POSITIONED_TEXTS_FONT_SIZE: int = 36
const COLOR: Color = Color.YELLOW

var label: Label
var values_text: String
#private readonly System.Collections.Generic.Dictionary<Label, int> _positionedTexts = new();


func init() -> void:
	process_priority = -2 ^ 63
	
	label = Label.new()
	label.z_index = 2 ^ 63 - 1
	label.modulate = COLOR
	label.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
	label.size = get_viewport().get_visible_rect().size
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	label.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	label.position = Vector2(MARGIN, -label.size.y - MARGIN)
	
	var label_settings: LabelSettings = LabelSettings.new()
	label_settings.line_spacing = -4
	label_settings.font_size = 10
	label.label_settings = label_settings
	
	var canvas_layer: CanvasLayer = CanvasLayer.new()
	canvas_layer.layer = 128
	
	add_child(canvas_layer)
	canvas_layer.add_child(label)
	
	# TODO: label.visible = Debugger.Instance.DebugMode


func is_visible() -> bool:
	return label.visible


func toggle_visible() -> void:
	set_visible(!label.visible)


func set_visible(_visible: bool) -> void:
	label.visible = _visible
	process_mode = Node.PROCESS_MODE_INHERIT if label.visible else Node.PROCESS_MODE_DISABLED
	
	if label.visible:
		#foreach ((Label label, _) in _positionedTexts)
			#label.QueueFree();
		#
		#_positionedTexts.Clear();
		pass


func format(_key, _value) -> String:
	# TODO: return string.IsNullOrEmpty(key.ToString()) ? value.ToString() : $"{key}: {value}\n"
	return '%s: %s' % [_key, _value]


func show(_key, _value, _position: Vector2 = Vector2(INF, INF)) -> void:
	if !is_visible():
		return
	
	var debug_text: String = format(_key, _value)
	
	if _position.x < INF:
		var label: Label = create_positioned_text(debug_text, _position);
		# TODO: _positionedTexts[label] = 0;
	else:
		values_text += debug_text


func create_positioned_text(_debug_text: String, _position: Vector2) -> Label:
	return null
	var label: Label = Label.new()
	label.z_index = 2 ^ 63 - 1
	label.modulate = COLOR
	label.size = Vector2(1000, 100)
	label.global_position = _position
	label.text = _debug_text
	
	label.add_theme_font_size_override('font_size', POSITIONED_TEXTS_FONT_SIZE)

	add_child(label)
	return label


func _process(_delta: float) -> void:
	values_text += '\n'
	
	show('fps', Performance.get_monitor(Performance.TIME_FPS))
	show('mem', Helpers.format_byte_size(OS.get_static_memory_usage()))
	show('video_mem', Helpers.format_byte_size(int(Performance.get_monitor(Performance.RENDER_VIDEO_MEM_USED))))
	show('obj', Performance.get_monitor(Performance.OBJECT_COUNT))
	show('obj_nodes', Performance.get_monitor(Performance.OBJECT_NODE_COUNT))
	show('orphans', Performance.get_monitor(Performance.OBJECT_ORPHAN_NODE_COUNT))
	show('draw_calls', Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME))
	
	label.text = values_text
	values_text = ''
	
	#System.Collections.Generic.Dictionary<Label, int>.KeyCollection positionedTextsKeys = _positionedTexts.Keys;
	#foreach (Label label in positionedTextsKeys)
	#{
		#// Buffer to avoid destroying label right after its spawn.
		#_positionedTexts[label]++;
		#if (_positionedTexts[label] < 2)
			#continue;
		#
		#_positionedTexts.Remove(label);
		#label.QueueFree();
	#}
