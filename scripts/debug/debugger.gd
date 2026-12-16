class_name Debugger
extends Node


class Command:
	func _init(_key: Key, _action: Callable) -> void:
		key = _key
		action = _action
	
	var key: Key
	var action: Callable
	var ctrl: bool
	var alt: bool
	var shift: bool
	
	func are_secondary_keys_pressed() -> bool:
		if ctrl && !Input.is_physical_key_pressed(Key.KEY_CTRL):
			return false
		if alt && !Input.is_physical_key_pressed(Key.KEY_ALT):
			return false
		if shift && !Input.is_physical_key_pressed(Key.KEY_SHIFT):
			return false
		
		return true


const DEBUG_TOGGLE_KEY: Key = Key.KEY_F12
const MONITORING_LOG_INTERVAL: float = 30

var debug_mode: bool = true

static var instance: Debugger
static var console: Console
static var values_show: ValuesShow
# TODO: static var drawer: Drawer
static var command_panel: CommandPanel

var commands: Array[Command] = []
var keys_just_pressed: Dictionary[Key, bool] = {}

var monitoring_log_timer: float
var monitoring_log_counter: int


func _init(_debug_on: bool = true) -> void:
	name = 'RSLib_Debugger'
	debug_mode = _debug_on


func init() -> void:
	if instance != null:
		push_error('An instance of Debugger already exists, which should never happen in application flow.')
		queue_free()
		return
	
	instance = self
	
	console = Console.new()
	add_child(console)
	console.init()
	
	values_show = ValuesShow.new()
	add_child(values_show)
	values_show.init()
	
	#Drawer = new Drawer();
	#AddChild(Drawer);
	#Drawer.Init();
	
	command_panel = CommandPanel.new()
	add_child(command_panel)
	command_panel.init()
	
	var toggle_debug_mode_command: Command = Command.new(DEBUG_TOGGLE_KEY, toggle_debug_mode)
	toggle_debug_mode_command.ctrl = true
	toggle_debug_mode_command.shift = true
	commands.append(toggle_debug_mode_command)
	
	commands.append(Command.new(Key.KEY_F, toggle_screen_mode))
	commands.append(Command.new(Key.KEY_F1, values_show.toggle_visible))
	#_commands.Add(new Command(Key.F2, () => Drawer.ToggleVisible()));
	commands.append(Command.new(Key.KEY_F3, command_panel.toggle_visible))
	commands.append(Command.new(Key.KEY_F4, console.toggle_visible))


func toggle_debug_mode() -> void:
	debug_mode = !debug_mode


func toggle_screen_mode() -> void:
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED if DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN else DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)


func log_monitoring() -> void:
	monitoring_log_counter += 1
	
	var total_seconds: float = monitoring_log_counter * MONITORING_LOG_INTERVAL
	var seconds: int = floori(fmod(total_seconds, 60.0))
	var minutes: int = floori(total_seconds / 60.0)
	
	var log_text: String = 'Monitoring log #%s (%sm%ss)' % [monitoring_log_counter, minutes, seconds]
	
	log_text += 'mem:%s |' % [Helpers.format_byte_size(OS.get_static_memory_usage())]
	log_text += 'video_mem:%s |' % [Helpers.format_byte_size(int(Performance.get_monitor(Performance.RENDER_VIDEO_MEM_USED)))]
	log_text += 'obj:%s |' % [Helpers.format_byte_size(int(Performance.get_monitor(Performance.OBJECT_COUNT)))]
	log_text += 'obj_nodes:%s |' % [Helpers.format_byte_size(int(Performance.get_monitor(Performance.OBJECT_NODE_COUNT)))]
	log_text += 'orphans:%s |' % [Helpers.format_byte_size(int(Performance.get_monitor(Performance.OBJECT_ORPHAN_NODE_COUNT)))]
	
	print(log_text)


func _process(_delta: float) -> void:
	for command in commands:
		if !debug_mode && command.key != DEBUG_TOGGLE_KEY:
			continue;
		
		var key_pressed: bool = Input.is_key_pressed(command.key)
		
		if !keys_just_pressed.has(command.key):
			keys_just_pressed[command.key] = false
		
		if key_pressed && !keys_just_pressed[command.key]:
			keys_just_pressed[command.key] = true
			
			if command.are_secondary_keys_pressed():
				command.action.call()
		elif !key_pressed && keys_just_pressed[command.key]:
			keys_just_pressed[command.key] = false
	
	monitoring_log_timer += _delta
	if monitoring_log_timer > MONITORING_LOG_INTERVAL:
		log_monitoring()
		monitoring_log_timer = 0
