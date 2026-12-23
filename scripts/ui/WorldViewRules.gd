class_name WorldViewRules
extends RefCounted
## Pembaca `world_view.json` dan `rivers.json` untuk layar World Map (WorldMapUI).
##
## Semua posisi yang dikembalikan memakai satu koordinat dunia: koordinat `world_map` apa adanya,
## sedangkan `central_map` digeser menurut `offset`-nya di `regions`.

const TABLE: String = "world_view"
## Sama dengan `steps` di `smooth()` pada tools/build_central_rivers.py.
const CURVE_STEPS: int = 10
## Key Item yang menambahkan jumlah peti tersisa pada nama dungeon.
const ATLAS_ITEM: String = "world_atlas"
const CHEST_FLAG: String = "chest_%s_opened"


static func get_section(section: String) -> Dictionary:
	return DataManager.get_entry(TABLE, section)


static func get_text(key: String) -> String:
	return DataManager.read_string(get_section("texts"), key, "")


static func get_view_value(key: String, fallback: float) -> float:
	return DataManager.read_float(get_section("view"), key, fallback)


static func get_map_rect() -> Rect2:
	var map: Dictionary = get_section("map")
	return Rect2(_read_point(map, "origin"), _read_point(map, "size"))


static func get_region_offset(region_id: String) -> Vector2:
	return _read_point(DataManager.read_dict(get_section("regions"), region_id), "offset")


## Nama lokasi dari `locations` petanya di `maps.json`, jadi sama dengan yang tampil di peta.
##
## Lokasi ber-`name` (dungeon) memakai nama itu, dan yang ber-`map` memakai nama peta itu. Selama flag `closed_until` belum menyala, namanya ditambah
## keterangan bahwa jalannya belum terbuka.
static func get_location_name(location_id: String) -> String:
	var location: Dictionary = DataManager.read_dict(get_section("locations"), location_id)
	if location.has("name"):
		return DataManager.read_string(location, "name", location_id)
	if location.has("map"):
		var map_id: String = DataManager.read_string(location, "map", "")
		var map_name: String = DataManager.read_string(
			DataManager.get_entry("maps", map_id), "display_name", map_id)
		var closed_flag: String = DataManager.read_optional_string(location, "closed_until")
		if closed_flag.is_empty() or GameState.get_flag(closed_flag):
			return map_name
		return "%s (%s)" % [map_name, get_text("river_closed")]
	var region: Dictionary = DataManager.get_entry("maps", _get_location_region(location_id))
	var locations: Dictionary = DataManager.read_dict(region, "locations")
	return DataManager.read_string(
		DataManager.read_dict(locations, location_id), "display_name", location_id)


## Nama untuk ditulis di peta: pemilik Atlas juga melihat sisa peti lokasi yang punya `chests` (pola ID
## peti di `loot.json`).
static func get_location_label(location_id: String) -> String:
	var location_name: String = get_location_name(location_id)
	var location: Dictionary = DataManager.read_dict(get_section("locations"), location_id)
	if not location.has("chests") or GameState.get_item_count(ATLAS_ITEM) == 0:
		return location_name
	var pattern: String = DataManager.read_string(location, "chests", "")
	var remaining: int = 0
	for chest_id: String in DataManager.get_ids("loot"):
		if chest_id.match(pattern) and not GameState.get_flag(CHEST_FLAG % chest_id):
			remaining += 1
	return get_text("chests_left").format({"name": location_name, "count": remaining})


static func get_location_position(location_id: String) -> Vector2:
	var location: Dictionary = DataManager.read_dict(get_section("locations"), location_id)
	if location.has("position"):
		return _read_point(location, "position")
	var region_id: String = _get_location_region(location_id)
	var spawns: Dictionary = DataManager.read_dict(DataManager.get_entry("maps", region_id), "spawns")
	var spawn: Vector3 = DataManager.read_vector3(spawns, location_id, Vector3.ZERO)
	return Vector2(spawn.x, spawn.z) + get_region_offset(region_id)


## Lokasi yang sudah dijelajahi, termasuk tempat pemain sekarang.
static func get_discovered_locations(current_location: String) -> Array[String]:
	var discovered: Array[String] = []
	var locations: Dictionary = get_section("locations")
	for location_id: String in locations:
		if (
				location_id == current_location
				or is_open(DataManager.read_dict(locations, location_id), "condition")):
			discovered.append(location_id)
	return discovered


## Tanpa `key` berarti selalu terpenuhi.
static func is_open(data: Dictionary, key: String) -> bool:
	return not data.has(key) or GameState.is_condition_met(DataManager.read_dict(data, key))


## Lokasi yang memuat peta `map_id`; kosong bila peta itu hanya punya `position` (di tengah jalan).
## Peta yang tidak terdaftar memakai lokasi terakhir pemain.
static func find_location(map_id: String) -> String:
	var locations: Dictionary = get_section("locations")
	var place: Dictionary = _find_place(map_id)
	if not place.is_empty():
		return DataManager.read_string(place, "location", "")
	return GameState.world_location_id if locations.has(GameState.world_location_id) else ""


## Posisi peta di tengah jalan yang tidak punya lokasi sendiri, atau `Vector2.INF`.
static func get_place_position(map_id: String) -> Vector2:
	var place: Dictionary = _find_place(map_id)
	return _read_point(place, "position") if place.has("position") else Vector2.INF


static func _find_place(map_id: String) -> Dictionary:
	for entry: Variant in DataManager.read_array(get_section("places"), "list"):
		var place: Dictionary = entry if entry is Dictionary else {}
		for pattern: Variant in DataManager.read_array(place, "maps"):
			if map_id.match(str(pattern)):
				return place
	return {}


## Alur sungai yang sudah dihaluskan, dari danau Aethel-Crown ke hilir.
static func get_river_line(river_id: String) -> PackedVector2Array:
	var offset: Vector2 = get_region_offset(
		DataManager.read_string(get_section("rivers"), "region", ""))
	var line: PackedVector2Array = smooth(read_points(_get_river(river_id), "points"))
	for index: int in line.size():
		line[index] += offset
	return line


## Lanjutan jalur perahu di laut sesudah muara; kosong bila sungainya tidak punya.
static func get_sea_line(river_id: String) -> PackedVector2Array:
	var river: Dictionary = _get_river(river_id)
	return smooth(read_points(river, "sea_route")) if river.has("sea_route") else PackedVector2Array()


static func read_points(data: Dictionary, key: String) -> PackedVector2Array:
	var points: PackedVector2Array = []
	for entry: Variant in DataManager.read_array(data, key):
		points.append(to_point(entry))
	return points


static func to_point(value: Variant) -> Vector2:
	var pair: Array = value if value is Array else []
	if pair.size() != 2:
		push_warning("WorldViewRules: titik harus berupa [x, z], bukan '%s'." % str(value))
		return Vector2.ZERO
	return Vector2(float(pair[0]), float(pair[1]))


static func smooth(points: PackedVector2Array) -> PackedVector2Array:
	var line: PackedVector2Array = []
	for index: int in points.size() - 1:
		var before: Vector2 = points[maxi(index - 1, 0)]
		var after: Vector2 = points[mini(index + 2, points.size() - 1)]
		for step: int in CURVE_STEPS:
			line.append(points[index].cubic_interpolate(
				points[index + 1], before, after, float(step) / CURVE_STEPS))
	if not points.is_empty():
		line.append(points[points.size() - 1])
	return line


static func _get_river(river_id: String) -> Dictionary:
	return DataManager.read_dict(DataManager.get_entry("rivers", "rivers"), river_id)


static func _get_location_region(location_id: String) -> String:
	return DataManager.read_string(
		DataManager.read_dict(get_section("locations"), location_id), "region", "")


static func _read_point(data: Dictionary, key: String) -> Vector2:
	return to_point(DataManager.read_array(data, key))
