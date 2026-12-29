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
## Kunci markas di `shops.json`.
const TOWN_ID: String = "aethel_crown"


static func is_owned() -> bool:
	return GameState.get_flag(
		DataManager.read_string(DataManager.get_entry(TABLE, "rules"), "obtained_flag", ""))


## Rekrutan Aktif; Guest tidak dihitung. Gema yang gugur tetap dihitung supaya kastil tidak mundur.
static func get_active_recruits() -> int:
	return GameState.get_gathered_echo_count()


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


## Fasilitas di sebuah lantai; -1 = ruang bawah tanah, 0 = halaman dan dermaga. `area_id` membatasinya
## ke satu area, untuk lantai yang terbagi ke beberapa scene.
static func get_facilities_on_floor(floor_number: int, area_id: String = "") -> Array[String]:
	var ids: Array[String] = []
	for facility_id: String in DataManager.get_entry(TABLE, "facilities"):
		if is_area_in(
				DataManager.read_string(get_facility(facility_id), "area", ""),
				floor_number, area_id):
			ids.append(facility_id)
	return ids


## `true` bila `candidate_id` adalah `area_id`, atau ada di lantai itu bila `area_id` kosong.
static func is_area_in(candidate_id: String, floor_number: int, area_id: String = "") -> bool:
	if not area_id.is_empty():
		return candidate_id == area_id
	return get_floor(candidate_id) == floor_number


## Nama ruangan yang tidak punya fasilitas, juga tulisan papan arah tangga (`rooms`).
static func get_room_name(room_id: String) -> String:
	return DataManager.read_string(DataManager.get_entry(TABLE, "rooms"), room_id, room_id)


static func get_area_name(area_id: String) -> String:
	return DataManager.read_string(DataManager.read_dict(
		DataManager.get_entry(TABLE, "areas"), area_id), "name", area_id)


## Fasilitas yang melayani pemain sebagai toko (`shop`) atau bengkel tempa (`service`).
static func is_service(facility_id: String) -> bool:
	var facility: Dictionary = get_facility(facility_id)
	return facility.has("shop") or facility.has("service")


## Petarung bisa ikut party kapan saja, jadi ia tidak boleh menjadi penjual, penjaga penginapan,
## atau pandai besi di markas. Posisi itu untuk spesialis markas atau petugas dari `npcs.json`.
static func can_run_service(npc_id: String) -> bool:
	return not DataManager.has_entry("characters", npc_id) or not GameState.is_combatant(npc_id)


## Fasilitas tempat seorang rekrutan bertugas; kosong bila ia tidak punya ruangan.
static func get_post(character_id: String) -> String:
	var facility_id: String = DataManager.read_optional_string(
		DataManager.get_character(character_id), "castle_facility")
	if not DataManager.get_entry(TABLE, "facilities").has(facility_id):
		return ""
	if is_service(facility_id) and not can_run_service(character_id):
		push_warning("CastleRules: petarung '%s' tidak boleh bertugas di '%s'." % [
			character_id, facility_id])
		return ""
	return facility_id


static func is_post_open(character_id: String) -> bool:
	var facility_id: String = get_post(character_id)
	return not facility_id.is_empty() and is_facility_open(facility_id)


## Party aktif, cadangan, dan Guest ikut rombongan, jadi mereka tidak terlihat di kastil. Yang
## terlihat adalah yang menunggu di bar dan spesialis markas.
static func is_resident(character_id: String) -> bool:
	return (
		character_id != GameState.get_protagonist_id()
		and GameState.is_recruited(character_id) and not GameState.is_absent(character_id)
		and not GameState.active_party.has(character_id)
		and not GameState.reserve_party.has(character_id)
		and not GameState.guest_party.has(character_id))


static func get_spot(spot_id: String) -> Dictionary:
	return DataManager.read_dict(DataManager.read_dict(
		DataManager.get_entry(TABLE, "roaming"), "spots"), spot_id)


## Mengundi tempat berdiri bagi penghuni yang tidak punya ruangan atau ruangannya belum terbuka.
## Yang sudah punya tempat tidak dipindahkan, dan satu tempat hanya untuk satu orang. Bila
## tempatnya habis, sisanya tidak ditampilkan.
static func assign_spots() -> void:
	var spots: Dictionary = DataManager.read_dict(
		DataManager.get_entry(TABLE, "roaming"), "spots")
	var taken: Dictionary[String, String] = GameState.castle_spots
	for character_id: String in taken.keys():
		if not spots.has(taken[character_id]) or is_post_open(character_id):
			taken.erase(character_id)
	var free_spots: Array = spots.keys().filter(
		func(spot_id: String) -> bool:
			return not taken.values().has(spot_id) and is_area_open(
				DataManager.read_string(get_spot(spot_id), "area", "")))
	free_spots.shuffle()
	# Spesialis markas didahulukan: petarung yang tidak kebagian tempat masih bisa ditemui di bar.
	var recruits: Array[String] = GameState.get_recruited_ids()
	var waiting: Array[String] = recruits.filter(
		func(id: String) -> bool: return not GameState.is_combatant(id))
	waiting.append_array(recruits.filter(GameState.is_combatant))
	for character_id: String in waiting:
		if free_spots.is_empty():
			return
		if (
				is_resident(character_id) and not taken.has(character_id)
				and not is_post_open(character_id)):
			taken[character_id] = free_spots.pop_back()


static func get_floor(area_id: String) -> int:
	return DataManager.read_int(DataManager.read_dict(
		DataManager.get_entry(TABLE, "areas"), area_id), "floor", 0)


## Nilai untuk teks keterangan kastil (`castle_status` di `field_text.json`).
static func get_status_values() -> Dictionary:
	var level: int = get_level()
	var max_level: int = get_max_level()
	return {
		"level": level,
		"count": get_active_recruits(),
		"max": DataManager.read_int(get_level_data(max_level), "max_echoes", 0),
		"required": get_required_recruits(mini(level + 1, max_level))}


## Adegan kenaikan level yang akan diputar CastleProgress malam ini; `""` bila belum bermalam,
## Rekrutan Aktif belum cukup, atau semua level sudah dibuka.
static func get_pending_level_dialogue() -> String:
	if not GameState.get_flag(NIGHT_FLAG):
		return ""
	var next_level: int = get_level() + 1
	if next_level > get_earned_level():
		return ""
	var dialogue_id: String = DataManager.read_string(get_level_data(next_level), "dialogue_id", "")
	return dialogue_id if GameState.can_trigger_dialogue(dialogue_id) else ""


## `true` bila ada adegan yang menunggu di Balairung: salah satu `event_hall.dialogues` di
## `castle.json` sudah bisa dipicu, atau kenaikan level kastil tertunda.
static func has_pending_hall_event() -> bool:
	if not get_pending_level_dialogue().is_empty():
		return true
	for dialogue_id: Variant in DataManager.read_array(_get_event_hall(), "dialogues"):
		if GameState.can_trigger_dialogue(str(dialogue_id)):
			return true
	return false


## Kunci `notices` di `field_text.json` untuk petunjuk ke Balairung.
static func get_event_hall_notice() -> String:
	return DataManager.read_string(_get_event_hall(), "notice", "")


## Kebun Oswin: `planted_flag`, lalu `stage_flags` yang menyala satu per satu tiap bermalam.
static func get_garden() -> Dictionary:
	return DataManager.get_entry(TABLE, "garden")


## Ekspedisi Fabrizio: bentuknya sama dengan kebun, hasilnya siap setelah sekali bermalam.
static func get_expedition() -> Dictionary:
	return DataManager.get_entry(TABLE, "expedition")


## Jatah sekali tiap bermalam (mis. obat Hollis), dimatikan lagi setelah bermalam.
static func get_nightly_flags() -> Array[String]:
	var flags: Array[String] = []
	flags.assign(DataManager.read_array(DataManager.get_entry(TABLE, "nightly"), "flags"))
	return flags


## Tambahan statistik dari hidangan Jossa yang sedang berlaku (`meals.dishes` di `castle.json`).
static func get_meal_bonus() -> Dictionary[String, int]:
	var bonus: Dictionary[String, int] = {}
	var dishes: Dictionary = DataManager.read_dict(DataManager.get_entry(TABLE, "meals"), "dishes")
	for flag: String in dishes:
		if not GameState.get_flag(flag):
			continue
		var stats: Dictionary = DataManager.read_dict(dishes, flag)
		for stat: String in stats:
			bonus[stat] = bonus.get(stat, 0) + DataManager.read_int(stats, stat, 0)
	return bonus


## Semua flag hidangan, dimatikan lagi setelah bermalam.
static func get_meal_flags() -> Array[String]:
	var flags: Array[String] = []
	flags.assign(DataManager.read_dict(DataManager.get_entry(TABLE, "meals"), "dishes").keys())
	return flags


static func _get_event_hall() -> Dictionary:
	return DataManager.get_entry(TABLE, "event_hall")


## Lantai yang bisa dituju lift Gimble (`lift.stops` di `castle.json`); yang belum terbuka tidak disebut.
static func get_lift_stops() -> Array[Dictionary]:
	var stops: Array[Dictionary] = []
	for entry: Variant in DataManager.read_array(DataManager.get_entry(TABLE, "lift"), "stops"):
		var stop: Dictionary = entry if entry is Dictionary else {}
		if GameState.is_condition_met(DataManager.read_dict(stop, "condition")):
			stops.append(stop)
	return stops
