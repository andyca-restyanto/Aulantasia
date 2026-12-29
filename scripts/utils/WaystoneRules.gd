class_name WaystoneRules
extends RefCounted
## Aturan Batu Jalan milik Nahla: pulang ke markas lewat Key Item Batu Pulang, dan berangkat dari markas
## ke kota yang sudah pernah dikunjungi (WaystoneUI). Datanya `waystones.json`.
##
## Tujuan tiap kota tidak ditulis di sana: keduanya dibaca dari data yang sudah ada, yaitu `condition`
## lokasinya di `world_view.json` (sudah dijelajahi) dan `destinations` di `maps.json` (sedang terbuka).
## Jadi Batu Jalan tidak pernah membuka tempat yang belum bisa dimasuki lewat jalan biasa.

const TABLE: String = "waystones"


## Kota yang bisa dituju, per wilayah: `[{"name": String, "towns": Array[String]}]`. Wilayah kosong dilewati.
static func get_open_regions() -> Array[Dictionary]:
	var open_regions: Array[Dictionary] = []
	for entry: Variant in DataManager.read_array(DataManager.get_entry(TABLE, "regions"), "list"):
		var region: Dictionary = entry if entry is Dictionary else {}
		if not WorldViewRules.is_open(region, "condition"):
			continue
		# Syarat tambahan per kota (`town_conditions`), mis. kota yang masih diduduki musuh.
		var conditions: Dictionary = region.get("town_conditions", {})
		var towns: Array[String] = []
		for town: Variant in DataManager.read_array(region, "towns"):
			if (
					WorldViewRules.is_open(conditions, str(town))
					and not get_destination(str(town)).is_empty()):
				towns.append(str(town))
		if not towns.is_empty():
			open_regions.append({"name": DataManager.read_string(region, "name", ""), "towns": towns})
	return open_regions


## `{"scene_path", "spawn_id"}` pintu masuk kota, atau kosong bila belum dikunjungi atau sedang tertutup.
static func get_destination(location_id: String) -> Dictionary:
	var location: Dictionary = DataManager.read_dict(
		WorldViewRules.get_section("locations"), location_id)
	if location.is_empty() or not WorldViewRules.is_open(location, "condition"):
		return {}
	var region: Dictionary = DataManager.get_entry(
		"maps", DataManager.read_string(location, "region", ""))
	var data: Dictionary = DataManager.read_dict(
		DataManager.read_dict(region, "locations"), location_id)
	for entry: Variant in DataManager.read_array(data, "destinations"):
		var destination: Dictionary = entry if entry is Dictionary else {}
		if WorldViewRules.is_open(destination, "condition"):
			return destination
	return {}


## Alasan Batu Pulang tidak bisa dipakai di peta `map_id` sekarang; kosong bila bisa.
static func get_return_block(map_id: String) -> String:
	for entry: Variant in DataManager.read_array(
			DataManager.get_entry(TABLE, "blocks_return"), "list"):
		var block: Dictionary = entry if entry is Dictionary else {}
		if not WorldViewRules.is_open(block, "condition"):
			continue
		for pattern: Variant in DataManager.read_array(block, "maps"):
			if map_id.match(str(pattern)):
				return DataManager.read_string(block, "text", "")
	return ""


static func return_home() -> void:
	_travel(DataManager.get_entry(TABLE, "home"))


static func travel_to(location_id: String) -> void:
	var destination: Dictionary = get_destination(location_id)
	if destination.is_empty():
		push_warning("WaystoneRules: '%s' belum bisa dituju." % location_id)
		return
	_travel(destination)


static func _travel(destination: Dictionary) -> void:
	EventBus.scene_fade_requested.emit(DataManager.read_float(
		DataManager.get_entry(TABLE, "home"), "fade_seconds", 0.0))
	EventBus.scene_change_requested.emit(
		DataManager.read_string(destination, "scene_path", ""),
		DataManager.read_optional_string(destination, "spawn_id"))
