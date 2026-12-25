class_name GearText
extends RefCounted
## Teks bonus dan perbandingan statistik perlengkapan, dipakai GearPanel, PartyMenu, dan ShopUI.
## Nama statistik dari `stats` dan formatnya dari `gear` di `menu_text.json`.

const SEPARATOR: String = "   "


## Bonus sebuah item, mis. "DEF +9   Block +10%". Kosong untuk item tanpa bonus.
static func describe_bonus(item: Dictionary) -> String:
	var parts: PackedStringArray = []
	if item.has("stat_bonus"):
		var bonus: Dictionary = DataManager.read_dict(item, "stat_bonus")
		for stat: String in bonus:
			parts.append(_get_text("bonus").format({
				"name": get_stat_name(stat), "value": DataManager.read_int(bonus, stat, 0)}))
	if item.has("block_chance"):
		parts.append(_get_text("bonus").format({
			"name": get_block_name(),
			"value": format_percent(DataManager.read_float(item, "block_chance", 0.0))}))
	return SEPARATOR.join(parts)


## Nama set milik `item_id`, jumlah bagiannya yang terpasang di `gear`, dan bonusnya per jumlah
## bagian. Kosong bila item ini bukan bagian set.
static func describe_set(item_id: String, gear: Dictionary[String, String]) -> String:
	var set_id: String = "" if item_id.is_empty() else GearRules.get_set_id(item_id)
	if set_id.is_empty():
		return ""
	var worn: int = GearRules.count_set_pieces(gear, set_id)
	var lines: PackedStringArray = [describe_set_progress(set_id, gear)]
	for bonus: Dictionary in DataManager.read_array(
			DataManager.get_entry("gear_sets", set_id), "bonuses"):
		var pieces: int = DataManager.read_int(bonus, "pieces", 1)
		lines.append(_get_text("set_bonus_active" if worn >= pieces else "set_bonus").format({
			"pieces": pieces, "bonus": _describe_set_bonus(bonus)}))
	return "\n".join(lines)


## Nama set dan jumlah bagiannya yang terpasang, mis. "Set Taring Bulan (2/3)"; hanya namanya bila
## tidak ada yang terpasang.
static func describe_set_progress(set_id: String, gear: Dictionary[String, String]) -> String:
	var set_name: String = DataManager.read_string(
		DataManager.get_entry("gear_sets", set_id), "name", set_id)
	var worn: int = GearRules.count_set_pieces(gear, set_id)
	if worn == 0:
		return set_name
	return _get_text("set_title").format({
		"name": set_name,
		"worn": worn,
		"total": GearRules.get_set_size(set_id)})


static func _describe_set_bonus(bonus: Dictionary) -> String:
	var parts: PackedStringArray = []
	var stats: String = describe_bonus(bonus)
	if not stats.is_empty():
		parts.append(stats)
	if bonus.has("passive_effect"):
		var effect: Dictionary = DataManager.read_dict(bonus, "passive_effect")
		var texts: Dictionary = DataManager.read_dict(
			DataManager.get_entry("menu_text", "gear"), "set_effects")
		parts.append(DataManager.read_string(
			texts, DataManager.read_string(effect, "type", ""), "").format({
				"value": format_percent(DataManager.read_float(effect, "amount", 0.0))}))
	return SEPARATOR.join(parts)


## Hanya statistik yang berubah dari `old_gear` ke `new_gear`; kosong jika sama.
static func describe_changes(
		character_data: Dictionary, level: int, old_gear: Dictionary[String, String],
		new_gear: Dictionary[String, String]) -> String:
	var old_stats: Dictionary[String, int] = GearRules.get_total_stats(
		character_data, level, old_gear)
	var new_stats: Dictionary[String, int] = GearRules.get_total_stats(
		character_data, level, new_gear)
	var parts: PackedStringArray = []
	for stat: String in new_stats:
		if new_stats[stat] != old_stats[stat]:
			parts.append(format_change(
				get_stat_name(stat), str(old_stats[stat]), str(new_stats[stat])))
	var old_block: float = GearRules.get_block_chance(old_gear)
	var new_block: float = GearRules.get_block_chance(new_gear)
	if not is_equal_approx(old_block, new_block):
		parts.append(format_change(
			get_block_name(), format_percent(old_block), format_percent(new_block)))
	return SEPARATOR.join(parts)


## "DEF  14", atau "DEF  14 → 17" bila nilainya berbeda.
static func format_change(stat_name: String, old_value: String, new_value: String) -> String:
	if old_value == new_value:
		return _get_text("stat").format({"name": stat_name, "value": old_value})
	return _get_text("stat_change").format(
		{"name": stat_name, "from": old_value, "to": new_value})


static func format_percent(value: float) -> String:
	return _get_text("percent").format({"value": roundi(value * 100.0)})


static func get_stat_name(stat: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "stats"), stat, stat)


static func get_block_name() -> String:
	return _get_text("block")


static func _get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "gear"), key, "")
