class_name AudioHandler
extends Node


class SFXArgs:
	var global_position: Vector2
	var volume: float = 1.0
	var pitch_scale: float = 1.0
	var random_pitch: float = 0.0
	var attenuation: float = 0.0
	var max_distance: float = INF


const MASTER_BUS_NAME: String = "Master"
const SFX_BUS_NAME: String = "sfx"

var sfx_parent_folder: String
var sfx_bus_id: int
var sfx_muted: bool


func _init(_sfx_parent_folder: String, _sfx_muted: bool) -> void:
	sfx_parent_folder = _sfx_parent_folder
	
	AudioServer.add_bus(AudioServer.bus_count)
	sfx_bus_id = AudioServer.bus_count - 1
	AudioServer.set_bus_name(sfx_bus_id, SFX_BUS_NAME)
	AudioServer.set_bus_send(sfx_bus_id, MASTER_BUS_NAME)

	sfx_muted = _sfx_muted


func set_sfx_muted(_muted: bool) -> void:
	sfx_muted = _muted


func set_master_volume(_volume: float) -> void:
	AudioServer.set_bus_volume_linear(AudioServer.get_bus_index(MASTER_BUS_NAME), _volume)


func set_sfx_volume(_volume: float) -> void:
	AudioServer.set_bus_volume_linear(sfx_bus_id, _volume)


func sfx(_path: String, _args: SFXArgs = SFXArgs.new()) -> void:
	if sfx_muted:
		return
	
	var stream_path: String = '%s/%s' % [sfx_parent_folder, _path]
	
	var audio_player_2d: AudioStreamPlayer2D = AudioStreamPlayer2D.new()
	audio_player_2d.stream = load(stream_path)
	audio_player_2d.bus = SFX_BUS_NAME
	audio_player_2d.global_position = _args.global_position
	audio_player_2d.volume_linear = _args.volume
	audio_player_2d.pitch_scale = _args.pitch_scale + randf_range(-_args.random_pitch, _args.random_pitch)
	audio_player_2d.attenuation = _args.attenuation
	audio_player_2d.max_distance = _args.max_distance

	add_child(audio_player_2d)

	audio_player_2d.finished.connect(audio_player_2d.queue_free)
	audio_player_2d.play()
