class_name GearRules
extends RefCounted
## Aturan perlengkapan 4 slot: siapa boleh memakai apa, dan pengaruhnya pada statistik.
##
## Datanya ada di `items_equip.json` (`slot`, `stat_bonus`, `block_chance`, `requirement`) dan
## `characters.json` (`combat_type`, `armor_class`, `weapon.grip`).
## Yang mengubah state adalah `GameState.equip_gear()`.

const SHIELD_SLOT: String = "shield"
const SLOTS: Array[String] = ["head", "body", "boots", SHIELD_SLOT]
const SHIELD_GRIP: String = "one_handed"
const SHIELD_COMBAT_TYPE: String = "knight"


## Perisai hanya untuk karakter bertipe ksatria yang senjatanya dipegang satu tangan.
static func can_equip_shield(character_data: Dictionary) -> bool:
	var weapon: Dictionary = DataManager.read_dict(character_data, "weapon")
	return (
		DataManager.read_string(weapon, "grip", "") == SHIELD_GRIP
		and DataManager.read_string(character_data, "combat_type", "") == SHIELD_COMBAT_TYPE)


static func can_equip(
		character_data: Dictionary, item_data: Dictionary, slot_name: String) -> bool:
	if DataManager.read_optional_string(item_data, "slot") != slot_name:
		return false
	if slot_name == SHIELD_SLOT and not can_equip_shield(character_data):
		return false
	if not item_data.has("requirement"):
		return true
	# Setiap kunci syarat harus sama nilainya dengan kunci bernama sama di data karakter.
	var requirement: Dictionary = DataManager.read_dict(item_data, "requirement")
	for key: String in requirement:
		if character_data.get(key) != requirement[key]:
			return false
	return true


## Statistik dasar ditambah `stat_bonus` semua perlengkapan di `gear` (slot -> ID item).
static func get_total_stats(
		character_data: Dictionary, gear: Dictionary[String, String]) -> Dictionary[String, int]:
	var base_stats: Dictionary = DataManager.read_dict(character_data, "base_stats")
	var total: Dictionary[String, int] = {}
	for stat: String in base_stats:
		total[stat] = DataManager.read_int(base_stats, stat, 0)
	for item_id: String in gear.values():
		if item_id.is_empty():
			continue
		var bonus: Dictionary = DataManager.read_dict(DataManager.get_item(item_id), "stat_bonus")
		for stat: String in bonus:
			total[stat] = total.get(stat, 0) + DataManager.read_int(bonus, stat, 0)
	return total


## Peluang (0-1) menangkis serangan fisik dari semua perlengkapan di `gear`.
static func get_block_chance(gear: Dictionary[String, String]) -> float:
	var chance: float = 0.0
	for item_id: String in gear.values():
		if item_id.is_empty():
			continue
		var item: Dictionary = DataManager.get_item(item_id)
		if item.has("block_chance"):
			chance += DataManager.read_float(item, "block_chance", 0.0)
	return chance
