class_name EncounterManager
extends Node
## Pertarungan acak di field. Jarak, wilayah, dan syaratnya dari `random_encounters` di
## `maps.json`; zona dan jumlah monsternya dari `encounters.json`; monsternya sendiri dari
## `monsters.json` (`zone`, dengan peluang sebanding `encounter_weight`).

const ROW_SIZE: int = GameState.FRONT_ROW_SIZE
## Urutan mengisi satu baris: tengah dulu, lalu sisi-sisinya.
const ROW_FILL_ORDER: Array[int] = [1, 0, 2]

## Isi `random_encounters` map sekarang; kosong = tidak ada pertarungan acak.
var _settings: Dictionary = {}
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
	var pool: Array[String] = _get_zone_monsters(DataManager.read_string(encounter, "zone", ""))
	var monster_ids: Array[String] = []
	var short_range_count: int = 0
	while monster_ids.size() < count and not pool.is_empty():
		var monster_id: String = _pick_weighted(pool)
		monster_ids.append(monster_id)
		if _get_weapon_range(monster_id) == "S":
			short_range_count += 1
			# Jangkauan S tidak berguna di baris belakang, jadi cukup sebanyak baris depan.
			if short_range_count == ROW_SIZE:
				pool = pool.filter(
					func(id: String) -> bool: return _get_weapon_range(id) != "S")
	return _arrange(monster_ids)


static func _get_zone_monsters(zone: String) -> Array[String]:
	return DataManager.get_ids("monsters").filter(func(monster_id: String) -> bool:
		var monster: Dictionary = DataManager.get_enemy(monster_id)
		return (
			DataManager.read_string(monster, "zone", "") == zone
			and not DataManager.read_bool(monster, "is_boss", false)
			and _get_weight(monster_id) > 0.0))


static func _pick_weighted(monster_ids: Array[String]) -> String:
	var weights: Array[float] = []
	var total: float = 0.0
	for monster_id: String in monster_ids:
		weights.append(_get_weight(monster_id))
		total += weights.back()
	var roll: float = randf() * total
	for index: int in monster_ids.size():
		roll -= weights[index]
		if roll < 0.0:
			return monster_ids[index]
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


func _is_active_at(world_position: Vector3) -> bool:
	if (
			_settings.has("condition")
			and not GameState.is_condition_met(DataManager.read_dict(_settings, "condition"))):
		return false
	if not _settings.has("area"):
		return true
	var area: Dictionary = DataManager.read_dict(_settings, "area")
	var from: Vector3 = DataManager.read_vector3(area, "from", Vector3.ZERO)
	var to: Vector3 = DataManager.read_vector3(area, "to", Vector3.ZERO)
	return (
		world_position.x >= from.x and world_position.x <= to.x
		and world_position.z >= from.z and world_position.z <= to.z)


func _reset_distance() -> void:
	_distance_left = randf_range(
		DataManager.read_float(_settings, "min_distance", 0.0),
		DataManager.read_float(_settings, "max_distance", 0.0))


func _on_event_bus_map_entered(map_id: String, _display_name: String) -> void:
	var map_data: Dictionary = DataManager.get_entry("maps", map_id)
	_settings = {}
	if map_data.has("random_encounters"):
		_settings = DataManager.read_dict(map_data, "random_encounters")
		_reset_distance()


## Hanya langkah di dalam wilayah monster yang dihitung.
func _on_event_bus_player_moved(world_position: Vector3) -> void:
	if _settings.is_empty():
		return
	var step: float = (
		world_position.distance_to(_last_position) if _last_position.is_finite() else 0.0)
	_last_position = world_position
	if not _is_active_at(world_position):
		return
	_distance_left -= step
	if _distance_left > 0.0:
		return
	_reset_distance()
	var request: BattleRequest = BattleRequest.new()
	request.encounter_id = DataManager.read_string(_settings, "encounter_id", "")
	request.enemy_slots = create_formation(
		DataManager.get_encounter(request.encounter_id), GameState.active_party.size())
	EventBus.battle_requested.emit(request)
