class_name WatchBells
extends Node3D
## Teka-teki pergantian jaga di Benteng Gagak. Tiap anak node ini adalah satu pos (Node3D) berisi `Gate`
## (CollisionShape3D selebar lorong), beberapa CharacterSprite3D penjaga, dan pintu ruang jaga di dinding utara
## (`Door`, turunan `StoneDoorway.tscn`, dengan `Shade` sebagai kegelapan di baliknya).
##
## Tiga lonceng di ujung barat memulai pergantian dengan urutan pos yang berbeda (`bell_orders`): dialog loncengnya
## menyalakan sebuah flag, yang langsung dimatikan lagi di sini. Regu yang bertugas berbaris masuk ke ruang jaga, posnya
## kosong sebentar, lalu regu pengganti keluar dari pintu yang sama dan mengambil tempatnya. Pemain yang masih berada di
## antara pos saat pergantian selesai disuruh kembali ke barat lewat `caught_dialogue_id`. `solved_flag` membubarkan
## semua pos selamanya.

## Jeda antar pos dan lama ruang jaga menahan regu pengganti, dalam detik. Satu pos terbuka selama sekitar
## `EMPTY_SECONDS` + 2,2 detik; harus tetap di bawah 2 x `STEP_SECONDS` + 0,8, supaya hanya lonceng besar yang lolos.
const STEP_SECONDS: float = 2.0
const FIRST_DELAY: float = 0.6
const EMPTY_SECONDS: float = 2.2
## Penjaga menoleh ke pintu dulu sebelum mulai berjalan.
const TURN_SECONDS: float = 0.3
const MARCH_SPEED: float = 3.4
## Z ambang pintu ruang jaga dan undakannya, relatif terhadap pos.
const DOOR_Z: float = -4.25
const STEP_Z: float = -3.25
const STEP_HEIGHT: float = 0.12
## Lorong dianggap kosong bila penjaga berada di utara Z ini.
const LANE_Z: float = -1.0
const DOOR_SECONDS: float = 0.35
const DOOR_HALF_WIDTH: float = 0.75
const DOOR_DEGREES: float = -100.0
const DOOR_PARTS: Array[NodePath] = [^"Leaf", ^"BandLow", ^"BandHigh"]
const SAFE_MARGIN: float = 1.7

@export var solved_flag: String = ""
@export var caught_dialogue_id: String = ""
## ID di `characters.json`, `monsters.json`, atau `npcs.json` untuk gambar penjaganya.
@export var guard_id: String = ""
@export var player: PlayerController3D
## Flag lonceng dan urutan nomor pos (mulai dari 0) yang dikosongkan.
@export var bell_orders: Dictionary[String, PackedInt32Array] = {}

var _posts: Array[Node3D] = []
var _homes: Dictionary[CharacterSprite3D, Vector3] = {}
var _hinges: Dictionary[Node3D, Node3D] = {}
var _marches: Dictionary[CharacterSprite3D, Tween] = {}
var _is_changing: bool = false
var _pending_flag: String = ""


func _ready() -> void:
	for child: Node in get_children():
		var post: Node3D = child as Node3D
		if post == null:
			continue
		_posts.append(post)
		_hinges[post] = _make_hinge(post.get_node(^"Door") as Node3D)
		for sprite: Node in post.find_children("*", "Sprite3D", false):
			var guard: CharacterSprite3D = sprite as CharacterSprite3D
			guard.setup(DataManager.get_actor(guard_id))
			guard.show_idle(CharacterSprite3D.Facing.LEFT)
			_homes[guard] = guard.position
	EventBus.flag_changed.connect(_on_event_bus_flag_changed)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)
	if GameState.get_flag(solved_flag):
		_clear_all()


func is_changing() -> bool:
	return _is_changing


func is_open(post_index: int) -> bool:
	return (_posts[post_index].get_node("Gate") as CollisionShape3D).disabled


func _start_change(order: PackedInt32Array) -> void:
	_is_changing = true
	AudioManager.play_sfx("sfx_light")
	for step: int in order.size():
		_relieve_post(_posts[order[step]], FIRST_DELAY + step * STEP_SECONDS)
	var march: float = _get_march_seconds()
	await _wait(
		FIRST_DELAY + (order.size() - 1) * STEP_SECONDS + TURN_SECONDS + march + EMPTY_SECONDS + march + DOOR_SECONDS * 2.0)
	_is_changing = false
	if not GameState.get_flag(solved_flag) and _is_player_between_posts():
		EventBus.dialogue_requested.emit(caught_dialogue_id)


## Regu lama masuk ke ruang jaga, lalu regu pengganti keluar dan mengambil tempatnya.
func _relieve_post(post: Node3D, delay: float) -> void:
	await _wait(delay)
	if GameState.get_flag(solved_flag):
		return
	var march: float = _get_march_seconds()
	var clear_seconds: float = TURN_SECONDS + (_get_farthest_z() - LANE_Z) / MARCH_SPEED
	_march_in(post)
	await _wait(clear_seconds)
	_set_open(post, true)
	await _wait(TURN_SECONDS + march - clear_seconds + EMPTY_SECONDS)
	if GameState.get_flag(solved_flag):
		return
	_march_out(post)
	# Penjaga terdepan sampai di tepi lorong.
	await _wait(DOOR_SECONDS + (LANE_Z - DOOR_Z) / MARCH_SPEED)
	if GameState.get_flag(solved_flag):
		return
	_set_open(post, false)
	_push_player_out(post)


## Semuanya menoleh ke pintu, lalu berjalan beriringan; yang terdekat dengan pintu masuk lebih dulu.
func _march_in(post: Node3D) -> void:
	var last_arrival: float = 0.0
	for guard: CharacterSprite3D in _get_guards(post):
		if not guard.visible:
			continue
		guard.show_idle(CharacterSprite3D.Facing.UP)
		var from: Vector3 = guard.position
		var seconds: float = absf(from.z - DOOR_Z) / MARCH_SPEED
		last_arrival = maxf(last_arrival, TURN_SECONDS + seconds)
		var tween: Tween = _start_march(guard)
		tween.tween_interval(TURN_SECONDS)
		tween.tween_method(
			_place_guard.bind(guard, CharacterSprite3D.Facing.UP), from.z, DOOR_Z, seconds)
		tween.tween_callback(guard.hide)
	_turn_door(post, true)
	await _wait(last_arrival)
	_turn_door(post, false)


## Setelah pintunya terbuka, yang berdiri paling jauh keluar lebih dulu, jadi semuanya sampai di tempatnya bersamaan.
func _march_out(post: Node3D) -> void:
	var farthest: float = _get_farthest_z()
	_turn_door(post, true)
	for guard: CharacterSprite3D in _get_guards(post):
		var home: Vector3 = _homes[guard]
		var tween: Tween = _start_march(guard)
		tween.tween_interval(DOOR_SECONDS + (farthest - home.z) / MARCH_SPEED)
		tween.tween_callback(func() -> void:
			_place_guard(DOOR_Z, guard, CharacterSprite3D.Facing.DOWN)
			guard.show())
		tween.tween_method(
			_place_guard.bind(guard, CharacterSprite3D.Facing.DOWN), DOOR_Z, home.z, (home.z - DOOR_Z) / MARCH_SPEED)
		tween.tween_callback(guard.show_idle.bind(CharacterSprite3D.Facing.DOWN))
		tween.tween_interval(TURN_SECONDS)
		tween.tween_callback(guard.show_idle.bind(CharacterSprite3D.Facing.LEFT))
	await _wait(DOOR_SECONDS + _get_march_seconds())
	if not GameState.get_flag(solved_flag):
		_turn_door(post, false)


func _start_march(guard: CharacterSprite3D) -> Tween:
	if _marches.has(guard):
		_marches[guard].kill()
	_marches[guard] = create_tween()
	return _marches[guard]


## Satu langkah di garis pos; di depan pintu ia naik ke undakannya, dan di ambang pintu ia masuk ke tempat gelap.
func _place_guard(z: float, guard: CharacterSprite3D, facing: CharacterSprite3D.Facing) -> void:
	var home: Vector3 = _homes[guard]
	var rise: float = clampf((STEP_Z - z) / 0.25 + 1.0, 0.0, 1.0) * STEP_HEIGHT
	guard.position = Vector3(home.x, home.y + rise, z)
	var light: float = clampf((z - DOOR_Z) / 0.5, 0.15, 1.0)
	guard.modulate = Color(light, light, light)
	guard.advance_walk(facing, get_process_delta_time())


func _get_guards(post: Node3D) -> Array[CharacterSprite3D]:
	var guards: Array[CharacterSprite3D] = []
	for guard: CharacterSprite3D in _homes:
		if guard.get_parent() == post:
			guards.append(guard)
	return guards


func _get_farthest_z() -> float:
	var farthest: float = DOOR_Z
	for home: Vector3 in _homes.values():
		farthest = maxf(farthest, home.z)
	return farthest


## Lama penjaga terjauh berjalan antara posnya dan pintu.
func _get_march_seconds() -> float:
	return (_get_farthest_z() - DOOR_Z) / MARCH_SPEED


func _wait(seconds: float) -> void:
	await get_tree().create_timer(seconds, false).timeout


func _make_hinge(door: Node3D) -> Node3D:
	var hinge: Node3D = Node3D.new()
	door.add_child(hinge)
	hinge.position = (door.get_node(DOOR_PARTS[0]) as Node3D).position + Vector3.LEFT * DOOR_HALF_WIDTH
	for path: NodePath in DOOR_PARTS:
		door.get_node(path).reparent(hinge)
	return hinge


func _turn_door(post: Node3D, is_opening: bool) -> void:
	var shade: Node3D = post.get_node(^"Shade")
	var tween: Tween = create_tween().set_trans(Tween.TRANS_QUAD)
	if is_opening:
		shade.show()
	tween.tween_property(
		_hinges[post], "rotation:y", deg_to_rad(DOOR_DEGREES) if is_opening else 0.0, DOOR_SECONDS)
	if not is_opening:
		tween.tween_callback(shade.hide)


func _set_open(post: Node3D, can_pass: bool) -> void:
	(post.get_node("Gate") as CollisionShape3D).set_deferred(&"disabled", can_pass)


## Pemain yang berdiri tepat di pos saat penjaganya kembali digeser ke sisi terdekat.
func _push_player_out(post: Node3D) -> void:
	var offset: float = player.global_position.x - post.global_position.x
	if absf(offset) < SAFE_MARGIN:
		create_tween().tween_property(
			player, "global_position:x",
			post.global_position.x + (signf(offset) if offset != 0.0 else -1.0) * SAFE_MARGIN, 0.2)


func _is_player_between_posts() -> bool:
	var x: float = player.global_position.x
	return (
		x > _posts[0].global_position.x + SAFE_MARGIN * 0.5
		and x < _posts[-1].global_position.x + SAFE_MARGIN * 0.5)


## Peta dimuat setelah lonceng bubar: posnya sudah kosong.
func _clear_all() -> void:
	for post: Node3D in _posts:
		_set_open(post, true)
	for guard: CharacterSprite3D in _homes:
		guard.hide()


## Lonceng bubar: semua regu berbaris masuk ke ruang jaga dan tidak kembali.
func _dismiss_all() -> void:
	for post: Node3D in _posts:
		_set_open(post, true)
		_march_in(post)


func _on_event_bus_flag_changed(flag_name: String, value: bool) -> void:
	if flag_name == solved_flag and value:
		_dismiss_all()
	elif value and bell_orders.has(flag_name):
		_pending_flag = flag_name


## Pergantian baru berjalan setelah dialog loncengnya ditutup, supaya pemain langsung bisa bergerak.
func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	if _pending_flag.is_empty():
		return
	var flag_name: String = _pending_flag
	_pending_flag = ""
	GameState.set_flag(flag_name, false)
	if not _is_changing and not GameState.get_flag(solved_flag):
		_start_change(bell_orders[flag_name])
