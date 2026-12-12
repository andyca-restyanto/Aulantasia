class_name RuneText
extends RefCounted
## Teks elemen dan sihir sebuah Rune, dipakai ShopUI dan RunePanel.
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


static func get_rune_name(rune_id: String) -> String:
	return DataManager.read_string(DataManager.get_rune(rune_id), "name", rune_id)


static func get_slot_name(slot_name: String) -> String:
	return DataManager.read_string(DataManager.read_dict(
		DataManager.get_entry("menu_text", "runes"), "slots"), slot_name, slot_name)


static func get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "runes"), key, "")
