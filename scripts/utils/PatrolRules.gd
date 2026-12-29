class_name PatrolRules
extends RefCounted
## Aturan patroli dari `patrols.json` yang tidak bergantung pada satu peta.
##
## Patroli kota yang punya `respawn_area` muncul lagi setiap kali pemain meninggalkan kota itu.
## `respawn_areas` menyebut peta mana saja yang masih termasuk kotanya (pola `*`), jadi masuk ke
## rumah, toko, atau dungeon kota itu tidak dianggap pergi. Setelah kotanya bebas, `condition`
## kotanya yang menghilangkan patrolinya.

const TABLE: String = "patrols"


static func get_towns() -> Dictionary:
	return DataManager.get_entry(TABLE, "towns")


## Peta tempat patroli itu berjaga: kuncinya sendiri, atau `map_id` bila satu peta punya beberapa masa
## patroli (Misstown di Chapter 2 dan Chapter 6).
static func get_map_id(town_id: String, town: Dictionary) -> String:
	var map_id: String = DataManager.read_optional_string(town, "map_id")
	return town_id if map_id.is_empty() else map_id


## `true` bila `map_id` masih termasuk daerah itu.
static func is_in_area(map_id: String, area_id: String) -> bool:
	var patterns: Array = DataManager.read_array(
		DataManager.get_entry(TABLE, "respawn_areas"), area_id)
	return patterns.any(func(pattern: Variant) -> bool: return map_id.match(str(pattern)))


## Dipanggil WorldMap tiap peta dimuat: patroli yang sudah dikalahkan di daerah lain berjaga lagi.
static func restore_guards(entered_map_id: String) -> void:
	var towns: Dictionary = get_towns()
	for town_map_id: String in towns:
		var town: Dictionary = DataManager.read_dict(towns, town_map_id)
		var area_id: String = DataManager.read_optional_string(town, "respawn_area")
		if area_id.is_empty() or is_in_area(entered_map_id, area_id):
			continue
		for patrol: Dictionary in DataManager.read_array(town, "patrols"):
			GameState.set_flag(DataManager.read_string(patrol, "defeated_flag", ""), false)
