class_name AmbientCitizenNPC
extends NPCInteractable
## Warga tanpa nama yang meramaikan kota: mengobrol berpasangan di tempat, atau berjalan santai
## bolak-balik. Diajak bicara, ia menjawab satu baris di balon teks tanpa mengunci pemain.
##
## Dibuat AmbientCitizenSpawner dari `ambient_npcs.json`. Penampilannya meminjam sprite warga di
## `npcs.json` dengan warna yang sedikit digeser.

const NOD_SECONDS: float = 0.14

var _tint: Color = Color.WHITE
## Jalur bolak-balik, relatif terhadap peta. Kurang dari dua titik = berdiri mengobrol.
var _waypoints: Array[Vector3] = []
var _waypoint_index: int = 1
var _waypoint_step: int = 1
var _walk_speed: float = 0.0
## Batas bawah dan atas jeda acak (detik) di ujung jalur dan antar anggukan.
var _pause_range: Vector2 = Vector2.ZERO
var _nod_range: Vector2 = Vector2.ZERO
var _nod_height: float = 0.0
var _bark_seconds: float = 0.0

## Waktu sampai kegiatan berikutnya: berjalan lagi, atau mengangguk.
var _wait_left: float = 0.0
var _bark_left: float = 0.0
## Arah hadap saat mengobrol; dipulihkan setelah menoleh ke pemain.
var _rest_facing: CharacterSprite3D.Facing = CharacterSprite3D.Facing.DOWN
var _nod_tween: Tween
## Duduk di kursi: arah hadapnya tetap walau diajak bicara.
var _is_seated: bool = false
var _stand_height: float = 0.0

@onready var _body: StaticBody3D = %Body


func _ready() -> void:
	super()
	_sprite.modulate = _tint
	_rest_facing = facing
	if _is_seated:
		_sprite.show_seated(facing)
	_stand_height = _sprite.position.y
	if _is_walking():
		# Pemain bisa menembus warga yang berjalan, jadi jalannya tidak pernah terhalang.
		_body.collision_layer = 0
	else:
		_wait_left = _pick_seconds(_nod_range)


## Panggil sebelum node masuk scene tree. `citizen` = satu warga di `towns`, `settings` = isi
## `settings` di `ambient_npcs.json`.
func setup_citizen(citizen: Dictionary, settings: Dictionary) -> void:
	npc_id = DataManager.read_string(citizen, "sprite_id", "")
	_placement_condition = DataManager.read_dict(citizen, "condition")
	_npc_dialogues = DataManager.read_array(citizen, "barks")
	_tint = DataManager.read_color(citizen, "tint", Color.WHITE)
	_is_seated = citizen.has("seated") and DataManager.read_bool(citizen, "seated", false)
	_bark_seconds = DataManager.read_float(settings, "bark_seconds", 0.0)
	_pause_range = _read_range(settings, "pause_seconds")
	_nod_range = _read_range(settings, "nod_seconds")
	_nod_height = DataManager.read_float(settings, "nod_height", 0.0)
	if not citizen.has("waypoints"):
		position = DataManager.read_vector3(citizen, "position", Vector3.ZERO)
		facing = _read_facing(citizen)
		return
	for point: Variant in DataManager.read_array(citizen, "waypoints"):
		_waypoints.append(DataManager.read_vector3({"point": point}, "point", Vector3.ZERO))
	position = _waypoints[0]
	_walk_speed = DataManager.read_float(settings, "walk_speed", 0.0) * (
		DataManager.read_float(citizen, "speed_scale", 1.0) if citizen.has("speed_scale") else 1.0)


## Warga yang meminjam sprite penjaga toko tetap memakai gambar aslinya, bukan seragam penjaga.
func get_sprite_data() -> Dictionary:
	if DataManager.has_entry("npcs", npc_id):
		return DataManager.get_entry("npcs", npc_id)
	return super()


func settle(new_facing: CharacterSprite3D.Facing) -> void:
	super(new_facing)
	_rest_facing = new_facing


func is_engaged() -> bool:
	return super() or _bark_left > 0.0


## Yang duduk atau punya jalurnya sendiri tidak diatur CastleLife.
func can_have_routine() -> bool:
	return not _is_seated and not _is_walking()


func _process(delta: float) -> void:
	if not visible:
		return
	if _bark_left > 0.0:
		_bark_left -= delta
		if _bark_left <= 0.0:
			_finish_bark()
	elif _is_highlighted or has_routine:
		# Menunggu selagi pemain ada di dekatnya, agar mudah diajak bicara.
		return
	elif _wait_left > 0.0:
		_wait_left -= delta
	elif _is_walking():
		_walk(delta)
	else:
		_nod()
		_wait_left = _pick_seconds(_nod_range)


func interact(player_position: Vector3) -> void:
	_stop_nod()
	if not _is_seated:
		_face_player(player_position)
	_bark_left = _bark_seconds
	# Balon "..." digantikan balon ucapannya.
	_bubble.set_active(false)
	EventBus.bark_requested.emit(self, _get_next_line(), _bark_seconds)


func set_highlighted(is_highlighted: bool) -> void:
	_is_highlighted = is_highlighted
	_bubble.set_active(is_highlighted and _bark_left <= 0.0)
	if is_highlighted and _bark_left <= 0.0 and _is_walking():
		_sprite.show_idle(facing)


func _is_walking() -> bool:
	return _waypoints.size() > 1


func _walk(delta: float) -> void:
	var target: Vector3 = _waypoints[_waypoint_index]
	var direction: Vector3 = target - position
	position = position.move_toward(target, _walk_speed * delta)
	if not position.is_equal_approx(target):
		facing = CharacterSprite3D.get_moving_facing(
			Vector2(direction.x, direction.z), facing)
		_sprite.advance_walk(facing, delta)
		return
	if _waypoint_index == 0:
		_waypoint_step = 1
	elif _waypoint_index == _waypoints.size() - 1:
		_waypoint_step = -1
	else:
		_waypoint_index += _waypoint_step
		return
	# Beristirahat sebentar di kedua ujung jalur.
	_waypoint_index += _waypoint_step
	_wait_left = _pick_seconds(_pause_range)
	_sprite.show_idle(facing)


func _finish_bark() -> void:
	if not _is_seated:
		_sprite.show_idle(facing if _is_walking() else _rest_facing)
	_bubble.set_active(_is_highlighted)


## Dua anggukan kecil, tanda ia sedang berbicara dengan teman ngobrolnya.
func _nod() -> void:
	_stop_nod()
	_nod_tween = create_tween().set_loops(2).set_trans(Tween.TRANS_SINE)
	_nod_tween.tween_property(
		_sprite, "position:y", _stand_height + _nod_height, NOD_SECONDS)
	_nod_tween.tween_property(_sprite, "position:y", _stand_height, NOD_SECONDS)


func _stop_nod() -> void:
	if _nod_tween != null:
		_nod_tween.kill()
	_sprite.position.y = _stand_height


func _pick_seconds(seconds: Vector2) -> float:
	return randf_range(seconds.x, seconds.y)


func _read_range(settings: Dictionary, key: String) -> Vector2:
	var limits: Array = DataManager.read_array(settings, key)
	return Vector2(float(limits[0]), float(limits[1])) if limits.size() == 2 else Vector2.ONE
