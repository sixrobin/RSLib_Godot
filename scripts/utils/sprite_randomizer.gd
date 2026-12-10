class_name SpriteRandomizer
extends Node


@export var target: Sprite2D
@export var randomize_and_free: bool = true
@export var textures: Array[Texture2D]
@export var randomize_flip_h: bool
@export var randomize_flip_v: bool
@export var randomize_flip_scale_x: bool
@export var randomize_flip_scale_y: bool
@export var random_scale: Vector2 = Vector2.ONE
@export var random_color: Gradient
@export var random_offset_max: float

static var random_number_generator: RandomNumberGenerator

var init_values_stored: bool
var init_texture: Texture2D
var init_flip_h: bool
var init_flip_v: bool
var init_scale: Vector2
var init_color: Color
var init_offset: Vector2


static func set_random_number_generator(_rng: RandomNumberGenerator) -> void:
	random_number_generator = _rng


func store_init_values() -> void:
	init_texture = target.texture
	init_flip_h = target.flip_h
	init_flip_v = target.flip_v
	init_scale = target.scale
	init_color = target.modulate
	init_offset = target.position
	
	init_values_stored = true


func reset() -> void:
	if target == null:
		return
	
	target.texture = init_texture
	target.flip_h = init_flip_h
	target.flip_v = init_flip_v
	target.scale = init_scale
	target.modulate = init_color
	target.position = init_offset


func randomize_sprite() -> void:
	if target == null:
		return

	if !init_values_stored:
		store_init_values()
		
	var rng: RandomNumberGenerator = random_number_generator if random_number_generator != null else RandomNumberGenerator.new()
	
	if !textures.is_empty():
		target.texture = textures[rng.randi_range(0, textures.size() - 1)]

	if randomize_flip_h:
		target.flip_h = Helpers.random_bool(rng)
	if randomize_flip_v:
		target.flip_v = Helpers.random_bool(rng)

	if random_color != null:
		target.modulate = random_color.sample(rng.randf())

	target.scale *= rng.randf_range(random_scale.x, random_scale.y)
	if randomize_flip_scale_x:
		target.scale = Vector2(target.scale.x * (1.0 if Helpers.random_bool(rng) else -1.0), target.scale.y)
	if randomize_flip_scale_y:
		target.scale = Vector2(target.scale.x, target.scale.y * (1.0 if Helpers.random_bool(rng) else -1.0))
	
	target.position += Vector2.RIGHT.rotated(rng.randf() * TAU) * rng.randf() * random_offset_max


func _ready() -> void:
	randomize_sprite()
	if randomize_and_free:
		queue_free()
