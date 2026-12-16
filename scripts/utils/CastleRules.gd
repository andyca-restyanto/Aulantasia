class_name CastleRules
extends RefCounted
## Aturan level Kastil Aethel-Crown dari `castle.json`.
##
## Level yang diraih dihitung dari Rekrutan Aktif: semua Gema yang sudah direkrut, termasuk anggota
## party, cadangan, yang menunggu di bar, dan spesialis markas. Level kastil sendiri baru naik lewat
## adegannya (`dialogue_id` level itu), satu level tiap pemain bermalam (lihat CastleProgress).

const TABLE: String = "castle"
## Menyala setelah pemain bermalam sejak kastil dimiliki; dimatikan CastleProgress.
const NIGHT_FLAG: String = "castle_night_passed"


static func is_owned() -> bool:
	return GameState.get_flag(
		DataManager.read_string(DataManager.get_entry(TABLE, "rules"), "obtained_flag", ""))


## Rekrutan Aktif; Guest tidak dihitung.
static func get_active_recruits() -> int:
	return GameState.recruited_echoes.size()


static func get_max_level() -> int:
	return DataManager.get_entry(TABLE, "levels").size()


## Level kastil sekarang; 0 = belum dimiliki.
static func get_level() -> int:
	var level: int = 0
	while level < get_max_level() and GameState.get_flag(
			DataManager.read_string(get_level_data(level + 1), "flag", "")):
		level += 1
	return level


## Level tertinggi yang syarat jumlah rekrutannya sudah terpenuhi.
static func get_earned_level() -> int:
	var level: int = 0
	while level < get_max_level() and get_active_recruits() >= get_required_recruits(level + 1):
		level += 1
	return level


static func get_required_recruits(level: int) -> int:
	return DataManager.read_int(get_level_data(level), "min_echoes", 0)


static func get_level_data(level: int) -> Dictionary:
	return DataManager.read_dict(DataManager.get_entry(TABLE, "levels"), str(level))


## Level yang membuka sebuah area. `expansion` 0 = areanya sendiri (`opens`), 1 dan seterusnya =
## perluasannya yang ke berapa (`expands`). 0 bila tidak ada di data.
static func get_area_level(area_id: String, expansion: int = 0) -> int:
	var expansions_found: int = 0
	for level: int in range(1, get_max_level() + 1):
		var data: Dictionary = get_level_data(level)
		if expansion == 0:
			if DataManager.read_array(data, "opens").has(area_id):
				return level
		elif DataManager.read_array(data, "expands").has(area_id):
			expansions_found += 1
			if expansions_found == expansion:
				return level
	push_warning("CastleRules: area '%s' (perluasan %d) tidak ada." % [area_id, expansion])
	return 0


static func is_area_open(area_id: String, expansion: int = 0) -> bool:
	var level: int = get_area_level(area_id, expansion)
	return level > 0 and get_level() >= level


static func is_facility_open(facility_id: String) -> bool:
	var facility: Dictionary = get_facility(facility_id)
	return (
		get_level() >= DataManager.read_int(facility, "unlock_level", 1)
		and is_area_open(DataManager.read_string(facility, "area", "")))


static func get_facility(facility_id: String) -> Dictionary:
	return DataManager.read_dict(DataManager.get_entry(TABLE, "facilities"), facility_id)


## Fasilitas di sebuah lantai; -1 = ruang bawah tanah.
static func get_facilities_on_floor(floor_number: int) -> Array[String]:
	var areas: Dictionary = DataManager.get_entry(TABLE, "areas")
	var ids: Array[String] = []
	for facility_id: String in DataManager.get_entry(TABLE, "facilities"):
		var area: Dictionary = DataManager.read_dict(
			areas, DataManager.read_string(get_facility(facility_id), "area", ""))
		if DataManager.read_int(area, "floor", 0) == floor_number:
			ids.append(facility_id)
	return ids


## Nilai untuk teks keterangan kastil (`castle_status` di `field_text.json`).
static func get_status_values() -> Dictionary:
	var level: int = get_level()
	var max_level: int = get_max_level()
	return {
		"level": level,
		"count": get_active_recruits(),
		"max": DataManager.read_int(get_level_data(max_level), "max_echoes", 0),
		"required": get_required_recruits(mini(level + 1, max_level))}
