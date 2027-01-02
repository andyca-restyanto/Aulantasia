class_name EncounterManager
extends Node
## Pertarungan acak di field. Jarak, wilayah, dan syaratnya dari `random_encounters` di
## `maps.json`; zona dan jumlah monsternya dari `encounters.json`; monsternya sendiri dari
## `monsters.json` (`zone`, dengan peluang sebanding `encounter_weight`).
##
## Sebagai ganti `zone`, encounter bisa punya `groups`: tiap pertarungan memilih satu kelompok
## menurut `weight`, lalu semua musuhnya dari `monsters` kelompok itu (ID monster dan bobotnya),
## mis. kawanan monster gua atau regu pengintai Zepharion.
##
## Map luas bisa memuat beberapa wilayah lewat `zones`; isi tiap entrinya sama dengan
## `random_encounters` biasa. Langkah di atas `safe_paths` (jalan setapak) tidak dihitung.
##
## `level_range` (`min`, `max`) mengganti rentang level monsternya di wilayah itu, mis. agar hutan
## makin berbahaya dari area ke area.
##
## Di layar biasa (hutan, gua, dungeon; bukan peta ber-`zones`) jaraknya dikalikan `screen_distance_scale`
## dan pertarungannya dibatasi `maximum_per_screen` (`random_encounters` di `battle_rules.json`).

const ROW_SIZE: int = GameState.FRONT_ROW_SIZE
## Urutan mengisi satu baris: tengah dulu, lalu sisi-sisinya.
const ROW_FILL_ORDER: Array[int] = [1, 0, 2]

## Layar yang sedang dihitung dan jumlah pertarungan acaknya. Statis karena scene peta dimuat ulang sesudah
## tiap pertarungan; mulai dari nol lagi begitu pemain masuk layar lain.
static var _screen_id: String = ""
static var _screen_battles: int = 0

## Wilayah monster di map sekarang; kosong = tidak ada pertarungan acak.
var _zones: Array[Dictionary] = []
## Wilayah tempat `_distance_left` dihitung; -1 = belum masuk wilayah mana pun.
var _zone_index: int = -1
var _safe_paths: Array[SafePath] = []
## `true` untuk layar biasa, `false` untuk peta luas ber-`zones`.
var _is_screen: bool = false
var _distance_left: float = 0.0
var _last_position: Vector3 = Vector3.INF


func _ready() -> void:
	EventBus.map_entered.connect(_on_event_bus_map_entered)
	EventBus.player_moved.connect(_on_event_bus_player_moved)


## Formasi acak dari monster di zona entri `encounter`, tanpa boss dan monster berbobot 0
## (khusus cerita): ID monster per slot musuh, `null` = kosong.
## Jumlahnya dibatasi agar tidak terlalu jauh di atas `party_size`.
static func create_formation(encounter: Dictionary, party_size: int) -> Array:
	var minimum: int = DataManager.read_int(encounter, "minimum_monsters", 1)
	var maximum: int = mini(
		DataManager.read_int(encounter, "maximum_monsters", minimum),
		party_size + DataManager.read_int(encounter, "maximum_over_party", 0))
	var count: int = randi_range(minimum, maxi(minimum, maximum))
	var weights: Dictionary[String, float] = _get_monster_weights(encounter)
	var pool: Array[String] = weights.keys()
	var monster_ids: Array[String] = []
	var short_range_count: int = 0
	while monster_ids.size() < count and not pool.is_empty():
		var monster_id: String = _pick_weighted(pool, weights)
		monster_ids.append(monster_id)
		if _get_weapon_range(monster_id) == "S":
			short_range_count += 1
			# Jangkauan S tidak berguna di baris belakang, jadi cukup sebanyak baris depan.
			if short_range_count == ROW_SIZE:
				pool = pool.filter(
					func(id: String) -> bool: return _get_weapon_range(id) != "S")
	return _arrange(monster_ids)


## Monster yang bisa muncul di `encounter` beserta bobot peluangnya.
static func _get_monster_weights(encounter: Dictionary) -> Dictionary[String, float]:
	var weights: Dictionary[String, float] = {}
	if not encounter.has("groups"):
		for monster_id: String in _get_zone_monsters(
				DataManager.read_string(encounter, "zone", "")):
			weights[monster_id] = _get_weight(monster_id)
		return weights
	var groups: Array = DataManager.read_array(encounter, "groups")
	var group_weights: PackedFloat32Array = []
	for group: Dictionary in groups:
		group_weights.append(DataManager.read_float(group, "weight", 1.0))
	var index: int = RandomNumberGenerator.new().rand_weighted(group_weights)
	if index == -1:
		return weights
	var monsters: Dictionary = DataManager.read_dict(groups[index], "monsters")
	for monster_id: String in monsters:
		weights[monster_id] = DataManager.read_float(monsters, monster_id, 0.0)
	return weights


static func _get_zone_monsters(zone: String) -> Array[String]:
	return DataManager.get_ids("monsters").filter(func(monster_id: String) -> bool:
		var monster: Dictionary = DataManager.get_enemy(monster_id)
		return (
			DataManager.read_string(monster, "zone", "") == zone
			and not DataManager.read_bool(monster, "is_boss", false)
			and _get_weight(monster_id) > 0.0))


static func _pick_weighted(
		monster_ids: Array[String], weights: Dictionary[String, float]) -> String:
	var total: float = 0.0
	for monster_id: String in monster_ids:
		total += weights[monster_id]
	var roll: float = randf() * total
	for monster_id: String in monster_ids:
		roll -= weights[monster_id]
		if roll < 0.0:
			return monster_id
	return monster_ids.back()


## Jangkauan S dan M mengisi baris depan dulu, L baris belakang dulu.
static func _arrange(monster_ids: Array[String]) -> Array:
	var slots: Array = []
	slots.resize(ROW_SIZE * 2)
	for weapon_range: String in ["S", "M", "L"]:
		for monster_id: String in monster_ids:
			if _get_weapon_range(monster_id) != weapon_range:
				continue
			var row_starts: Array[int] = [0, ROW_SIZE]
			if weapon_range == "L":
				row_starts.reverse()
			for row_start: int in row_starts:
				var slot: int = _find_empty_slot(slots, row_start)
				if slot != -1:
					slots[slot] = monster_id
					break
	return slots


static func _find_empty_slot(slots: Array, row_start: int) -> int:
	for offset: int in ROW_FILL_ORDER:
		if slots[row_start + offset] == null:
			return row_start + offset
	return -1


static func _get_weight(monster_id: String) -> float:
	return DataManager.read_float(DataManager.get_enemy(monster_id), "encounter_weight", 0.0)


static func _get_weapon_range(monster_id: String) -> String:
	return DataManager.read_string(
		DataManager.read_dict(DataManager.get_enemy(monster_id), "weapon"), "range", "S")


## Indeks wilayah monster di posisi itu; -1 bila aman.
func _find_zone(world_position: Vector3) -> int:
	for path: SafePath in _safe_paths:
		if path.contains(Vector2(world_position.x, world_position.z)):
			return -1
	for index: int in _zones.size():
		if _is_active_at(_zones[index], world_position):
			return index
	return -1


func _is_active_at(zone: Dictionary, world_position: Vector3) -> bool:
	if (
			zone.has("condition")
			and not GameState.is_condition_met(DataManager.read_dict(zone, "condition"))):
		return false
	if not zone.has("area"):
		return true
	var area: Dictionary = DataManager.read_dict(zone, "area")
	var from: Vector3 = DataManager.read_vector3(area, "from", Vector3.ZERO)
	var to: Vector3 = DataManager.read_vector3(area, "to", Vector3.ZERO)
	return (
		world_position.x >= from.x and world_position.x <= to.x
		and world_position.z >= from.z and world_position.z <= to.z)


func _reset_distance() -> void:
	_distance_left = randf_range(
		_scale_distance(DataManager.read_float(_zones[_zone_index], "min_distance", 0.0)),
		_scale_distance(DataManager.read_float(_zones[_zone_index], "max_distance", 0.0)))


## Memendekkan jarak di layar biasa, tetapi tidak di bawah `screen_minimum_distance`. Jarak yang dari awal
## sudah lebih pendek tidak berubah.
func _scale_distance(distance: float) -> float:
	if not _is_screen:
		return distance
	var rules: Dictionary = _get_rules()
	return maxf(
		distance * DataManager.read_float(rules, "screen_distance_scale", 1.0),
		minf(distance, DataManager.read_float(rules, "screen_minimum_distance", 0.0)))


static func _get_rules() -> Dictionary:
	return DataManager.get_entry("battle_rules", "random_encounters")


static func _has_reached_screen_limit() -> bool:
	return _screen_battles >= DataManager.read_int(_get_rules(), "maximum_per_screen", 15)


func _on_event_bus_map_entered(map_id: String, _display_name: String) -> void:
	var map_data: Dictionary = DataManager.get_entry("maps", map_id)
	_zones.clear()
	_safe_paths.clear()
	_zone_index = -1
	if map_id != _screen_id:
		_screen_id = map_id
		_screen_battles = 0
	if not map_data.has("random_encounters"):
		return
	var settings: Dictionary = DataManager.read_dict(map_data, "random_encounters")
	_is_screen = not settings.has("zones")
	if not _is_screen:
		_zones.assign(DataManager.read_array(settings, "zones"))
	else:
		_zones.append(settings)
	if settings.has("safe_paths"):
		for path: Dictionary in DataManager.read_array(settings, "safe_paths"):
			_safe_paths.append(SafePath.new(path))


## Hanya langkah di dalam wilayah monster yang dihitung.
func _on_event_bus_player_moved(world_position: Vector3) -> void:
	if _zones.is_empty() or (_is_screen and _has_reached_screen_limit()):
		return
	var step: float = (
		world_position.distance_to(_last_position) if _last_position.is_finite() else 0.0)
	_last_position = world_position
	var zone_index: int = _find_zone(world_position)
	if zone_index == -1:
		return
	if zone_index != _zone_index:
		_zone_index = zone_index
		_reset_distance()
	_distance_left -= step
	if _distance_left > 0.0:
		return
	_reset_distance()
	_screen_battles += 1
	var request: BattleRequest = BattleRequest.new()
	request.encounter_id = DataManager.read_string(_zones[_zone_index], "encounter_id", "")
	request.can_escape = true
	request.enemy_slots = create_formation(
		DataManager.get_encounter(request.encounter_id), GameState.active_party.size())
	request.enemy_level_range = _get_level_range(_zones[_zone_index])
	EventBus.battle_requested.emit(request)


## Rentang level wilayah itu, atau nol bila mengikuti `level_range` tiap monster.
func _get_level_range(zone: Dictionary) -> Vector2i:
	if not zone.has("level_range"):
		return Vector2i.ZERO
	var level_range: Dictionary = DataManager.read_dict(zone, "level_range")
	var minimum: int = maxi(1, DataManager.read_int(level_range, "min", 1))
	return Vector2i(minimum, maxi(minimum, DataManager.read_int(level_range, "max", minimum)))


## Jalan setapak: garis patah selebar `width` dari titik-titik `[x, z]`.
class SafePath:
	var _points: PackedVector2Array = PackedVector2Array()
	var _half_width: float = 0.0

	func _init(data: Dictionary) -> void:
		_half_width = DataManager.read_float(data, "width", 0.0) * 0.5
		for point: Array in DataManager.read_array(data, "points"):
			_points.append(Vector2(float(str(point[0])), float(str(point[1]))))

	func contains(ground_position: Vector2) -> bool:
		for index: int in _points.size() - 1:
			var closest: Vector2 = Geometry2D.get_closest_point_to_segment(
				ground_position, _points[index], _points[index + 1])
			if closest.distance_to(ground_position) <= _half_width:
				return true
		return false
