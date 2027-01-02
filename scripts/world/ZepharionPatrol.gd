class_name ZepharionPatrol
extends Node3D
## Prajurit patroli: berjalan bolak-balik atau berjaga sambil menoleh. Bila pemain masuk jarak
## pandangnya (`%SightArea`) tanpa terhalang bangunan, muncul "!" di atas kepalanya, ia berlari
## mengejar, lalu pertarungan dimulai. Jalannya dicari PatrolPath, jadi ia memutari benda, bukan menembusnya; pemain
## yang tidak bisa dicapai (mis. di seberang pagar) tidak dikejar.
##
## Dibuat PatrolSpawner dari `patrols.json`. Yang sudah dikalahkan tidak muncul lagi
## (`defeated_flag`). Setelah kabur atau kalah, patroli tidak melihat pemain selama
## `grace_seconds` supaya pemain sempat menjauh.

enum State { PATROL, ALERT, CHASE, CAUGHT }

## Jumlah ruas lengkung di ujung bidang pandang.
const SIGHT_ARC_STEPS: int = 6
const SIGHT_HEIGHT: float = 1.6
## Tinggi mata dan dada, untuk memeriksa apakah pandangannya terhalang.
const EYE_HEIGHT: float = 0.6
const BODY_HALF_WIDTH: float = 0.35
const ICON_POP_SECONDS: float = 0.14
## Jalan memutar terpanjang saat mengejar, dan jeda sebelum melirik lagi pemain yang tidak bisa dicapai.
const LONGEST_CHASE: float = 12.0
const UNREACHABLE_SECONDS: float = 0.5

var _data: Dictionary = {}
var _settings: Dictionary = {}
var _condition: Dictionary = {}
var _state: State = State.PATROL
var _is_in_dialogue: bool = false
## Sisa waktu patroli tidak bisa melihat pemain.
var _blind_left: float = 0.0
var _player: PlayerController3D
var _target: PlayerController3D

## Jalur bolak-balik. Kurang dari dua titik = berjaga di tempat.
var _waypoints: Array[Vector3] = []
var _waypoint_index: int = 1
var _waypoint_step: int = 1
## Titik yang masih harus dilewati menuju tujuan sekarang.
var _route: Array[Vector3] = []
var _facings: Array[CharacterSprite3D.Facing] = []
var _facing_index: int = 0
var _pause_left: float = 0.0
var _facing: CharacterSprite3D.Facing = CharacterSprite3D.Facing.DOWN

@onready var _sprite: CharacterSprite3D = %Sprite
@onready var _sight_area: Area3D = %SightArea
@onready var _sight_shape: CollisionShape3D = %SightShape
@onready var _near_shape: CollisionShape3D = %NearShape
@onready var _body: StaticBody3D = %Body
@onready var _alert_icon: Sprite3D = %AlertIcon


func _ready() -> void:
	_sprite.setup(DataManager.get_actor(DataManager.read_string(_data, "sprite_id", "")))
	_alert_icon.hide()
	_build_sight()
	_turn_to(_facings[0] if not _facings.is_empty() else _facing)
	_pause_left = _get_setting("pause_seconds")
	_blind_left = _get_setting(
		"grace_seconds" if SceneFlow.is_restoring_position else "entry_seconds")
	EventBus.flag_changed.connect(_on_event_bus_flag_changed)
	EventBus.dialogue_started.connect(_on_event_bus_dialogue_started)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)
	_refresh_presence()


## Panggil sebelum node masuk scene tree. `condition` = syarat kemunculan seluruh patroli kota.
func setup(
		data: Dictionary, settings: Dictionary, condition: Dictionary, player: PlayerController3D) -> void:
	_player = player
	_data = data
	_settings = settings
	_condition = condition
	if data.has("waypoints"):
		for point: Variant in DataManager.read_array(data, "waypoints"):
			_waypoints.append(DataManager.read_vector3({"point": point}, "point", Vector3.ZERO))
		position = _waypoints[0]
	else:
		position = DataManager.read_vector3(data, "position", Vector3.ZERO)
		for facing_name: String in DataManager.read_array(data, "facings"):
			_facings.append(_parse_facing(facing_name))


func _physics_process(delta: float) -> void:
	match _state:
		State.PATROL:
			if _is_in_dialogue:
				return
			_patrol(delta)
			_look_for_player(delta)
		State.CHASE:
			_chase(delta)


# --- Berjaga ---

func _patrol(delta: float) -> void:
	if _pause_left > 0.0:
		_pause_left -= delta
		return
	if _waypoints.size() < 2:
		_pause_left = _get_setting("pause_seconds")
		if not _facings.is_empty():
			_facing_index = (_facing_index + 1) % _facings.size()
			_turn_to(_facings[_facing_index])
		return
	if _route.is_empty():
		_route = _find_route(_waypoints[_waypoint_index])
	# Tanpa jalan ke titik berikutnya ia menunggu, lalu berbalik.
	if not _route.is_empty() and not _follow_route(_get_setting("walk_speed"), delta):
		return
	_sprite.show_idle(_facing)
	_pause_left = _get_setting("pause_seconds")
	_choose_next_waypoint()


func _choose_next_waypoint() -> void:
	if _waypoint_index == 0:
		_waypoint_step = 1
	elif _waypoint_index == _waypoints.size() - 1:
		_waypoint_step = -1
	_waypoint_index += _waypoint_step


func _find_route(goal: Vector3, longest: float = INF) -> Array[Vector3]:
	return PatrolPath.new(
		get_world_3d().direct_space_state, [_body.get_rid(), _player.get_rid()]).find(
		global_position, goal, longest)


## `true` setelah titik terakhirnya tercapai.
func _follow_route(speed: float, delta: float, is_running: bool = false) -> bool:
	if _walk_towards(_route[0], speed, delta, is_running):
		_route.pop_front()
	return _route.is_empty()


## `true` setelah sampai.
func _walk_towards(goal: Vector3, speed: float, delta: float, is_running: bool = false) -> bool:
	var direction: Vector3 = goal - position
	position = position.move_toward(goal, speed * delta)
	if position.is_equal_approx(goal):
		return true
	_set_facing(CharacterSprite3D.get_moving_facing(
		Vector2(direction.x, direction.z), _facing))
	_sprite.advance_walk(_facing, delta, is_running)
	return false


func _turn_to(facing: CharacterSprite3D.Facing) -> void:
	_set_facing(facing)
	_sprite.show_idle(facing)


## Bidang pandangnya dibuat menghadap +X, lalu diputar searah hadapnya.
func _set_facing(facing: CharacterSprite3D.Facing) -> void:
	_facing = facing
	_sight_area.rotation.y = -(
		CharacterSprite3D.OCTANT_TO_FACING.find(facing) * CharacterSprite3D.OCTANT_ANGLE)


func _build_sight() -> void:
	var sight_range: float = _get_setting("sight_range")
	var half_angle: float = deg_to_rad(_get_setting("sight_degrees") * 0.5)
	var points: PackedVector3Array = PackedVector3Array()
	for height: float in [0.0, SIGHT_HEIGHT]:
		points.append(Vector3(0.0, height, 0.0))
		for step: int in SIGHT_ARC_STEPS + 1:
			var angle: float = lerpf(-half_angle, half_angle, float(step) / SIGHT_ARC_STEPS)
			points.append(Vector3(cos(angle) * sight_range, height, sin(angle) * sight_range))
	var wedge: ConvexPolygonShape3D = ConvexPolygonShape3D.new()
	wedge.points = points
	_sight_shape.shape = wedge
	var circle: CylinderShape3D = CylinderShape3D.new()
	circle.radius = _get_setting("near_radius")
	circle.height = SIGHT_HEIGHT
	_near_shape.shape = circle
	_near_shape.position.y = SIGHT_HEIGHT * 0.5


# --- Mengejar ---

func _look_for_player(delta: float) -> void:
	if _blind_left > 0.0:
		_blind_left -= delta
		return
	for body: Node3D in _sight_area.get_overlapping_bodies():
		var player: PlayerController3D = body as PlayerController3D
		# Pemain yang terkunci sedang dikejar patroli lain atau dipakai adegan.
		if player == null or not player.is_controllable or not _has_clear_view(player):
			continue
		var route: Array[Vector3] = _find_route(player.global_position, LONGEST_CHASE)
		if route.is_empty():
			_blind_left = UNREACHABLE_SECONDS
			return
		_route = route
		_raise_alarm(player)
		return


## Cukup salah satu sisi badan pemain terlihat, supaya tiang lampu tidak menyembunyikannya.
func _has_clear_view(player: PlayerController3D) -> bool:
	var eye: Vector3 = global_position + Vector3.UP * EYE_HEIGHT
	var goal: Vector3 = player.global_position + Vector3.UP * EYE_HEIGHT
	var sideways: Vector3 = eye.direction_to(goal).cross(Vector3.UP) * BODY_HALF_WIDTH
	for offset: Vector3 in [Vector3.ZERO, sideways, -sideways]:
		var query: PhysicsRayQueryParameters3D = PhysicsRayQueryParameters3D.create(
			eye, goal + offset)
		query.exclude = [_body.get_rid(), player.get_rid()]
		if get_world_3d().direct_space_state.intersect_ray(query).is_empty():
			return true
	return false


func _raise_alarm(player: PlayerController3D) -> void:
	_state = State.ALERT
	_target = player
	_target.is_controllable = false
	var direction: Vector3 = player.global_position - global_position
	_turn_to(CharacterSprite3D.get_facing(Vector2(direction.x, direction.z)))
	_alert_icon.scale = Vector3.ONE * 0.2
	_alert_icon.show()
	var tween: Tween = create_tween().set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(_alert_icon, "scale", Vector3.ONE, ICON_POP_SECONDS)
	tween.tween_interval(_get_setting("alert_seconds"))
	tween.tween_callback(func() -> void: _state = State.CHASE)


func _chase(delta: float) -> void:
	# Dekat saja belum cukup: di balik sudut ia harus memutar dulu.
	var is_near: bool = global_position.distance_to(_target.global_position) <= _get_setting("catch_distance")
	if not _route.is_empty() and not (is_near and _route.size() == 1):
		if not _follow_route(_get_setting("chase_speed"), delta, true):
			return
	_state = State.CAUGHT
	_sprite.show_idle(_facing)
	var request: BattleRequest = BattleRequest.new()
	request.encounter_id = DataManager.read_string(_data, "encounter_id", "")
	request.victory_flag = DataManager.read_string(_data, "defeated_flag", "")
	EventBus.battle_requested.emit(request)


func _get_setting(key: String) -> float:
	return DataManager.read_float(_settings, key, 0.0)


func _parse_facing(facing_name: String) -> CharacterSprite3D.Facing:
	var key: String = facing_name.to_upper()
	if CharacterSprite3D.Facing.has(key):
		return CharacterSprite3D.Facing[key]
	push_warning("ZepharionPatrol: arah '%s' tidak dikenal." % facing_name)
	return CharacterSprite3D.Facing.DOWN


func _refresh_presence() -> void:
	visible = (
		GameState.is_condition_met(_condition)
		and not GameState.get_flag(DataManager.read_string(_data, "defeated_flag", "")))
	set_physics_process(visible)
	_sight_area.set_deferred(&"monitoring", visible)
	# Yang berjalan bisa ditembus pemain, jadi tidak pernah menghalangi jalan.
	var is_solid: bool = visible and _waypoints.size() < 2
	_body.set_deferred(&"collision_layer", 1 if is_solid else 0)


func _on_event_bus_flag_changed(_flag_name: String, _value: bool) -> void:
	if _state == State.PATROL:
		_refresh_presence()


func _on_event_bus_dialogue_started(_dialogue_id: String) -> void:
	_is_in_dialogue = true
	if _state == State.PATROL:
		_sprite.show_idle(_facing)


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	_is_in_dialogue = false
	_blind_left = maxf(_blind_left, _get_setting("entry_seconds"))
