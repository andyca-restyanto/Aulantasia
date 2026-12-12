class_name WeaponForge
extends RefCounted
## Aturan senjata permanen: nama dan ATK mengikuti level tempa, beserta syarat menaikkannya.
##
## Evolusi nama ada di `weapon` pada `characters.json`; kenaikan ATK dan biaya tempa
## di `blacksmith.json`. Yang mengubah state adalah `GameState.forge_weapon()`.

enum Status { READY, MAX_LEVEL, NEEDS_MATERIAL, NEEDS_POTCH }


## Nama senjata pada level tempa tertentu: evolusi terakhir yang `min_level`-nya tercapai.
static func get_weapon_name(character_data: Dictionary, weapon_level: int) -> String:
	var weapon: Dictionary = DataManager.read_dict(character_data, "weapon")
	var weapon_name: String = ""
	for entry: Variant in DataManager.read_array(weapon, "evolutions"):
		var evolution: Dictionary = entry if entry is Dictionary else {}
		if weapon_level >= DataManager.read_int(evolution, "min_level", 1):
			weapon_name = DataManager.read_string(evolution, "name", "")
	return weapon_name


## total_atk = base_attack + (weapon_level * attack_per_level)
static func get_attack(character_data: Dictionary, weapon_level: int) -> int:
	var weapon: Dictionary = DataManager.read_dict(character_data, "weapon")
	return DataManager.read_int(weapon, "base_attack", 0) + weapon_level * DataManager.read_int(
		DataManager.get_entry("blacksmith", "weapon"), "attack_per_level", 0)


## Chapter yang sedang dimainkan; menentukan level tempa yang sudah terbuka.
static func get_current_chapter() -> int:
	return GameState.completed_chapter + 1


static func get_potch_cost(target_level: int) -> int:
	return DataManager.read_int(_get_upgrade(target_level), "potch", 0)


## ID item -> jumlah yang dibutuhkan untuk mencapai `target_level`.
static func get_material_costs(target_level: int) -> Dictionary[String, int]:
	var costs: Dictionary[String, int] = {}
	var materials: Dictionary = DataManager.read_dict(_get_upgrade(target_level), "materials")
	for item_id: String in materials:
		costs[item_id] = DataManager.read_int(materials, item_id, 1)
	return costs


static func get_status(weapon_level: int) -> Status:
	var target_level: int = weapon_level + 1
	if not _is_level_open(target_level):
		return Status.MAX_LEVEL
	if not get_missing_material(target_level).is_empty():
		return Status.NEEDS_MATERIAL
	if GameState.potch < get_potch_cost(target_level):
		return Status.NEEDS_POTCH
	return Status.READY


## ID bahan pertama yang belum cukup untuk `target_level`, atau `""`.
static func get_missing_material(target_level: int) -> String:
	var costs: Dictionary[String, int] = get_material_costs(target_level)
	for item_id: String in costs:
		if GameState.get_item_count(item_id) < costs[item_id]:
			return item_id
	return ""


static func _is_level_open(target_level: int) -> bool:
	var upgrades: Dictionary = DataManager.get_entry("blacksmith", "upgrades")
	return upgrades.has(str(target_level)) and get_current_chapter() >= DataManager.read_int(
		_get_upgrade(target_level), "min_chapter", 1)


static func _get_upgrade(target_level: int) -> Dictionary:
	return DataManager.read_dict(
		DataManager.get_entry("blacksmith", "upgrades"), str(target_level))
