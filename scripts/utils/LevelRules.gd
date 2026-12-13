class_name LevelRules
extends RefCounted
## Aturan EXP dan pertumbuhan statistik per level, dari `leveling` di `battle_rules.json`.
## Yang mengubah state adalah `GameState.give_battle_experience()`.


static func get_maximum_level() -> int:
	return DataManager.read_int(_get_rules(), "maximum_level", 1)


## EXP yang dibutuhkan untuk naik dari `level` ke level berikutnya:
## `experience_base` * level ^ `experience_exponent`.
static func get_experience_to_next(level: int) -> int:
	var rules: Dictionary = _get_rules()
	return maxi(1, int(DataManager.read_float(rules, "experience_base", 1.0)
		* pow(level, DataManager.read_float(rules, "experience_exponent", 1.0))))


## `base_stats` karakter adalah nilainya di Lv 1; tiap level menambah persentase tetap darinya.
## Karakter yang punya kunci `{stat}_growth` (mis. `mgc_growth`) bertambah sebesar angka itu tiap level.
static func get_stats(character_data: Dictionary, level: int) -> Dictionary[String, int]:
	var base_stats: Dictionary = DataManager.read_dict(character_data, "base_stats")
	var growth: Dictionary = DataManager.read_dict(_get_rules(), "stat_growth_per_level")
	var stats: Dictionary[String, int] = {}
	for stat: String in base_stats:
		var growth_key: String = "%s_growth" % stat
		if character_data.has(growth_key):
			stats[stat] = roundi(DataManager.read_int(base_stats, stat, 0)
				+ DataManager.read_float(character_data, growth_key, 0.0) * (level - 1))
			continue
		var multiplier: float = 1.0 + DataManager.read_float(growth, stat, 0.0) * (level - 1)
		stats[stat] = roundi(DataManager.read_int(base_stats, stat, 0) * multiplier)
	return stats


static func _get_rules() -> Dictionary:
	return DataManager.get_entry("battle_rules", "leveling")
