class_name MountedRider
extends Node3D
## Kuda berpacu beserta penunggangnya dalam satu sprite, digerakkan FieldCutscene. Tidak tampil
## sampai `appear_at()` dipanggil.
##
## Sheet-nya dibuat `tools/build_rider_sprites.py`: arahnya sama dengan RoamingHorse, kolomnya
## berdiri, kepala turun, enam frame berpacu, lalu dua frame mengangkat kaki depan.

const FRAME_STAND: int = 0
const FRAME_GALLOP: int = 2
const GALLOP_FRAMES: int = 6
const FRAME_REAR_LOW: int = 8
const FRAME_REAR_HIGH: int = 9
const REAR_STEP_SECONDS: float = 0.1
const TURN_SECONDS: float = 0.07
## Di dalam jarak ini kudanya mengerem, sampai serendah MIN_BRAKE_RATIO kecepatannya.
const BRAKE_DISTANCE: float = 1.8
const MIN_BRAKE_RATIO: float = 0.3

## Jarak tempuh satu putaran pacuan, supaya kukunya tidak tampak meluncur.
@export_range(0.5, 6.0, 0.05, "suffix:m") var stride_length: float = 2.3
## Debu sekali sembur (`StepDust.tscn`) di tiap putaran.
@export var dust_scene: PackedScene
@export var hooves_sfx: String = "sfx_hooves"
@export var neigh_sfx: String = "sfx_neigh"

var _octant: int = 0
var _material: ShaderMaterial

@onready var _sprite: Sprite3D = %Sprite
@onready var _shadow: Decal = %Shadow


func _enter_tree() -> void:
	if not is_node_ready():
		RoamingHorse.fit_character_scale(self)


func _ready() -> void:
	_material = CharacterSprite3D.create_lit_material(_sprite.texture)
	_sprite.material_override = _material
	vanish()


func appear_at(point: Vector3, toward: Vector3) -> void:
	global_position = point
	_face(_get_octant_toward(toward))
	_show_frame(FRAME_STAND)
	show()
	_shadow.show()


func vanish() -> void:
	hide()
	# Decal tidak ikut tersembunyi di semua renderer.
	_shadow.hide()


## Berpacu lurus ke titik di dunia; selesai saat sampai. `is_stopping` = mengerem lalu berdiri.
func gallop_to(point: Vector3, speed: float, is_stopping: bool = true) -> void:
	var goal: Vector3 = Vector3(point.x, global_position.y, point.z)
	await look_toward(goal)
	var travelled: float = 0.0
	var stride: int = -1
	while is_inside_tree() and not global_position.is_equal_approx(goal):
		var remaining: Vector3 = goal - global_position
		var pace: float = speed
		if is_stopping:
			pace *= clampf(remaining.length() / BRAKE_DISTANCE, MIN_BRAKE_RATIO, 1.0)
		var step: Vector3 = remaining.limit_length(pace * get_physics_process_delta_time())
		global_position += step
		travelled += step.length()
		var cycle: float = travelled / stride_length
		_show_frame(FRAME_GALLOP + int(cycle * GALLOP_FRAMES) % GALLOP_FRAMES)
		if int(cycle) != stride:
			stride = int(cycle)
			AudioManager.play_sfx(hooves_sfx)
			kick_dust(0.8)
		await get_tree().physics_frame
	if is_stopping:
		_show_frame(FRAME_STAND)


## Meringkik sambil mengangkat kaki depan selama `seconds`, lalu menapak lagi.
func rear_up(seconds: float) -> void:
	AudioManager.play_sfx(neigh_sfx)
	_show_frame(FRAME_REAR_LOW)
	await get_tree().create_timer(REAR_STEP_SECONDS).timeout
	_show_frame(FRAME_REAR_HIGH)
	await get_tree().create_timer(seconds).timeout
	_show_frame(FRAME_REAR_LOW)
	await get_tree().create_timer(REAR_STEP_SECONDS).timeout
	_show_frame(FRAME_STAND)
	kick_dust(1.0)


## Berputar menghadap titik itu lewat arah-arah di antaranya.
func look_toward(point: Vector3) -> void:
	var target: int = _get_octant_toward(point)
	while is_inside_tree() and _octant != target:
		_face(wrapi(_octant + signi(wrapi(target - _octant, -4, 4)), 0, 8))
		await get_tree().create_timer(TURN_SECONDS).timeout


func kick_dust(size: float) -> void:
	if dust_scene == null:
		return
	var dust: GPUParticles3D = dust_scene.instantiate()
	add_sibling(dust)
	# Sedikit di depan kukunya supaya tidak tertutup badannya.
	dust.global_position = global_position + Vector3(0.0, 0.08, 0.2)
	dust.scale = Vector3.ONE * size
	dust.finished.connect(dust.queue_free)
	dust.restart()


func _get_octant_toward(point: Vector3) -> int:
	var direction: Vector3 = point - global_position
	return CharacterSprite3D.get_octant(Vector2(direction.x, direction.z))


func _face(octant: int) -> void:
	_octant = octant
	RoamingHorse.place_shadow(_shadow, octant)
	_sprite.flip_h = RoamingHorse.MIRRORED_OCTANTS.has(octant)
	_material.set_shader_parameter("is_mirrored", _sprite.flip_h)
	_sprite.frame_coords.y = RoamingHorse.OCTANT_ROWS[octant]


func _show_frame(column: int) -> void:
	_sprite.frame_coords.x = column
