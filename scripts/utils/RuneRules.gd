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


## Rune yang tidak pernah dijual: Rune Purba yang terkunci (`is_locked`) dan Rune milik satu tokoh
## (`exclusive_to`, mis. Everdawn Vigil milik Helena).
static func is_shop_excluded(rune_id: String) -> bool:
	var rune: Dictionary = DataManager.get_rune(rune_id)
	return (
		is_rune_locked(rune_id)
		or not DataManager.read_optional_string(rune, "exclusive_to").is_empty())


## `true` untuk Rune yang hanya memberi efek pasif (`passive_effect`): ia tidak punya sihir.
static func is_passive(rune: Dictionary) -> bool:
	return rune.has("passive_effect")


## Daftar sihir Rune; selalu kosong untuk Rune pasif, jadi efeknya saja yang berlaku walau datanya
## masih memuat `spells`. Semua yang menampilkan atau memakai sihir Rune membaca lewat sini.
static func get_spells(rune: Dictionary) -> Array:
	if is_passive(rune):
		return []
	return DataManager.read_array(rune, "spells")


## Elemen Rune pemilik sihir ber-`anim_id` itu (unik di `runes.json`), atau kosong bila tidak ada.
static func get_spell_element(anim_id: String) -> String:
	if anim_id.is_empty():
		return ""
	for rune_id: String in DataManager.get_ids("runes"):
		var rune: Dictionary = DataManager.get_rune(rune_id)
		for spell: Dictionary in get_spells(rune):
			if DataManager.read_optional_string(spell, "anim_id") == anim_id:
				return DataManager.read_optional_string(rune, "element")
	return ""


## Jumlah `amount` semua `passive_effect` bertipe `type` dari Rune yang terpasang.
static func get_passive_total(rune_ids: Array[String], type: String) -> float:
	var total: float = 0.0
	for amount: float in _get_passive_amounts(rune_ids, type):
		total += amount
	return total


## Rune yang terpasang tanpa slot kosong; Rune yang sama di dua slot dihitung sekali.
static func get_unique_ids(equipped_runes: Dictionary[String, String]) -> Array[String]:
	var rune_ids: Array[String] = []
	for rune_id: String in equipped_runes.values():
		if not rune_id.is_empty() and not rune_ids.has(rune_id):
			rune_ids.append(rune_id)
	return rune_ids


## `amount` terbesar dari `passive_effect` bertipe `type`, atau `fallback` bila tidak ada.
static func get_passive_maximum(rune_ids: Array[String], type: String, fallback: float) -> float:
	var highest: float = fallback
	for amount: float in _get_passive_amounts(rune_ids, type):
		highest = maxf(highest, amount)
	return highest


static func _get_passive_amounts(rune_ids: Array[String], type: String) -> Array[float]:
	var amounts: Array[float] = []
	for rune_id: String in rune_ids:
		var rune: Dictionary = DataManager.get_rune(rune_id)
		if not rune.has("passive_effect"):
			continue
		var effect: Dictionary = DataManager.read_dict(rune, "passive_effect")
		if DataManager.read_string(effect, "type", "") == type:
			amounts.append(DataManager.read_float(effect, "amount", 0.0))
	return amounts


## Batas charge per level spell menurut level karakter; indeks 0 = spell level 1.
##
## `gained_at_levels` berisi satu daftar per spell level: tiap angkanya adalah level karakter saat
## batasnya bertambah satu. Karakter dengan MGC dasar di bawah `caster_minimum_mgc` hanya mendapat
## `non_caster_factor` bagiannya, dibulatkan ke bawah.
static func get_max_charges(character_data: Dictionary, character_level: int) -> Array[int]:
	var rules: Dictionary = DataManager.get_entry("battle_rules", "spell_charges")
	var base_mgc: int = DataManager.read_int(
		DataManager.read_dict(character_data, "base_stats"), "mgc", 0)
	var factor: float = 1.0
	if base_mgc < DataManager.read_int(rules, "caster_minimum_mgc", 0):
		factor = DataManager.read_float(rules, "non_caster_factor", 1.0)
	var curves: Array = DataManager.read_array(rules, "gained_at_levels")
	var max_charges: Array[int] = []
	max_charges.resize(SPELL_LEVEL_COUNT)
	max_charges.fill(0)
	for index: int in mini(SPELL_LEVEL_COUNT, curves.size()):
		var gained_at: Array = curves[index] if curves[index] is Array else []
		var count: int = gained_at.filter(
			func(level: float) -> bool: return character_level >= level).size()
		max_charges[index] = floori(count * factor)
	return max_charges
