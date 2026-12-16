class_name RuneText
extends RefCounted
## Teks elemen dan sihir sebuah Rune, dipakai toko, tas, dan menu party.
## Formatnya dari `runes` di `menu_text.json`.


## Mis. "Elemen Api"; untuk Rune tanpa elemen, teks `no_element`.
static func describe_element(rune: Dictionary) -> String:
	var element: String = DataManager.read_optional_string(rune, "element")
	if element.is_empty():
		return get_text("no_element")
	var names: Dictionary = DataManager.read_dict(
		DataManager.get_entry("menu_text", "runes"), "elements")
	return get_text("element").format(
		{"name": DataManager.read_string(names, element, element)})


## Satu baris per sihir; kosong untuk Rune yang hanya punya efek pasif.
static func describe_spells(rune: Dictionary) -> PackedStringArray:
	var lines: PackedStringArray = []
	for spell: Variant in DataManager.read_array(rune, "spells"):
		var data: Dictionary = spell if spell is Dictionary else {}
		lines.append(get_text("spell").format({
			"level": DataManager.read_int(data, "spell_level", 1),
			"name": DataManager.read_string(data, "name", ""),
			"description": DataManager.read_string(data, "description", "")}))
	return lines


## Sihir dari semua Rune yang dipakai karakter, dikelompokkan per level beserta sisa MP-nya.
## Kosong bila Rune-nya tidak punya sihir.
static func describe_character_spells(state: GameState.CharacterState) -> String:
	var max_charges: Array[int] = GameState.get_max_spell_charges(state)
	var known: Array[Dictionary] = GameState.get_equipped_spells(state)
	var groups: PackedStringArray = []
	for level: int in range(1, RuneRules.SPELL_LEVEL_COUNT + 1):
		var names: PackedStringArray = []
		for spell: Dictionary in known + GameState.get_locked_spells(state):
			if DataManager.read_int(spell, "spell_level", 0) != level:
				continue
			var spell_name: String = DataManager.read_string(spell, "name", "")
			# Level karakternya belum cukup, atau syarat sihirnya sendiri belum terpenuhi.
			if max_charges[level - 1] <= 0 or not known.has(spell):
				spell_name = get_text("rune_locked").format({"name": spell_name})
			names.append(spell_name)
		if not names.is_empty():
			groups.append(get_text("spell_group").format({
				"level": level,
				"charges": state.spell_charges[level - 1],
				"max_charges": max_charges[level - 1],
				"names": ", ".join(names)}))
	return "     ".join(groups)


static func get_rune_name(rune_id: String) -> String:
	return DataManager.read_string(DataManager.get_rune(rune_id), "name", rune_id)


static func get_slot_name(slot_name: String) -> String:
	return DataManager.read_string(DataManager.read_dict(
		DataManager.get_entry("menu_text", "runes"), "slots"), slot_name, slot_name)


static func get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "runes"), key, "")
