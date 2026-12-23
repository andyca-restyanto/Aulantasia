class_name WatchBells
extends Node3D
## Teka-teki pergantian jaga di Benteng Gagak. Tiap anak node ini adalah satu pos (Node3D) berisi `Gate`
## (CollisionShape3D selebar lorong) dan beberapa CharacterSprite3D penjaga.
##
## Tiga lonceng di ujung barat memulai pergantian dengan urutan pos yang berbeda (`bell_orders`): dialog loncengnya
## menyalakan sebuah flag, yang langsung dimatikan lagi di sini. Selama bertugas, penjaga menutup lorong; saat
## digantikan, posnya kosong sebentar. Pemain yang masih berada di antara pos saat pergantian selesai disuruh kembali
## ke barat lewat `caught_dialogue_id`. `solved_flag` membubarkan semua pos selamanya.

## Jeda antar pos dan lama satu pos kosong, dalam detik.
const STEP_SECONDS: float = 2.0
const FIRST_DELAY: float = 0.6
const EMPTY_SECONDS: float = 3.6
const LEAVE_SECONDS: float = 0.9
## Penjaga yang berganti berjalan ke dinding utara sampai Z ini (relatif terhadap jalan).
const LEAVE_Z: float = -4.6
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
var _is_changing: bool = false
var _pending_flag: String = ""


func _ready() -> void:
	for child: Node in get_children():
		var post: Node3D = child as Node3D
		if post == null:
			continue
		_posts.append(post)
		for sprite: Node in post.find_children("*", "Sprite3D", false):
			var guard: CharacterSprite3D = sprite as CharacterSprite3D
			guard.setup(DataManager.get_actor(guard_id))
			guard.show_idle(CharacterSprite3D.Facing.LEFT)
			_homes[guard] = guard.position
	EventBus.flag_changed.connect(_on_event_bus_flag_changed)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)
	if GameState.get_flag(solved_flag):
		_dismiss_all()


func is_changing() -> bool:
	return _is_changing


func is_open(post_index: int) -> bool:
	return (_posts[post_index].get_node("Gate") as CollisionShape3D).disabled


func _start_change(order: PackedInt32Array) -> void:
	_is_changing = true
	AudioManager.play_sfx("sfx_light")
	for step: int in order.size():
		_empty_post(_posts[order[step]], FIRST_DELAY + step * STEP_SECONDS)
	await get_tree().create_timer(
		FIRST_DELAY + (order.size() - 1) * STEP_SECONDS + EMPTY_SECONDS + LEAVE_SECONDS, false).timeout
	_is_changing = false
	if not GameState.get_flag(solved_flag) and _is_player_between_posts():
		EventBus.dialogue_requested.emit(caught_dialogue_id)


## Mengosongkan satu pos lalu mengisinya lagi.
func _empty_post(post: Node3D, delay: float) -> void:
	await get_tree().create_timer(delay, false).timeout
	_move_guards(post, false)
	_set_open(post, true)
	await get_tree().create_timer(EMPTY_SECONDS, false).timeout
	if GameState.get_flag(solved_flag):
		return
	_move_guards(post, true)
	await get_tree().create_timer(LEAVE_SECONDS, false).timeout
	_set_open(post, false)
	_push_player_out(post)


func _move_guards(post: Node3D, is_returning: bool) -> void:
	for guard: CharacterSprite3D in _homes:
		if guard.get_parent() != post:
			continue
		var home: Vector3 = _homes[guard]
		var away: Vector3 = Vector3(home.x, home.y, LEAVE_Z)
		var facing: CharacterSprite3D.Facing = (
			CharacterSprite3D.Facing.DOWN if is_returning else CharacterSprite3D.Facing.UP)
		guard.show()
		var tween: Tween = create_tween()
		tween.tween_method(
			func(weight: float) -> void:
				guard.position = away.lerp(home, weight) if is_returning else home.lerp(away, weight)
				guard.advance_walk(facing, get_process_delta_time()),
			0.0, 1.0, LEAVE_SECONDS)
		tween.tween_callback(func() -> void:
			guard.show_idle(CharacterSprite3D.Facing.LEFT)
			guard.visible = is_returning)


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


func _dismiss_all() -> void:
	for post: Node3D in _posts:
		_set_open(post, true)
	for guard: CharacterSprite3D in _homes:
		guard.hide()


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
