class_name RoamingHorse
extends CharacterBody3D
## Kuda yang berjalan santai di sekitar tempat asalnya: melangkah ke titik acak, berhenti sambil
## melihat-lihat atau merumput, lalu berjalan lagi. Berhenti selama dialog dan adegan cerita.
##
## Ia hanya memilih tujuan yang jalannya kosong, di dalam `roam_radius` dan `roam_area`. Dengan
## `roam_radius` 0 ia tetap di tempat dan hanya merumput sesekali.
##
## Sheet-nya dibuat `tools/build_horse_sprites.py`: lima arah (kiri dicerminkan), tiap baris berisi
## berdiri, kepala setengah turun, dua frame merumput, lalu berjalan.

enum State { STAND, GRAZE, TURN, WALK }

const FRAME_STAND: int = 0
const FRAME_LOWER: int = 1
const FRAME_GRAZE: int = 2
const FRAME_WALK: int = 4
const WALK_FRAMES: int = 6
## Oktan layar (0 = kanan, searah jarum jam) -> baris sheet; oktan kiri memakai cerminannya.
const OCTANT_ROWS: Array[int] = [0, 1, 2, 1, 0, 3, 4, 3]
const MIRRORED_OCTANTS: Array[int] = [3, 4, 5]
## Sprite berdiri di atas kuku yang paling dekat ke kamera, jadi tengah badannya sedikit di belakang.
## Sebesar ini bayangannya digeser di tiap baris sheet, dalam kali panjang bayangan.
const SHADOW_SETBACK: Array[float] = [0.07, 0.22, 0.26, 0.24, 0.28]
const TURN_SECONDS: float = 0.14
const LOWER_SECONDS: float = 0.22
## Lama satu kunyahan.
const CHEW_SECONDS: float = 0.55
const SOLID_MASK: int = 1
const PATH_HEIGHT: float = 0.6
const TARGET_TRIES: int = 12
const MIN_STEP: float = 0.5
const GROUP: StringName = &"roaming_horses"

## Ikut membesar di peta yang tokohnya lebih tinggi (`character_scale` di pixel_sprites.json).
@export var follows_character_scale: bool = true

@export_group("Jelajah")
## Jarak terjauh dari tempat asalnya. 0 = tidak berpindah.
@export_range(0.0, 20.0, 0.1) var roam_radius: float = 0.0
## Batas di peta (X, Z) yang tidak pernah dilewati, mis. bagian dalam pagar. Kosong = tanpa batas.
@export var roam_area: Rect2 = Rect2()
@export_range(0.1, 4.0, 0.05) var walk_speed: float = 0.65
## Jarak tempuh satu putaran animasi jalan, supaya kukunya tidak tampak meluncur.
@export_range(0.1, 2.0, 0.01) var stride_length: float = 0.56
## Ruang kosong yang dibutuhkan badannya ke segala arah.
@export_range(0.2, 2.0, 0.01) var body_radius: float = 0.72

@export_group("Istirahat")
@export var stand_seconds: Vector2 = Vector2(1.5, 4.5)
@export var graze_seconds: Vector2 = Vector2(3.0, 8.0)
@export_range(0.0, 1.0, 0.05) var graze_chance: float = 0.55
@export var starts_grazing: bool = false

var _state: State = State.STAND
var _home: Vector3 = Vector3.ZERO
var _target: Vector3 = Vector3.ZERO
var _octant: int = 0
var _target_octant: int = 0
var _time_left: float = 0.0
## Lama di keadaan sekarang, untuk irama menurunkan dan mengangkat kepala.
var _state_time: float = 0.0
var _walked: float = 0.0
var _is_in_dialogue: bool = false
var _material: ShaderMaterial

@onready var _sprite: Sprite3D = %Sprite
@onready var _shape: CollisionShape3D = %CollisionShape
@onready var _shadow: Decal = %Shadow


func _enter_tree() -> void:
	# Sebelum `_ready()` turunannya mencatat tinggi spritenya.
	if follows_character_scale and not is_node_ready():
		fit_character_scale(self)


func _ready() -> void:
	_home = global_position
	_material = CharacterSprite3D.create_lit_material(_sprite.texture)
	_sprite.material_override = _material
	add_to_group(GROUP)
	EventBus.dialogue_started.connect(_on_event_bus_dialogue_started)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)
	if starts_grazing:
		_enter_state(State.GRAZE, graze_seconds)
	else:
		_enter_state(State.STAND, stand_seconds)
	# Supaya kuda-kuda sekandang tidak bergerak serempak.
	_time_left *= randf_range(0.2, 1.0)
	_face(_octant)


func _physics_process(delta: float) -> void:
	if _is_in_dialogue or not is_visible_in_tree():
		return
	_state_time += delta
	match _state:
		State.STAND, State.GRAZE:
			_time_left -= delta
			if _time_left <= 0.0:
				_choose_next()
		State.TURN:
			_turn()
		State.WALK:
			_walk(delta)
	_update_frame()


# --- Kegiatan ---

func _enter_state(state: State, seconds: Vector2 = Vector2.ZERO) -> void:
	_state = state
	_state_time = 0.0
	_time_left = randf_range(seconds.x, seconds.y)


func _choose_next() -> void:
	# Kepala diangkat dulu sebelum kegiatan berikutnya.
	if _state == State.GRAZE:
		_enter_state(State.STAND, stand_seconds * 0.5)
	elif _pick_target():
		var direction: Vector3 = _target - global_position
		_target_octant = CharacterSprite3D.get_octant(Vector2(direction.x, direction.z))
		_enter_state(State.TURN)
	elif randf() < graze_chance:
		_enter_state(State.GRAZE, graze_seconds)
	else:
		_enter_state(State.STAND, stand_seconds)


## Titik acak yang seluruh jalannya kosong. `false` bila sedang tidak ada.
func _pick_target() -> bool:
	if roam_radius <= 0.0:
		return false
	for attempt: int in TARGET_TRIES:
		# Akar kuadrat membuat titiknya tersebar merata di lingkaran.
		var offset: Vector2 = Vector2.from_angle(randf() * TAU) * sqrt(randf()) * roam_radius
		var point: Vector3 = Vector3(_home.x + offset.x, global_position.y, _home.z + offset.y)
		if global_position.distance_to(point) < MIN_STEP:
			continue
		if roam_area.has_area() and not roam_area.has_point(Vector2(point.x, point.z)):
			continue
		if _is_path_free(point):
			_target = point
			return true
	return false


## Lingkaran selebar badannya disapukan ke tujuan, jadi ia muat menghadap ke mana pun di sana.
func _is_path_free(point: Vector3) -> bool:
	var circle: CylinderShape3D = CylinderShape3D.new()
	circle.radius = body_radius
	circle.height = PATH_HEIGHT
	var query: PhysicsShapeQueryParameters3D = PhysicsShapeQueryParameters3D.new()
	query.shape = circle
	query.transform.origin = global_position + Vector3.UP * (PATH_HEIGHT * 0.5 + 0.1)
	query.motion = point - global_position
	query.collision_mask = SOLID_MASK
	query.exclude = [get_rid()]
	var space: PhysicsDirectSpaceState3D = get_world_3d().direct_space_state
	return is_equal_approx(space.cast_motion(query)[1], 1.0)


## Berputar lewat arah-arah di antaranya, tidak langsung berbalik.
func _turn() -> void:
	if _state_time < TURN_SECONDS:
		return
	_state_time = 0.0
	if _octant == _target_octant:
		_walked = 0.0
		_enter_state(State.WALK)
		return
	var difference: int = wrapi(_target_octant - _octant, -4, 4)
	_face(wrapi(_octant + signi(difference), 0, 8))


func _walk(delta: float) -> void:
	var step: Vector3 = (_target - global_position).limit_length(walk_speed * delta)
	# Pemain atau kuda lain bisa memotong jalannya; ia berhenti, tidak mendorong.
	var is_blocked: bool = test_move(global_transform, step) or _is_crowding(step)
	if not is_blocked:
		global_position += step
		_walked += step.length()
	if is_blocked or global_position.is_equal_approx(_target):
		if randf() < graze_chance:
			_enter_state(State.GRAZE, graze_seconds)
		else:
			_enter_state(State.STAND, stand_seconds)


## `true` bila langkah itu mendekati kuda lain sampai salah satunya tidak leluasa berputar.
func _is_crowding(step: Vector3) -> bool:
	for node: Node in get_tree().get_nodes_in_group(GROUP):
		var other: RoamingHorse = node as RoamingHorse
		if other == self or not other.is_visible_in_tree():
			continue
		var distance: float = other.global_position.distance_to(global_position + step)
		if (
				distance < body_radius + other.body_radius
				and distance < other.global_position.distance_to(global_position)):
			return true
	return false


# --- Tampilan ---

func _face(octant: int) -> void:
	_octant = octant
	_shape.rotation.y = -octant * CharacterSprite3D.OCTANT_ANGLE
	place_shadow(_shadow, octant)
	_update_frame()


## Membesarkan sprite dan bayangan hewan sebesar tokoh di peta itu; juga dipakai MountedRider.
static func fit_character_scale(animal: Node3D) -> void:
	var factor: float = PixelSpriteRules.get_character_scale(WorldMap.find_map_id(animal))
	var sprite: Sprite3D = animal.get_node(^"Sprite")
	var shadow: Decal = animal.get_node(^"Shadow")
	sprite.pixel_size *= factor
	sprite.position *= factor
	shadow.size *= Vector3(factor, 1.0, factor)


## Memutar bayangan searah badan dan meletakkannya di bawah tengah badan; juga dipakai MountedRider.
static func place_shadow(shadow: Decal, octant: int) -> void:
	shadow.rotation.y = -octant * CharacterSprite3D.OCTANT_ANGLE
	shadow.position.z = -shadow.size.x * SHADOW_SETBACK[OCTANT_ROWS[octant]]


func _update_frame() -> void:
	var column: int = FRAME_STAND
	match _state:
		State.GRAZE:
			if _state_time < LOWER_SECONDS or _time_left < LOWER_SECONDS:
				column = FRAME_LOWER
			else:
				column = FRAME_GRAZE + int(_state_time / CHEW_SECONDS) % 2
		State.WALK:
			column = FRAME_WALK + int(_walked / stride_length * WALK_FRAMES) % WALK_FRAMES
	_sprite.flip_h = MIRRORED_OCTANTS.has(_octant)
	_material.set_shader_parameter("is_mirrored", _sprite.flip_h)
	_sprite.frame_coords = Vector2i(column, OCTANT_ROWS[_octant])


## Berdiri di tempat selama dialog; setelahnya ia beristirahat sebentar sebelum berjalan lagi.
func _on_event_bus_dialogue_started(_dialogue_id: String) -> void:
	_is_in_dialogue = true
	if _state != State.GRAZE:
		_enter_state(State.STAND, stand_seconds)
	_update_frame()


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	_is_in_dialogue = false
