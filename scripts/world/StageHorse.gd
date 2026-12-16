class_name StageHorse
extends RoamingHorse
## Kuda (atau hewan bersusunan sheet sama) yang bisa digerakkan FieldCutscene lewat `appear_at()`,
## `walk_to()`, `look_toward()`, `lower_head()`, dan `fade()`. Di luar adegan ia berkeliaran seperti
## RoamingHorse; `release()` mengembalikannya ke sana.

@export_group("Adegan")
@export var required_flag: String = ""
@export var blocked_by_flag: String = ""
## Baru tampil saat dipanggil adegan, atau bila `shown_by_flag` sudah menyala sejak peta dibuka.
@export var starts_hidden: bool = false
@export var shown_by_flag: String = ""
## Badan turun sedalam ini di tiap langkah kaki yang sakit. 0 = tidak pincang.
@export_range(0.0, 0.2, 0.005, "suffix:m") var limp_depth: float = 0.0

## Digerakkan adegan, jadi tidak berkeliaran sendiri.
var _is_directed: bool = false
var _fade_tween: Tween

@onready var _sprite_height: float = _sprite.position.y


func _ready() -> void:
	super()
	EventBus.flag_changed.connect(_on_event_bus_flag_changed)
	_is_directed = starts_hidden and (
		shown_by_flag.is_empty() or not GameState.get_flag(shown_by_flag))
	_set_present(_is_allowed() and not _is_directed)


func _physics_process(delta: float) -> void:
	if not _is_directed:
		super(delta)


## Berhenti berkeliaran dan mulai digerakkan adegan.
func take_over() -> void:
	_is_directed = true
	_sprite.position = Vector3(0.0, _sprite_height, 0.0)
	_enter_state(State.STAND)
	_update_frame()


## Berkeliaran lagi di sekitar tempat asalnya, atau di sekitar tempatnya sekarang.
func release(is_home_here: bool = false) -> void:
	if is_home_here:
		_home = global_position
	_enter_state(State.STAND, stand_seconds)
	_is_directed = false


func appear_at(point: Vector3, toward: Vector3) -> void:
	take_over()
	global_position = point
	_face(_get_octant_toward(toward))
	_set_present(true)


## Berjalan lurus ke titik di dunia; selesai saat sampai.
func walk_to(point: Vector3, speed: float) -> void:
	var goal: Vector3 = Vector3(point.x, global_position.y, point.z)
	await look_toward(goal)
	_walked = 0.0
	_enter_state(State.WALK)
	while is_inside_tree() and not global_position.is_equal_approx(goal):
		var step: Vector3 = (goal - global_position).limit_length(
			speed * get_physics_process_delta_time())
		global_position += step
		_walked += step.length()
		_sprite.position.y = _sprite_height - limp_depth * maxf(
			0.0, sin(_walked / stride_length * TAU))
		_update_frame()
		await get_tree().physics_frame
	_sprite.position.y = _sprite_height
	_enter_state(State.STAND)
	_update_frame()


## Berputar menghadap titik itu lewat arah-arah di antaranya.
func look_toward(point: Vector3) -> void:
	_target_octant = _get_octant_toward(point)
	while is_inside_tree() and _octant != _target_octant:
		_face(wrapi(_octant + signi(wrapi(_target_octant - _octant, -4, 4)), 0, 8))
		await get_tree().create_timer(TURN_SECONDS * 0.6).timeout


## Kepala setengah turun, setinggi tangan orang.
func lower_head(is_lowered: bool) -> void:
	_sprite.frame_coords.x = FRAME_LOWER if is_lowered else FRAME_STAND


## Menghilang ke dalam kabut atau asap, atau muncul darinya.
func fade(is_fading_in: bool, seconds: float) -> void:
	# Material bercahaya membuang piksel tembus pandang, jadi selama memudar dipakai material biasa.
	_sprite.material_override = null
	_sprite.alpha_cut = SpriteBase3D.ALPHA_CUT_DISABLED
	_sprite.modulate.a = 0.0 if is_fading_in else 1.0
	_set_present(true)
	_shadow.visible = is_fading_in
	if _fade_tween != null:
		_fade_tween.kill()
	_fade_tween = create_tween()
	_fade_tween.tween_property(_sprite, "modulate:a", 1.0 if is_fading_in else 0.0, seconds)
	await _fade_tween.finished
	_set_present(is_fading_in)
	_sprite.modulate.a = 1.0
	_sprite.alpha_cut = SpriteBase3D.ALPHA_CUT_DISCARD
	_sprite.material_override = _material


## Kembali ke tempat asalnya setelah `delay` detik, lalu berkeliaran di sana.
func come_back(delay: float) -> void:
	await get_tree().create_timer(delay).timeout
	if not _is_allowed():
		return
	global_position = _home
	await fade(true, 1.2)
	release()


## Titik berjarak `distance` dari `person`, di salah satu arah `angles` (derajat, 0 = kanan layar,
## searah jarum jam), yang jalannya dari sini paling jauh dari orang lain.
func find_spot_beside(person: Node3D, distance: float, angles: Array[float]) -> Vector3:
	var best: Vector3 = person.global_position
	var best_clearance: float = -1.0
	for degrees: float in angles:
		var direction: Vector2 = Vector2.from_angle(deg_to_rad(degrees)) * distance
		var point: Vector3 = person.global_position + Vector3(direction.x, 0.0, direction.y)
		var clearance: float = _get_clearance(point, person)
		if clearance > best_clearance:
			best = point
			best_clearance = clearance
	return best


func _get_clearance(point: Vector3, ignored: Node3D) -> float:
	var clearance: float = INF
	var here: Vector2 = Vector2(global_position.x, global_position.z)
	for member: Node in get_tree().get_nodes_in_group(PartyStage.CAST_GROUP):
		var other: Node3D = member as Node3D
		if other == null or other == ignored or not other.visible:
			continue
		var place: Vector2 = Vector2(other.global_position.x, other.global_position.z)
		clearance = minf(clearance, place.distance_to(
			Geometry2D.get_closest_point_to_segment(place, here, Vector2(point.x, point.z))))
	return clearance


func _get_octant_toward(point: Vector3) -> int:
	var direction: Vector3 = point - global_position
	return CharacterSprite3D.get_octant(Vector2(direction.x, direction.z))


func _is_allowed() -> bool:
	return (
		(required_flag.is_empty() or GameState.get_flag(required_flag))
		and (blocked_by_flag.is_empty() or not GameState.get_flag(blocked_by_flag)))


func _set_present(is_present: bool) -> void:
	visible = is_present
	_shadow.visible = is_present
	_shape.set_deferred(&"disabled", not is_present)


func _on_event_bus_flag_changed(flag_name: String, _value: bool) -> void:
	if flag_name == required_flag or flag_name == blocked_by_flag:
		_set_present(_is_allowed() and not (starts_hidden and _is_directed))
