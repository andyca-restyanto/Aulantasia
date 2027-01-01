class_name CastDepartures
extends Node3D
## Mengantar pemeran yang selesai tampil supaya tidak hilang mendadak di depan pemain.
##
## DialogueActor, NPCInteractable, dan PartyStage melapor lewat `EventBus.cast_departure_requested`
## tepat sebelum menghilang. Di tempatnya berdiri dipasang pengganti yang lalu:
## - tetap berdiri bila layar akan berganti (pertarungan atau pindah peta);
## - berjalan ke tempatnya yang baru bila tokoh yang sama sekarang berdiri di titik lain;
## - masuk ke rombongan bila ia anggota party atau Guest;
## - selain itu berjalan ke pintu keluar terdekat (musuh berlari), dan baru hilang di luar layar atau di
##   ambang pintunya.
##
## Yang posnya di luar layar lalu dipanggil ke dekat pemain berjalan masuk dari arah pos lamanya.
##
## Berlaku sendiri di semua peta, jadi adegan baru tidak perlu mengaturnya.

const ACTOR_SCENE: PackedScene = preload("res://scenes/world/DialogueActor.tscn")
const WALK_SPEED: float = 3.4
const RUN_SPEED: float = 5.0
## Awalan ID yang pergi dengan berlari.
const RUNNER_PREFIXES: Array[String] = ["enemy_", "boss_", "mon_"]
const FADE_SECONDS: float = 0.35
## Yang masih terlihat setelah selama ini (mis. kamera terus mengikutinya) memudar di tempat.
const LONGEST_WALK_SECONDS: float = 12.0

## Meta pada pengganti: isi `_on_stage` saat ia dipasang.
const ON_STAGE_META: StringName = &"on_stage"
## Meta pada pengganti: titik tujuan yang ditulis di scene (`leave_offset` pada NPC).
const GOAL_META: StringName = &"goal"

## Tokoh yang sama dalam jarak ini berarti hanya berganti node.
const SAME_PLACE: float = 0.6
## Tempat barunya lebih jauh dari ini dan di luar layar: ia pergi biasa, tidak diikuti sampai ke sana.
const NEAR_POST: float = 12.0
## Jarak ke pemain saat ia dianggap sudah kembali ke rombongan.
const JOIN_DISTANCE: float = 0.55
const JOIN_SECONDS: float = 1.4

## Ukuran petak pencarian jalan dan badan yang melewatinya.
const CELL: float = 0.45
const BODY_RADIUS: float = 0.22
const BODY_HEIGHT: float = 0.42
## Inti badan: tidak pernah boleh masuk ke benda, juga selagi ia melepaskan diri dari tempat sempit.
const CORE_RADIUS: float = 0.1
## Jarak antar titik yang diperiksa sepanjang garis lurus.
const SAMPLE: float = 0.2
const MAX_STEP: float = 0.3
## Pemeran bisa mulai menempel meja atau dinding; sejauh ini ia boleh menyerempetnya sampai lepas.
const START_FREEDOM: float = 0.9
const MAX_CELLS: int = 5000
const CELLS_PER_FRAME: int = 200
const NEIGHBOURS: Array[Vector2i] = [
	Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN,
	Vector2i(-1, -1), Vector2i(1, -1), Vector2i(-1, 1), Vector2i(1, 1),
]
## Jarak ke pintu keluar saat ia mulai memudar.
const EXIT_REACH: float = 0.7
## Pintu rumah hanya dipilih bila jalan keluar petanya jauh lebih jauh dari ini.
const DOOR_PENALTY: float = 10.0

@export var player: PlayerController3D

var _dialogue_id: String = ""
var _node_id: String = ""
## Pemeran yang tampil saat baris terakhir dimulai (ID instance).
var _on_stage: Dictionary[int, bool] = {}
## Pengganti yang sedang tampil, dan NPC yang disembunyikan sampai penggantinya tiba (atau `null`).
var _leavers: Dictionary[DialogueActor, NPCInteractable] = {}


func _ready() -> void:
	EventBus.cast_departure_requested.connect(_on_event_bus_cast_departure_requested)
	EventBus.dialogue_started.connect(_on_event_bus_dialogue_started)
	EventBus.dialogue_node_shown.connect(_on_event_bus_dialogue_node_shown)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)


# --- Pengganti ---

func _add_leaver(member: Node3D) -> DialogueActor:
	var actor: DialogueActor = member as DialogueActor
	var npc: NPCInteractable = member as NPCInteractable
	var source: CharacterSprite3D = actor.get_sprite() if actor != null else npc.get_sprite()
	var leaver: DialogueActor = ACTOR_SCENE.instantiate()
	leaver.npc_id = actor.npc_id if actor != null else npc.npc_id
	leaver.facing = source.get_shown_facing()
	leaver.miniature_scale = actor.miniature_scale if actor != null else npc.miniature_scale
	if actor == null:
		leaver.sprite_data = npc.get_sprite_data()
		if not npc.leave_offset.is_zero_approx():
			leaver.set_meta(GOAL_META, npc.global_position + npc.leave_offset)
	add_child(leaver)
	# Penggantinya bukan pemeran dialog mana pun.
	leaver.remove_from_group(PartyStage.CAST_GROUP)
	leaver.get_sprite().modulate = source.modulate
	leaver.appear_at(member.global_position)
	leaver.set_meta(ON_STAGE_META, _on_stage)
	_leavers[leaver] = null
	return leaver


func _drop(leaver: DialogueActor) -> void:
	var post: NPCInteractable = _leavers.get(leaver)
	if is_instance_valid(post):
		post.get_sprite().show()
	_leavers.erase(leaver)
	leaver.queue_free()


## Menunggu satu frame. `false` bila penggantinya sudah tidak perlu dijalankan lagi.
func _tick(leaver: DialogueActor) -> bool:
	await get_tree().process_frame
	return is_inside_tree() and is_instance_valid(leaver) and _leavers.has(leaver)


# --- Memilih cara pergi ---

## `waits` = ia menghilang di tengah dialog, jadi baru pergi setelah tidak berbicara lagi.
## `is_walking` = ia sudah berjalan ke `exit_offset` yang ditata di scene.
func _see_off(leaver: DialogueActor, waits: bool, is_walking: bool) -> void:
	# Sebelum frame ini digambar, supaya ia tidak sekejap tampil di dua tempat.
	_claim_post.call_deferred(leaver)
	var dialogue_id: String = _dialogue_id
	while (
			waits and _dialogue_id == dialogue_id and _find_twin(leaver) == null
			and (_is_staying(leaver.npc_id) or _speaks_later(leaver.npc_id))):
		if not await _tick(leaver):
			return
	# Dialog sambungan, flag, dan NPC barunya baru lengkap satu dua frame kemudian.
	for frame: int in 2:
		if not await _tick(leaver):
			return
	while SceneFlow.is_changing_scene():
		if not await _tick(leaver):
			return
	var twin: Node3D = _find_twin(leaver)
	if twin != null:
		await _hand_over(leaver, twin)
	elif _is_companion(leaver.npc_id) or GameState.get_pending_party_choice() == leaver.npc_id:
		await _join_party(leaver)
	elif leaver.has_meta(GOAL_META):
		var goal: Vector3 = leaver.get_meta(GOAL_META)
		var route: Array[Vector3] = [goal]
		if await _follow(leaver, route, true):
			await _fade(leaver)
	elif is_walking and _is_at_way_out(leaver.global_position):
		await _fade(leaver)
	else:
		await _walk_out(leaver)


## Menyembunyikan NPC di pos barunya sampai penggantinya tiba di sana.
func _claim_post(leaver: DialogueActor) -> void:
	if not is_inside_tree() or not is_instance_valid(leaver) or not _leavers.has(leaver):
		return
	if _leavers[leaver] != null:
		return
	var post: NPCInteractable = _find_twin(leaver) as NPCInteractable
	if post != null and _is_walkable_post(leaver, post):
		_leavers[leaver] = post
		post.get_sprite().hide()


## Pos yang jauh hanya didatangi bila pemain bisa melihatnya; kalau tidak, ia muncul mendadak di sana.
func _is_walkable_post(leaver: DialogueActor, post: Node3D) -> bool:
	return (
		post.global_position.distance_to(leaver.global_position) <= NEAR_POST
		or _is_on_screen(post.global_position))


## Tokoh yang sama, yang baru tampil di peta ini. Yang sudah tampil sejak tadi adalah orang lain dengan
## gambar yang sama, mis. prajurit di sebelahnya. Satu pos hanya untuk satu pengganti.
func _find_twin(leaver: DialogueActor) -> Node3D:
	if is_instance_valid(_leavers.get(leaver)):
		return _leavers[leaver]
	var on_stage: Dictionary = leaver.get_meta(ON_STAGE_META)
	for member: Node in get_tree().get_nodes_in_group(PartyStage.CAST_GROUP):
		var body: Node3D = member as Node3D
		if (
				body != null and not body.is_queued_for_deletion() and body.is_visible_in_tree()
				and body.get(&"npc_id") == leaver.npc_id and not on_stage.has(body.get_instance_id())
				and not _leavers.values().has(body)
				# Warga tanpa nama hanya meminjam gambarnya.
				and not body is AmbientCitizenNPC):
			return body
	return null


## Anggota party atau Guest. Tokoh yang sama bisa punya ID `npc_` dan `char_`, jadi namanya ikut dicek.
func _is_companion(npc_id: String) -> bool:
	var party: Array[String] = (
		GameState.active_party + GameState.reserve_party + GameState.guest_party)
	if party.has(npc_id):
		return true
	var display_name: String = _get_display_name(npc_id)
	return not display_name.is_empty() and party.any(
		func(member_id: String) -> bool:
			return not member_id.is_empty() and _get_display_name(member_id) == display_name)


## Tetap di tempat sampai dialognya selesai: rekan, juga rekrutan baru yang belum masuk barisan karena party
## penuh atau yang bertugas di markas. Tanpa ini ia sudah pergi sebelum disambut.
func _is_staying(npc_id: String) -> bool:
	return _is_companion(npc_id) or GameState.is_recruited(npc_id)


func _get_display_name(npc_id: String) -> String:
	return str(DataManager.get_actor(npc_id).get("name", ""))


## Masih punya baris setelah node yang sedang tampil.
func _speaks_later(npc_id: String) -> bool:
	if not DataManager.has_entry("dialogue", _dialogue_id):
		return false
	var nodes: Dictionary[String, Dictionary] = {}
	for node: Variant in DataManager.read_array(DataManager.get_dialogue(_dialogue_id), "nodes"):
		if node is Dictionary:
			nodes[str((node as Dictionary).get("node_id", ""))] = node
	var seen: Dictionary[String, bool] = {}
	var open: Array[String] = _get_next_nodes(nodes.get(_node_id, {}))
	while not open.is_empty():
		var id: String = open.pop_back()
		if seen.has(id) or not nodes.has(id):
			continue
		seen[id] = true
		if nodes[id].get("speaker_id") == npc_id:
			return true
		open.append_array(_get_next_nodes(nodes[id]))
	return false


func _get_next_nodes(node: Dictionary) -> Array[String]:
	var next: Array[String] = [DataManager.read_optional_string(node, "next_node")]
	var choices: Variant = node.get("choices")
	if choices is Array:
		for choice: Dictionary in choices:
			next.append(DataManager.read_optional_string(choice, "next_node"))
	return next


# --- Cara pergi ---

## Berjalan ke posnya yang baru; NPC di sana baru terlihat setelah ia tiba.
func _hand_over(leaver: DialogueActor, twin: Node3D) -> void:
	var distance: float = twin.global_position.distance_to(leaver.global_position)
	if twin is DialogueActor or distance < SAME_PLACE:
		_drop(leaver)
		return
	if not _is_walkable_post(leaver, twin):
		await _walk_out(leaver)
		return
	_claim_post(leaver)
	var goal: Array[WayOut] = [WayOut.new(twin.global_position, Vector3.ZERO, 0.0)]
	var route: Array[Vector3] = await _find_route(leaver, goal)
	if not is_instance_valid(leaver) or not _leavers.has(leaver):
		return
	if not route.is_empty():
		route.append(twin.global_position)
		if not await _follow(leaver, route, false):
			return
	_drop(leaver)


## Pos lamanya di luar layar, pos barunya di depan pemain: ia menempuh jalannya mulai dari tepi layar.
func _bring_in(leaver: DialogueActor) -> void:
	if not is_inside_tree() or not is_instance_valid(leaver) or not _leavers.has(leaver):
		return
	var post: NPCInteractable = _find_twin(leaver) as NPCInteractable
	if post == null or not _is_on_screen(post.global_position):
		_drop(leaver)
		return
	_leavers[leaver] = post
	post.get_sprite().hide()
	# Tabrakan benda yang ikut berubah menurut flag baru berlaku di frame fisika berikutnya.
	for frame: int in 2:
		if not await _tick(leaver):
			return
	var goal: Array[WayOut] = [WayOut.new(post.global_position, Vector3.ZERO, 0.0)]
	var route: Array[Vector3] = await _find_route(leaver, goal)
	if not is_instance_valid(leaver) or not _leavers.has(leaver):
		return
	if not route.is_empty():
		leaver.appear_at(_skip_off_screen(leaver.global_position, route))
		if not await _follow(leaver, route, false):
			return
	_drop(leaver)


## Membuang bagian awal `route` yang tidak terlihat. Mengembalikan titik mulainya, tepat di luar layar.
func _skip_off_screen(start: Vector3, route: Array[Vector3]) -> Vector3:
	for index: int in range(route.size() - 1, -1, -1):
		var from: Vector3 = start if index == 0 else route[index - 1]
		var count: int = maxi(ceili(from.distance_to(route[index]) / SAMPLE), 1)
		for step: int in range(count - 1, -1, -1):
			var place: Vector3 = from.lerp(route[index], float(step) / count)
			if not _is_on_screen(place):
				for skipped: int in index:
					route.pop_front()
				return place
	return start


## Melangkah ke pemain, kebalikan dari cara PartyStage memunculkannya.
func _join_party(leaver: DialogueActor) -> void:
	var scale_factor: float = leaver.miniature_scale
	var seconds: float = 0.0
	var goal: Vector3 = Vector3.INF
	var skipped: Array[RID] = [player.get_rid()]
	if not _is_clear(
			leaver.global_position, player.global_position, scale_factor, skipped, BODY_RADIUS):
		var ways: Array[WayOut] = [WayOut.new(player.global_position, Vector3.ZERO, 0.0)]
		var route: Array[Vector3] = await _search(leaver, ways, skipped)
		if not is_instance_valid(leaver) or not _leavers.has(leaver):
			return
		if not route.is_empty() and not await _follow(leaver, route, false):
			return
	while (
			seconds < JOIN_SECONDS
			and leaver.global_position.distance_to(player.global_position) > JOIN_DISTANCE * scale_factor):
		if goal.distance_to(player.global_position) > 0.2 * scale_factor:
			goal = player.global_position
			leaver.run_to(goal, WALK_SPEED * scale_factor)
		if not await _tick(leaver):
			return
		seconds += _get_delta()
	leaver.run_to(player.global_position, WALK_SPEED * scale_factor)
	await _fade(leaver, FADE_SECONDS * 0.5)


func _walk_out(leaver: DialogueActor) -> void:
	var ways: Array[WayOut] = _get_ways_out()
	var route: Array[Vector3] = await _find_route(leaver, ways)
	if not is_instance_valid(leaver) or not _leavers.has(leaver):
		return
	if route.is_empty() or await _follow(leaver, route, true):
		await _fade(leaver)


## `false` bila penggantinya sudah hilang di jalan, mis. karena sudah di luar layar.
func _follow(leaver: DialogueActor, route: Array[Vector3], hides_off_screen: bool) -> bool:
	var speed: float = WALK_SPEED
	if RUNNER_PREFIXES.any(func(prefix: String) -> bool: return leaver.npc_id.begins_with(prefix)):
		speed = RUN_SPEED
	var seconds: float = 0.0
	for index: int in route.size():
		leaver.run_to(route[index], speed * leaver.miniature_scale)
		while leaver.is_moving():
			if not await _tick(leaver):
				return false
			seconds += _get_delta()
			if hides_off_screen and not _is_on_screen(leaver.global_position):
				_drop(leaver)
				return false
			if seconds > LONGEST_WALK_SECONDS:
				return true
			# Memudar sambil melewati ambang pintunya, bukan setelah berhenti.
			if (
					hides_off_screen and index == route.size() - 1
					and leaver.global_position.distance_to(route[index]) < speed * FADE_SECONDS * 0.8):
				return true
	return true


func _fade(leaver: DialogueActor, seconds: float = FADE_SECONDS) -> void:
	var sprite: CharacterSprite3D = leaver.get_sprite()
	sprite.use_plain_material()
	sprite.alpha_cut = SpriteBase3D.ALPHA_CUT_DISABLED
	var tween: Tween = leaver.create_tween()
	tween.tween_property(sprite, "modulate:a", 0.0, seconds)
	await tween.finished
	if is_instance_valid(leaver) and _leavers.has(leaver):
		_drop(leaver)


func _get_delta() -> float:
	return 0.0 if get_tree().paused else get_process_delta_time()


func _is_on_screen(place: Vector3) -> bool:
	# Peta bisa berganti selagi pemerannya masih berjalan.
	if not is_inside_tree():
		return false
	var camera: Camera3D = get_viewport().get_camera_3d()
	if camera == null:
		return false
	for offset: Vector3 in [Vector3(-0.4, 0, 0), Vector3(0.4, 0, 0), Vector3(-0.4, 1.2, 0), Vector3(0.4, 1.2, 0)]:
		if camera.is_position_in_frustum(place + offset):
			return true
	return false


# --- Jalan keluar ---

## Kotak datar tempat peta bisa ditinggalkan.
class WayOut:
	var center: Vector3
	var half_size: Vector3
	var penalty: float

	func _init(new_center: Vector3, new_half_size: Vector3, new_penalty: float) -> void:
		center = new_center
		half_size = new_half_size
		penalty = new_penalty

	func get_nearest(place: Vector3) -> Vector3:
		return Vector3(
			clampf(place.x, center.x - half_size.x, center.x + half_size.x), place.y,
			clampf(place.z, center.z - half_size.z, center.z + half_size.z))

	func get_distance(place: Vector3) -> float:
		return get_nearest(place).distance_to(place)


func _get_ways_out() -> Array[WayOut]:
	var ways: Array[WayOut] = []
	for node: Node in owner.find_children("*", "Area3D", true, false):
		var area: Area3D = node as Area3D
		if not area.is_visible_in_tree():
			continue
		if area is MapExit or area is LocationPortal3D:
			ways.append(_measure(area))
		elif area is DoorPortal3D:
			ways.append(WayOut.new(area.global_position, Vector3.ZERO, DOOR_PENALTY))
	return ways


func _measure(area: Area3D) -> WayOut:
	for shape: Node in area.find_children("*", "CollisionShape3D"):
		var collider: CollisionShape3D = shape as CollisionShape3D
		if collider.shape is BoxShape3D:
			var half_size: Vector3 = (collider.shape as BoxShape3D).size * 0.5
			return WayOut.new(collider.global_position, (collider.global_basis * half_size).abs(), 0.0)
	return WayOut.new(area.global_position, Vector3.ZERO, 0.0)


## Sudah sampai di pintu, atau di tempat yang memang tidak bisa diinjak (mis. balik pohon atau geladak).
func _is_at_way_out(place: Vector3) -> bool:
	if not _is_on_screen(place) or not _is_free(place, 1.0, [player.get_rid()]):
		return true
	return _get_ways_out().any(
		func(way: WayOut) -> bool: return way.get_distance(place) < EXIT_REACH * 2.0)


## Titik-titik jalan ke salah satu `ways`; kosong bila tidak ada jalannya. Pemain dihindari bila bisa.
func _find_route(leaver: DialogueActor, ways: Array[WayOut]) -> Array[Vector3]:
	var route: Array[Vector3] = await _search(leaver, ways, [])
	if route.is_empty() and is_instance_valid(leaver) and _leavers.has(leaver):
		route = await _search(leaver, ways, [player.get_rid()])
	return route


## A* di atas petak yang diperiksa lewat fisika, dicicil supaya permainan tidak tersendat.
func _search(leaver: DialogueActor, ways: Array[WayOut], ignored: Array[RID]) -> Array[Vector3]:
	if ways.is_empty():
		return []
	var scale_factor: float = leaver.miniature_scale
	var cell: float = CELL * scale_factor
	var origin: Vector3 = leaver.global_position
	var places: Dictionary[Vector2i, Vector3] = {Vector2i.ZERO: origin}
	var costs: Dictionary[Vector2i, float] = {Vector2i.ZERO: 0.0}
	var parents: Dictionary[Vector2i, Vector2i] = {}
	var closed: Dictionary[Vector2i, bool] = {}
	# Petak yang menyerempet benda; hanya bisa dicapai dari petak awal yang juga menyerempet.
	var tight: Dictionary[Vector2i, bool] = {}
	if not _is_free(origin, scale_factor, ignored):
		tight[Vector2i.ZERO] = true
	var core: float = CORE_RADIUS if _is_free(origin, scale_factor, ignored, CORE_RADIUS) else 0.0
	# (-perkiraan total, x, y), terurut naik, jadi yang terbaik selalu paling belakang.
	var open: Array[Vector3] = [Vector3.ZERO]
	while not open.is_empty() and closed.size() < MAX_CELLS:
		var best: Vector3 = open.pop_back()
		var here: Vector2i = Vector2i(roundi(best.y), roundi(best.z))
		if closed.has(here):
			continue
		closed[here] = true
		var way: WayOut = _get_reached(places[here], ways, scale_factor)
		if way != null:
			return _trace(here, places, parents, way, scale_factor, ignored)
		if closed.size() % CELLS_PER_FRAME == 0 and not await _tick(leaver):
			return []
		for step: Vector2i in NEIGHBOURS:
			var next: Vector2i = here + step
			if closed.has(next):
				continue
			var cost: float = costs[here] + step.length() * cell
			if costs.has(next) and costs[next] <= cost:
				continue
			if not places.has(next):
				var flat: Vector3 = Vector3(origin.x + next.x * cell, places[here].y, origin.z + next.y * cell)
				var ground: Vector3 = _find_ground(flat, scale_factor)
				if ground == Vector3.INF:
					closed[next] = true
					continue
				if not _is_free(ground, scale_factor, ignored):
					tight[next] = true
				places[next] = ground
			var is_squeezing: bool = tight.has(next)
			if is_squeezing and not (
					tight.has(here)
					and places[next].distance_to(origin) < START_FREEDOM * scale_factor):
				continue
			if not _is_clear(
					places[here], places[next], scale_factor, ignored,
					core if tight.has(here) else BODY_RADIUS):
				continue
			if is_squeezing:
				cost += cell
			costs[next] = cost
			parents[next] = here
			var entry: Vector3 = Vector3(-(cost + _estimate(places[next], ways)), next.x, next.y)
			open.insert(open.bsearch(entry), entry)
	return []


func _estimate(place: Vector3, ways: Array[WayOut]) -> float:
	var nearest: float = INF
	for way: WayOut in ways:
		nearest = minf(nearest, way.get_distance(place) + way.penalty)
	return nearest


func _get_reached(place: Vector3, ways: Array[WayOut], scale_factor: float) -> WayOut:
	for way: WayOut in ways:
		if way.get_distance(place) < EXIT_REACH * scale_factor:
			return way
	return null


## Menyusun jalannya dan membuang titik yang bisa dilewati lurus.
func _trace(
		last: Vector2i, places: Dictionary[Vector2i, Vector3], parents: Dictionary[Vector2i, Vector2i],
		way: WayOut, scale_factor: float, ignored: Array[RID]) -> Array[Vector3]:
	var points: Array[Vector3] = [places[last]]
	while parents.has(last):
		last = parents[last]
		points.push_front(places[last])
	var route: Array[Vector3] = []
	var from: int = 0
	while from < points.size() - 1:
		var to: int = points.size() - 1
		while to > from + 1 and not _is_straight(points, from, to, scale_factor, ignored):
			to -= 1
		route.append(points[to])
		from = to
	# Langkah terakhirnya melewati ambang pintu.
	var end: Vector3 = way.get_nearest(points[-1])
	route.append(end)
	return route


func _is_straight(
		points: Array[Vector3], from: int, to: int, scale_factor: float, ignored: Array[RID]) -> bool:
	for index: int in range(from, to + 1):
		if absf(points[index].y - points[from].y) > 0.05:
			return false
	return _is_clear(points[from], points[to], scale_factor, ignored, BODY_RADIUS)


## Garis lurusnya tidak menyentuh benda. `radius` 0 = tidak diperiksa.
func _is_clear(
		from: Vector3, to: Vector3, scale_factor: float, ignored: Array[RID], radius: float) -> bool:
	if radius <= 0.0:
		return true
	var count: int = ceili(from.distance_to(to) / (SAMPLE * scale_factor))
	for index: int in range(1, count + 1):
		if not _is_free(from.lerp(to, float(index) / count), scale_factor, ignored, radius):
			return false
	return true


func _find_ground(place: Vector3, scale_factor: float) -> Vector3:
	var lift: Vector3 = Vector3.UP * (MAX_STEP + 0.05) * scale_factor
	var query: PhysicsRayQueryParameters3D = PhysicsRayQueryParameters3D.create(
		place + lift, place - lift, PartyStage.SOLID_MASK, [player.get_rid()])
	var hit: Dictionary = get_world_3d().direct_space_state.intersect_ray(query)
	return Vector3.INF if hit.is_empty() else hit["position"]


func _is_free(
		place: Vector3, scale_factor: float, ignored: Array[RID], radius: float = BODY_RADIUS) -> bool:
	var body: SphereShape3D = SphereShape3D.new()
	body.radius = radius * scale_factor
	var query: PhysicsShapeQueryParameters3D = PhysicsShapeQueryParameters3D.new()
	query.shape = body
	query.transform.origin = place + Vector3.UP * BODY_HEIGHT * scale_factor
	query.collision_mask = PartyStage.SOLID_MASK
	query.exclude = ignored
	return get_world_3d().direct_space_state.intersect_shape(query, 1).is_empty()


# --- Sinyal ---

func _on_event_bus_cast_departure_requested(member: Node3D, is_walking: bool) -> void:
	# Pemain yang tersembunyi berarti peta ini sedang dipakai adegan lain (pelayaran, tidur).
	# Petanya bisa sudah dilepas karena dialog itu memindahkan scene.
	if not is_inside_tree() or not player.visible:
		return
	var is_npc: bool = member is NPCInteractable
	# Flag yang berubah di luar dialog, mis. setelah menginap, berganti di balik layar gelap.
	if is_npc and _dialogue_id.is_empty():
		return
	if not _is_on_screen(member.global_position):
		if is_npc:
			# Sebelum frame ini digambar, setelah NPC di pos barunya ikut tampil.
			_bring_in.call_deferred(_add_leaver(member))
		return
	_see_off(_add_leaver(member), is_npc, is_walking)


## Yang berbicara lagi di dialog baru ditampilkan dialog itu sendiri.
func _on_event_bus_dialogue_started(dialogue_id: String) -> void:
	_dialogue_id = dialogue_id
	_node_id = ""
	if not DataManager.has_entry("dialogue", dialogue_id):
		return
	var speakers: Array = DataManager.read_array(DataManager.get_dialogue(dialogue_id), "nodes").map(
		func(node: Dictionary) -> String: return DataManager.read_optional_string(node, "speaker_id"))
	for leaver: DialogueActor in _leavers.keys():
		if speakers.has(leaver.npc_id):
			_drop(leaver)


func _on_event_bus_dialogue_node_shown(_shown_dialogue_id: String, node_id: String) -> void:
	_node_id = node_id
	_on_stage = {}
	for member: Node in get_tree().get_nodes_in_group(PartyStage.CAST_GROUP):
		if (member as Node3D).is_visible_in_tree():
			_on_stage[member.get_instance_id()] = true


func _on_event_bus_dialogue_finished(_finished_dialogue_id: String) -> void:
	_dialogue_id = ""
