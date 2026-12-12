class_name RuneRules
extends RefCounted
## Aturan Rune: slot yang terbuka menurut level, Rune yang terkunci, dan batas spell charge.
##
## Datanya ada di `rune_slots` pada `characters.json`, `is_locked` pada `runes.json`, dan
## `spell_charges` pada `battle_rules.json`. Yang mengubah state adalah `GameState.equip_rune()`.

const SLOTS: Array[String] = ["head", "right_hand", "left_hand"]
## Spell dibagi menjadi level 1-4, masing-masing dengan jatah charge sendiri.
const SPELL_LEVEL_COUNT: int = 4


## Level karakter yang dibutuhkan untuk memakai sebuah slot.
static func get_slot_unlock_level(character_data: Dictionary, slot_name: String) -> int:
	return DataManager.read_int(
		DataManager.read_dict(DataManager.read_dict(character_data, "rune_slots"), slot_name),
		"unlocked_level", 1)


static func is_slot_unlocked(
		character_data: Dictionary, slot_name: String, character_level: int) -> bool:
	return character_level >= get_slot_unlock_level(character_data, slot_name)


## Rune terkunci (mis. Sovereign Crest Rune) tidak bisa dilepas atau diganti setelah terpasang.
static func is_rune_locked(rune_id: String) -> bool:
	if rune_id.is_empty():
		return false
	var rune: Dictionary = DataManager.get_rune(rune_id)
	return rune.has("is_locked") and DataManager.read_bool(rune, "is_locked", false)


## Batas charge per level spell dari MGC + level karakter; indeks 0 = spell level 1.
## Charge pertama didapat saat jumlahnya mencapai `first_charge_at`, lalu bertambah satu
## setiap `points_per_charge`.
static func get_max_charges(mgc: int, character_level: int) -> Array[int]:
	var rules: Dictionary = DataManager.get_entry("battle_rules", "spell_charges")
	var thresholds: Array = DataManager.read_array(rules, "spell_levels")
	var charge_limit: int = DataManager.read_int(rules, "maximum_per_level", 0)
	var max_charges: Array[int] = []
	max_charges.resize(SPELL_LEVEL_COUNT)
	max_charges.fill(0)
	for index: int in mini(SPELL_LEVEL_COUNT, thresholds.size()):
		var threshold: Dictionary = thresholds[index] if thresholds[index] is Dictionary else {}
		var surplus: int = (
			mgc + character_level - DataManager.read_int(threshold, "first_charge_at", 0))
		if surplus >= 0:
			var step: float = maxf(
				1.0, DataManager.read_float(threshold, "points_per_charge", 1.0))
			max_charges[index] = mini(charge_limit, 1 + floori(surplus / step))
	return max_charges
