class_name MonsterRules
extends RefCounted
## Level monster dan pengaruhnya pada statistik serta hadiah, dari `monsters.json`.
##
## `base_stats`, `exp`, dan `potch` adalah nilainya di `base_level`; tiap level di atasnya
## menambah persentase tetap dari `scaling_per_level`.


## Level tetap untuk musuh pertarungan cerita.
static func get_base_level(monster: Dictionary) -> int:
	return DataManager.read_int(monster, "base_level", 1)


## Level acak di dalam `level_range` (rentang zonanya) untuk pertarungan acak.
static func get_random_level(monster: Dictionary) -> int:
	var level_range: Dictionary = DataManager.read_dict(monster, "level_range")
	var minimum: int = DataManager.read_int(level_range, "min", 1)
	return randi_range(minimum, maxi(minimum, DataManager.read_int(level_range, "max", minimum)))


static func get_stat(monster: Dictionary, stat: String, level: int) -> int:
	return _scale(monster, DataManager.read_dict(monster, "base_stats"), stat, level)


## `reward` = `exp` atau `potch`.
static func get_reward(monster: Dictionary, reward: String, level: int) -> int:
	return _scale(monster, monster, reward, level)


static func _scale(
		monster: Dictionary, values: Dictionary, key: String, level: int) -> int:
	var scaling: Dictionary = DataManager.read_dict(monster, "scaling_per_level")
	var multiplier: float = 1.0 + (
		DataManager.read_float(scaling, key, 0.0) * (level - get_base_level(monster)))
	return roundi(DataManager.read_int(values, key, 1) * multiplier)
