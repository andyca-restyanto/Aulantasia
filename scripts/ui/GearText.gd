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
