class_name GearRules
extends RefCounted
## Aturan perlengkapan 4 slot: siapa boleh memakai apa, dan pengaruhnya pada statistik.
##
## Datanya ada di `items_equip.json` (`slot`, `stat_bonus`, `block_chance`, `requirement`) dan
## `characters.json` (`combat_type`, `armor_class`, `weapon.grip`). Bonus set (`set_id` item) ada di
## `gear_sets.json`: tiap baris `bonuses` berlaku sejak `pieces` bagiannya terpasang.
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


## Statistik di `level` ditambah `stat_bonus` semua perlengkapan di `gear` (slot -> ID item) dan
## bonus set yang aktif.
static func get_total_stats(
		character_data: Dictionary, level: int,
		gear: Dictionary[String, String]) -> Dictionary[String, int]:
	var total: Dictionary[String, int] = LevelRules.get_stats(character_data, level)
	for item_id: String in gear.values():
		if item_id.is_empty():
			continue
		_add_stats(total, DataManager.read_dict(DataManager.get_item(item_id), "stat_bonus"))
	for bonus: Dictionary in _get_active_set_bonuses(gear):
		if bonus.has("stat_bonus"):
			_add_stats(total, DataManager.read_dict(bonus, "stat_bonus"))
	return total


## Jumlah `amount` semua `passive_effect` bertipe `type` dari bonus set yang aktif.
static func get_set_passive_total(gear: Dictionary[String, String], type: String) -> float:
	var total: float = 0.0
	for bonus: Dictionary in _get_active_set_bonuses(gear):
		if not bonus.has("passive_effect"):
			continue
		var effect: Dictionary = DataManager.read_dict(bonus, "passive_effect")
		if DataManager.read_string(effect, "type", "") == type:
			total += DataManager.read_float(effect, "amount", 0.0)
	return total


## Berapa bagian set `set_id` yang terpasang di `gear`.
static func count_set_pieces(gear: Dictionary[String, String], set_id: String) -> int:
	var count: int = 0
	for item_id: String in gear.values():
		if not item_id.is_empty() and get_set_id(item_id) == set_id:
			count += 1
	return count


## Berapa bagian yang dimiliki set `set_id` di `items_equip.json`.
static func get_set_size(set_id: String) -> int:
	var size: int = 0
	for item_id: String in DataManager.get_ids(DataManager.ITEM_TABLE):
		if get_set_id(item_id) == set_id:
			size += 1
	return size


## Set milik item ini; `""` bila ia bukan bagian set.
static func get_set_id(item_id: String) -> String:
	return DataManager.read_optional_string(DataManager.get_item(item_id), "set_id")


## Set yang paling sedikit satu bagiannya terpasang di `gear`.
static func get_worn_set_ids(gear: Dictionary[String, String]) -> Array[String]:
	var set_ids: Array[String] = []
	for item_id: String in gear.values():
		var set_id: String = "" if item_id.is_empty() else get_set_id(item_id)
		if not set_id.is_empty() and not set_ids.has(set_id):
			set_ids.append(set_id)
	return set_ids


static func _get_active_set_bonuses(gear: Dictionary[String, String]) -> Array[Dictionary]:
	var active: Array[Dictionary] = []
	for set_id: String in get_worn_set_ids(gear):
		var worn: int = count_set_pieces(gear, set_id)
		for bonus: Dictionary in DataManager.read_array(
				DataManager.get_entry("gear_sets", set_id), "bonuses"):
			if worn >= DataManager.read_int(bonus, "pieces", 1):
				active.append(bonus)
	return active


static func _add_stats(total: Dictionary[String, int], bonus: Dictionary) -> void:
	for stat: String in bonus:
		total[stat] = total.get(stat, 0) + DataManager.read_int(bonus, stat, 0)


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
