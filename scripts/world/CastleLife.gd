class_name CastleLife
extends Node
## Membuat penghuni markas menjalani kesehariannya: menghampiri meja, rak, atau boneka latihan di
## dekat posnya, mengobrol berpasangan, dan melihat sekeliling, bukan berdiri diam menghadap kamera.
##
## Ada di semua peta lewat `FieldBase.tscn`, tetapi hanya berjalan di peta yang tercantum di
## `activities` pada `castle.json`. Penjaga toko, penginapan, dan bengkel tetap di posnya dan hanya
## bernapas. Semua berhenti selama dialog, dan yang sedang didekati pemain menunggu diajak bicara.
##
## Tiap orang hanya memakai titik yang bisa dicapai lurus dari posnya, jadi ia tidak pernah keluar
## dari ruangannya, menembus benda, atau berdiri di depan pintu dan tangga.

const SLASH_SCENE: String = "res://scenes/battle/effects/WeaponSlash.tscn"
const PROJECTILE_SCENE: String = "res://scenes/battle/effects/WeaponProjectile.tscn"
const PROP_FOLDER: String = "/props/"

## Jarak antar titik yang dicoba di sekitar pos.
const CELL: float = 0.4
const BODY_RADIUS: float = 0.27
const PATH_RADIUS: float = 0.2
const CHEST_HEIGHT: float = 0.42
const FLOOR_SAMPLE: float = 0.25
const FLOOR_TOLERANCE: float = 0.12
## Sejauh ini benda masih dianggap tepat di depannya.
const PROP_REACH: float = 0.8
## Celah yang lebih sempit dari dua kali ini tidak ditempati, supaya pemain tetap bisa lewat.
const SIDE_ROOM: float = 0.85
const DOOR_ROOM: float = 1.2
const SPAWN_ROOM: float = 1.0
const PERSON_ROOM: float = 0.95
const CROSSING_ROOM: float = 0.5
const CHAT_NEAREST: float = 0.8
const CHAT_FARTHEST: float = 1.4
const PLAYER_ROOM: float = 0.65
const SHOOT_NEAREST: float = 1.6
const SHOOT_FARTHEST: float = 7.0
const SHOOT_ASIDE: float = 0.3
const HAND_HEIGHT: float = 0.5
const RESUME_SECONDS: float = 1.0

enum Mode { REST, WALK }


## Keseharian satu orang.
class Routine:
	var npc: NPCInteractable
	var home: Vector3
	var home_facing: CharacterSprite3D.Facing
	## Kegiatan dan bobotnya, mis. {"work": 3, "chat": 2}.
	var weights: Dictionary = {}
	## Penjaga toko: tidak pernah menoleh atau berpindah.
	var is_keeper: bool = false
	## Tetap di tempat, tetapi menoleh dan mengobrol.
	var is_steady: bool = false
	## Gambar belakangnya belum digambar, jadi tidak pernah membelakangi kamera.
	var is_forward_only: bool = false
	## Obrolannya diganti latihan tanding bila lawannya juga petarung yang berlatih.
	var can_spar: bool = false
	var has_spots: bool = false
	## Titik bebas: `place`, `facing`, dan `act` ("" = sekadar tempat berdiri).
	var spots: Array[Dictionary] = []
	var mode: Mode = Mode.REST
	var path: Array[Vector3] = []
	var spot: Dictionary = {}
	var act: String = ""
	var partner: Routine
	var is_chat_leader: bool = false
	var time_left: float = 0.0
	var gesture_left: float = 0.0
	var is_shown: bool = false
	var was_engaged: bool = false


@export var player: PlayerController3D
## Orang yang lebih jauh dari pemain tidak terlihat, jadi tidak perlu digerakkan.
@export var active_distance: float = 17.0

var _settings: Dictionary = {}
var _gestures: Dictionary = {}
var _routines: Array[Routine] = []
var _bodies: Array[RID] = []
## Kotak pintu dan tangga di dunia, serta titik datang pemain, yang tidak boleh ditempati.
var _door_boxes: Array[AABB] = []
var _spawns: Array[Vector3] = []
var _targets: Array[Vector3] = []
## Benda tanpa scene sendiri di peta ini (altar, meja panjang): `act`, `position`, dan `reach`.
var _points: Array = []
var _styles: Dictionary[String, WeaponStyle] = {}


func _ready() -> void:
	set_process(false)
	_settings = DataManager.read_dict(DataManager.get_entry(CastleRules.TABLE, "activities"), "settings")
	_gestures = DataManager.get_entry("field_text", "gestures")
	var map: WorldMap = owner as WorldMap
	var maps: Array = DataManager.read_array(
		DataManager.get_entry(CastleRules.TABLE, "activities"), "maps")
	if map == null or not maps.has(map.map_id):
		return
	EventBus.dialogue_started.connect(_on_event_bus_dialogue_started)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)
	# Tunggu semua penghuni dipasang dan tabrakannya terdaftar.
	await get_tree().physics_frame
	await get_tree().physics_frame
	_gather(map)
	set_process(true)


func _process(delta: float) -> void:
	var may_search: bool = true
	for routine: Routine in _routines:
		if not is_instance_valid(routine.npc):
			continue
		if not routine.npc.is_visible_in_tree():
			if routine.is_shown:
				_send_home(routine)
			continue
		if not routine.is_shown:
			routine.is_shown = true
			routine.npc.get_sprite().begin_conversation(_gestures)
			routine.time_left = randf_range(0.2, 3.0)
		if (
				routine.is_keeper
				or routine.npc.global_position.distance_to(player.global_position) > active_distance):
			continue
		if not routine.has_spots:
			# Paling banyak satu orang tiap frame, supaya peta tidak tersendat saat dimuat.
			if may_search:
				may_search = false
				_find_spots(routine)
			continue
		_live(routine, delta)


## Dipakai pemeriksaan di `tools/audit_castle_life.gd`.
func get_routines() -> Array[Routine]:
	return _routines


func _live(routine: Routine, delta: float) -> void:
	var npc: NPCInteractable = routine.npc
	if npc.is_engaged():
		if not routine.was_engaged and routine.mode == Mode.WALK:
			npc.look(npc.facing)
		routine.was_engaged = true
		return
	if routine.was_engaged:
		routine.was_engaged = false
		routine.time_left = maxf(routine.time_left, RESUME_SECONDS)
		if routine.mode == Mode.REST:
			npc.settle(npc.facing)
	if routine.mode == Mode.WALK:
		_walk(routine, delta)
		return
	_restore_body(npc)
	routine.gesture_left -= delta
	if routine.gesture_left <= 0.0:
		_gesture(routine)
	routine.time_left -= delta
	if routine.time_left <= 0.0:
		_choose(routine)


func _walk(routine: Routine, delta: float) -> void:
	var npc: NPCInteractable = routine.npc
	var goal: Vector3 = routine.path[0]
	var direction: Vector3 = goal - npc.global_position
	npc.global_position = npc.global_position.move_toward(goal, _read("walk_speed") * delta)
	if not npc.global_position.is_equal_approx(goal):
		npc.facing = CharacterSprite3D.get_moving_facing(
			Vector2(direction.x, direction.z), npc.facing)
		npc.get_sprite().advance_walk(npc.facing, delta)
		return
	routine.path.pop_front()
	if routine.path.is_empty():
		_arrive(routine)


func _arrive(routine: Routine) -> void:
	routine.mode = Mode.REST
	if routine.partner != null:
		_face_each_other(routine)
		return
	_turn(routine, routine.spot["facing"])
	routine.time_left = _pick("stay_seconds")
	routine.gesture_left = randf_range(0.4, 1.0)


func _choose(routine: Routine) -> void:
	_leave_partner(routine)
	routine.act = ""
	var weights: Dictionary = routine.weights
	var total: float = 0.0
	for weight: Variant in weights.values():
		total += float(weight)
	var roll: float = randf() * total
	for activity: String in weights:
		roll -= float(weights[activity])
		if roll > 0.0:
			continue
		var has_started: bool = false
		match activity:
			"work":
				has_started = _start_walk(routine, true) or _start_walk(routine, false)
			"chat":
				has_started = _start_chat(routine)
			"stroll":
				has_started = _start_walk(routine, false)
		if has_started:
			return
		break
	_look_around(routine)


## Menoleh ke arah lain tanpa berpindah.
func _look_around(routine: Routine) -> void:
	var turn: int = [-2, -1, 1, 2].pick_random()
	_turn(routine, posmod(
		int(routine.home_facing) + turn, CharacterSprite3D.DIRECTION_ROWS) as CharacterSprite3D.Facing)
	routine.time_left = _pick("look_seconds")


## `is_work` = hanya titik di depan benda yang bisa dikerjakan.
func _start_walk(routine: Routine, is_work: bool) -> bool:
	if routine.is_steady:
		return false
	var choices: Array[Dictionary] = routine.spots.filter(
		func(spot: Dictionary) -> bool: return (spot["act"] as String).is_empty() != is_work)
	choices.shuffle()
	for spot: Dictionary in choices.slice(0, 6):
		if _go_to(routine, spot["place"]):
			routine.spot = spot
			routine.act = spot["act"]
			return true
	return false


func _start_chat(routine: Routine) -> bool:
	var friends: Array[Routine] = _routines.filter(func(other: Routine) -> bool:
		return (
			other != routine and is_instance_valid(other.npc) and other.is_shown and other.has_spots
			and not other.is_keeper and other.partner == null and other.mode == Mode.REST
			and not other.npc.is_engaged()
			and other.npc.global_position.distance_to(routine.npc.global_position)
				< _read("chat_distance")))
	friends.shuffle()
	for friend: Routine in friends:
		var there: Vector3 = friend.npc.global_position
		if _is_talking_range(routine.npc.global_position, there) and _is_open(
				routine.npc.global_position, there):
			_join(routine, friend)
			_face_each_other(routine)
			return true
		if routine.is_steady:
			continue
		var choices: Array[Dictionary] = routine.spots.filter(func(spot: Dictionary) -> bool:
			return _is_talking_range(spot["place"], there) and _is_open(spot["place"], there))
		choices.shuffle()
		for spot: Dictionary in choices.slice(0, 4):
			if _go_to(routine, spot["place"], friend):
				routine.spot = spot
				_join(routine, friend)
				return true
	return false


func _join(routine: Routine, friend: Routine) -> void:
	routine.partner = friend
	routine.is_chat_leader = true
	friend.partner = routine
	friend.is_chat_leader = false
	friend.act = ""
	# Yang memulai yang menentukan kapan obrolannya selesai.
	friend.time_left = 60.0


func _face_each_other(routine: Routine) -> void:
	var friend: Routine = routine.partner
	var direction: Vector3 = friend.npc.global_position - routine.npc.global_position
	var flat: Vector2 = Vector2(direction.x, direction.z)
	_turn(routine, CharacterSprite3D.get_facing(flat))
	_turn(friend, CharacterSprite3D.get_facing(-flat))
	routine.time_left = _pick("chat_seconds")
	friend.time_left = routine.time_left + 2.0
	routine.gesture_left = 0.3
	friend.gesture_left = 1.4


func _leave_partner(routine: Routine) -> void:
	var friend: Routine = routine.partner
	if friend == null:
		return
	routine.partner = null
	friend.partner = null
	friend.time_left = randf_range(1.0, 3.0)


func _gesture(routine: Routine) -> void:
	var key: String = routine.act
	if routine.partner != null:
		key = "spar" if routine.can_spar and routine.partner.can_spar else "chat"
	var acts: Dictionary = DataManager.read_dict(_settings, "acts")
	var act: Dictionary = DataManager.read_dict(acts, key if acts.has(key) else "idle")
	var limits: Array = DataManager.read_array(act, "pause")
	routine.gesture_left = randf_range(float(limits[0]), float(limits[1]))
	var moves: Dictionary = DataManager.read_dict(_gestures, "moves")
	routine.npc.get_sprite().play_gesture(
		DataManager.read_dict(moves, str(DataManager.read_array(act, "moves").pick_random())))
	if key == "strike":
		_strike(routine, routine.spot["target"])
	elif key == "spar" and routine.mode == Mode.REST and routine.partner.mode == Mode.REST:
		_strike(routine, routine.partner.npc.global_position)
	elif key == "shoot":
		_shoot(routine)


## Tebasan ke boneka latihan atau lawan tanding. Warga dan prajurit biasa memakai gaya senjata bawaan.
func _strike(routine: Routine, goal: Vector3) -> void:
	var style: WeaponStyle = _get_style(routine.npc.npc_id, false)
	WeaponSlash.strike(
		load(SLASH_SCENE), self, goal + Vector3.UP * HAND_HEIGHT, style,
		goal - routine.npc.global_position, randf() < 0.5)
	# Kilat cahayanya dibuat untuk arena dan memutihkan wajah di ruangan sekecil ini.
	for light: Node in get_child(-1).find_children("*", "Light3D", true, false):
		(light as Light3D).light_cull_mask = 0


func _shoot(routine: Routine) -> void:
	var style: WeaponStyle = _get_style(routine.npc.npc_id, true)
	WeaponProjectile.launch(
		load(PROJECTILE_SCENE), self, routine.npc.global_position + Vector3.UP * HAND_HEIGHT,
		(routine.spot["target"] as Vector3) + Vector3.UP * HAND_HEIGHT, style)


## Gaya senjata orang itu sendiri bila jenisnya cocok, selain itu `default_styles`.
func _get_style(npc_id: String, is_projectile: bool) -> WeaponStyle:
	var key: String = npc_id + ("/shoot" if is_projectile else "/strike")
	if _styles.has(key):
		return _styles[key]
	var style: WeaponStyle
	if DataManager.has_entry("characters", npc_id):
		style = WeaponStyle.load_for(
			DataManager.read_dict(DataManager.get_character(npc_id), "weapon"))
	if style == null or style.is_projectile != is_projectile:
		var defaults: Dictionary = DataManager.read_dict(_settings, "default_styles")
		style = WeaponStyle.load_for({
			"attack_style": DataManager.read_string(
				defaults, "shoot" if is_projectile else "strike", "")})
	_styles[key] = style
	return style


func _turn(routine: Routine, facing: CharacterSprite3D.Facing) -> void:
	if routine.is_forward_only:
		match facing:
			CharacterSprite3D.Facing.UP_LEFT:
				facing = CharacterSprite3D.Facing.LEFT
			CharacterSprite3D.Facing.UP_RIGHT:
				facing = CharacterSprite3D.Facing.RIGHT
			CharacterSprite3D.Facing.UP:
				facing = CharacterSprite3D.Facing.DOWN
	routine.npc.settle(facing)


## Mulai berjalan ke `place`, lurus atau lewat posnya. `false` bila tempat atau jalannya terhalang.
func _go_to(routine: Routine, place: Vector3, friend: Routine = null) -> bool:
	var here: Vector3 = routine.npc.global_position
	if place.distance_to(player.global_position) < PERSON_ROOM or here.distance_to(place) < 0.3:
		return false
	var path: Array[Vector3] = [place]
	if not _is_open(here, place):
		path = [routine.home, place]
	for other: Routine in _routines:
		if other == routine or not is_instance_valid(other.npc) or not other.is_shown:
			continue
		var there: Vector3 = other.npc.global_position
		var goal: Vector3 = other.path.back() if other.mode == Mode.WALK else there
		if other != friend and place.distance_to(goal) < PERSON_ROOM:
			return false
		var from: Vector3 = here
		for point: Vector3 in path:
			if Geometry3D.get_closest_point_to_segment(there, from, point).distance_to(there) < (
					CROSSING_ROOM):
				return false
			from = point
	routine.path = path
	routine.mode = Mode.WALK
	# Pemain bisa menembus orang yang berjalan, jadi jalannya tidak pernah terhalang.
	_get_body(routine.npc).collision_layer = 0
	return true


## Badannya padat lagi setelah pemain tidak berdiri di tempat yang sama.
func _restore_body(npc: NPCInteractable) -> void:
	var body: StaticBody3D = _get_body(npc)
	if (
			body.collision_layer == 0
			and npc.global_position.distance_to(player.global_position) > PLAYER_ROOM):
		body.collision_layer = PartyStage.SOLID_MASK


func _get_body(npc: NPCInteractable) -> StaticBody3D:
	return npc.get_node(^"%Body")


## Yang menghilang karena cerita muncul lagi di posnya.
func _send_home(routine: Routine) -> void:
	_leave_partner(routine)
	routine.is_shown = false
	routine.mode = Mode.REST
	routine.path.clear()
	routine.act = ""
	routine.npc.get_sprite().end_conversation()
	if routine.is_keeper:
		return
	routine.npc.global_position = routine.home
	routine.npc.settle(routine.home_facing)
	_get_body(routine.npc).collision_layer = PartyStage.SOLID_MASK


func _gather(map: WorldMap) -> void:
	for node: Node in map.find_children("*", "Area3D", true, false):
		if node is MapExit or node is DoorPortal3D:
			for shape: Node in node.find_children("*", "CollisionShape3D", true, false):
				_door_boxes.append(_get_box(shape as CollisionShape3D))
		elif node is Interactable and not (
				node is NPCInteractable and not (node as NPCInteractable).npc_id.is_empty()):
			var place: Vector3 = (node as Node3D).global_position
			_door_boxes.append(AABB(place, Vector3.ZERO))
	var entry: Dictionary = DataManager.get_entry("maps", map.map_id)
	if entry.has("spawns"):
		var spawns: Dictionary = DataManager.read_dict(entry, "spawns")
		for spawn_id: String in spawns:
			_spawns.append(DataManager.read_vector3(spawns, spawn_id, Vector3.ZERO))
	var points: Dictionary = DataManager.read_dict(
		DataManager.get_entry(CastleRules.TABLE, "activities"), "points")
	if points.has(map.map_id):
		_points = DataManager.read_array(points, map.map_id)
	var target_name: String = DataManager.read_string(_settings, "shoot_prop", "")
	for node: Node in map.find_children("*", "StaticBody3D", true, false):
		if node.scene_file_path.get_file().get_basename() == target_name:
			_targets.append((node as Node3D).global_position)
	for member: Node in get_tree().get_nodes_in_group(PartyStage.CAST_GROUP):
		var npc: NPCInteractable = member as NPCInteractable
		if npc == null or npc.npc_id.is_empty() or not map.is_ancestor_of(npc):
			continue
		_bodies.append(_get_body(npc).get_rid())
		if npc.can_have_routine():
			_routines.append(_create_routine(npc))
	_bodies.append(player.get_rid())


func _create_routine(npc: NPCInteractable) -> Routine:
	var activities: Dictionary = DataManager.get_entry(CastleRules.TABLE, "activities")
	var routine: Routine = Routine.new()
	routine.npc = npc
	routine.home = npc.global_position
	routine.home_facing = npc.facing
	var post: String = CastleRules.get_post(npc.npc_id) if npc is CastleResidentNPC else ""
	routine.is_keeper = npc is FacilityNPC or (
		npc is CastleResidentNPC and not npc is CastleRoamerNPC
		and (CastleRules.is_service(post) or CastleRules.get_facility(post).has("shop")))
	routine.is_forward_only = DataManager.read_array(activities, "forward_only").has(npc.npc_id)
	# Pemeran cerita yang ditata di scene tetap di titiknya, supaya adegannya tidak berubah.
	routine.is_steady = (
		routine.is_forward_only or npc.owner == owner
		or DataManager.read_array(activities, "steady").has(npc.npc_id))
	var kinds: Dictionary = DataManager.read_dict(activities, "kinds")
	var posts: Dictionary = DataManager.read_dict(activities, "posts")
	var kind: String = str(posts.get(npc.npc_id, posts.get(post, "default")))
	routine.weights = DataManager.read_dict(kinds, kind)
	routine.can_spar = post == DataManager.read_string(_settings, "spar_post", "")
	if not routine.is_keeper:
		npc.has_routine = true
	return routine


func _find_spots(routine: Routine) -> void:
	routine.has_spots = true
	if routine.is_steady:
		return
	var reach: float = _read("reach")
	var span: int = ceili(reach / CELL)
	for x: int in range(-span, span + 1):
		for z: int in range(-span, span + 1):
			var offset: Vector3 = Vector3(x * CELL, 0.0, z * CELL)
			var place: Vector3 = routine.home + offset
			if offset.length() > reach or not _is_allowed(place):
				continue
			if offset.is_zero_approx() or (_is_empty(place) and _is_open(routine.home, place)):
				routine.spots.append(_describe(routine, place))


## Titik beserta kegiatan yang bisa dilakukan di sana.
func _describe(routine: Routine, place: Vector3) -> Dictionary:
	if routine.weights.has("work"):
		for target: Vector3 in _targets:
			var distance: float = place.z - target.z
			if (
					absf(place.x - target.x) < SHOOT_ASIDE
					and distance > SHOOT_NEAREST and distance < SHOOT_FARTHEST):
				return {
					"place": place, "facing": CharacterSprite3D.Facing.UP, "act": "shoot",
					"target": target}
		for point: Dictionary in _points:
			var goal: Vector3 = DataManager.read_vector3(point, "position", Vector3.ZERO)
			var gap: Vector3 = goal - place
			if gap.length() < DataManager.read_float(point, "reach", 1.0):
				return {
					"place": place, "facing": CharacterSprite3D.get_facing(Vector2(gap.x, gap.z)),
					"act": DataManager.read_string(point, "act", ""), "target": goal}
		var props: Dictionary = DataManager.read_dict(_settings, "props")
		for side: Vector3 in [Vector3.FORWARD, Vector3.LEFT, Vector3.RIGHT, Vector3.BACK]:
			var hit: Dictionary = _cast(place, side * PROP_REACH)
			if hit.is_empty():
				continue
			var thing: Node3D = _get_prop(hit["collider"])
			var act: String = "" if thing == null else str(
				props.get(thing.scene_file_path.get_file().get_basename(), ""))
			if act.is_empty() or act == "shoot":
				continue
			return {
				"place": place, "facing": CharacterSprite3D.get_facing(Vector2(side.x, side.z)),
				"act": act, "target": thing.global_position}
	var facing: CharacterSprite3D.Facing = [
		CharacterSprite3D.Facing.DOWN_LEFT, CharacterSprite3D.Facing.LEFT,
		CharacterSprite3D.Facing.DOWN_RIGHT, CharacterSprite3D.Facing.RIGHT].pick_random()
	return {"place": place, "facing": facing, "act": ""}


## Benda (scene di `props/`) pemilik tabrakan itu; `null` untuk dinding dan lantai peta.
func _get_prop(node: Node) -> Node3D:
	while node != null and node != owner:
		if node.scene_file_path.contains(PROP_FOLDER):
			return node as Node3D
		node = node.get_parent()
	return null


func _is_allowed(place: Vector3) -> bool:
	for box: AABB in _door_boxes:
		var nearest: Vector3 = place.clamp(box.position, box.end)
		if Vector2(place.x - nearest.x, place.z - nearest.z).length() < DOOR_ROOM:
			return false
	for spawn: Vector3 in _spawns:
		if spawn.distance_to(place) < SPAWN_ROOM:
			return false
	return true


func _is_empty(place: Vector3) -> bool:
	var shape: CylinderShape3D = CylinderShape3D.new()
	shape.radius = BODY_RADIUS
	shape.height = 0.6
	var query: PhysicsShapeQueryParameters3D = _create_query(shape, place)
	if not _get_space().intersect_shape(query, 1).is_empty():
		return false
	for axis: Vector3 in [Vector3.RIGHT, Vector3.BACK]:
		if not _cast(place, axis * SIDE_ROOM).is_empty() and not _cast(
				place, -axis * SIDE_ROOM).is_empty():
			return false
	return true


## Jalan lurusnya kosong dan seluruhnya di atas lantai yang rata.
func _is_open(from: Vector3, to: Vector3) -> bool:
	var shape: SphereShape3D = SphereShape3D.new()
	shape.radius = PATH_RADIUS
	var query: PhysicsShapeQueryParameters3D = _create_query(shape, from)
	query.motion = to - from
	if not is_equal_approx(_get_space().cast_motion(query)[1], 1.0):
		return false
	var steps: int = maxi(1, ceili(from.distance_to(to) / FLOOR_SAMPLE))
	for index: int in range(1, steps + 1):
		var place: Vector3 = from.lerp(to, float(index) / steps)
		var ray: PhysicsRayQueryParameters3D = PhysicsRayQueryParameters3D.create(
			place + Vector3.UP * CHEST_HEIGHT, place + Vector3.DOWN * FLOOR_TOLERANCE,
			PartyStage.SOLID_MASK, _bodies)
		var hit: Dictionary = _get_space().intersect_ray(ray)
		if hit.is_empty() or absf((hit["position"] as Vector3).y - place.y) > FLOOR_TOLERANCE:
			return false
	return true


func _is_talking_range(from: Vector3, to: Vector3) -> bool:
	# Yang satu tidak berdiri tepat di depan yang lain dilihat dari kamera.
	var distance: float = from.distance_to(to)
	return (
		distance >= CHAT_NEAREST and distance <= CHAT_FARTHEST
		and absf(from.x - to.x) > absf(from.z - to.z))


func _cast(place: Vector3, motion: Vector3) -> Dictionary:
	var from: Vector3 = place + Vector3.UP * 0.25
	return _get_space().intersect_ray(PhysicsRayQueryParameters3D.create(
		from, from + motion, PartyStage.SOLID_MASK, _bodies))


func _create_query(shape: Shape3D, place: Vector3) -> PhysicsShapeQueryParameters3D:
	var query: PhysicsShapeQueryParameters3D = PhysicsShapeQueryParameters3D.new()
	query.shape = shape
	query.transform.origin = place + Vector3.UP * CHEST_HEIGHT
	query.collision_mask = PartyStage.SOLID_MASK
	query.exclude = _bodies
	return query


func _get_space() -> PhysicsDirectSpaceState3D:
	return player.get_world_3d().direct_space_state


func _get_box(shape: CollisionShape3D) -> AABB:
	var box: BoxShape3D = shape.shape as BoxShape3D
	var size: Vector3 = box.size if box != null else Vector3.ZERO
	return shape.global_transform * AABB(-size * 0.5, size)


func _read(key: String) -> float:
	return DataManager.read_float(_settings, key, 1.0)


func _pick(key: String) -> float:
	var limits: Array = DataManager.read_array(_settings, key)
	return randf_range(float(limits[0]), float(limits[1])) if limits.size() == 2 else 4.0


func _on_event_bus_dialogue_started(_dialogue_id: String) -> void:
	set_process(false)
	# Yang sedang melangkah berhenti di tempat, bukan membeku dengan kaki terangkat.
	for routine: Routine in _routines:
		if (
				is_instance_valid(routine.npc) and routine.mode == Mode.WALK
				and not routine.npc.is_engaged()):
			routine.npc.look(routine.npc.facing)


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	# Dialog yang pindah peta sudah melepas node ini dari tree.
	if not is_inside_tree():
		return
	# DialogueGestures menghentikan napas pemerannya di sinyal yang sama.
	await get_tree().process_frame
	for routine: Routine in _routines:
		if is_instance_valid(routine.npc) and routine.is_shown:
			routine.npc.get_sprite().begin_conversation(_gestures)
	set_process(not _routines.is_empty())
