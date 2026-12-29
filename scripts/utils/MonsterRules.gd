class_name MonsterRules
extends RefCounted
## Level monster dan pengaruhnya pada statistik serta hadiah, dari `monsters.json`.
##
## `base_stats`, `exp`, dan `potch` adalah nilainya di `base_level`; tiap level di atasnya
## menambah persentase tetap dari `scaling_per_level`. `base_attack` senjatanya ikut naik.


## Level tetap untuk musuh pertarungan cerita.
static func get_base_level(monster: Dictionary) -> int:
	return DataManager.read_int(monster, "base_level", 1)


## Level acak di dalam `level_range` (rentang zonanya) untuk pertarungan acak.
static func get_random_level(monster: Dictionary) -> int:
	var level_range: Dictionary = DataManager.read_dict(monster, "level_range")
	var minimum: int = DataManager.read_int(level_range, "min", 1)
	return randi_range(minimum, maxi(minimum, DataManager.read_int(level_range, "max", minimum)))


static func get_stat(monster: Dictionary, stat: String, level: int) -> int:
	var value: int = _scale(monster, DataManager.read_dict(monster, "base_stats"), stat, level)
	if monster.has("shield"):
		var bonus: Dictionary = DataManager.read_dict(
			DataManager.read_dict(monster, "shield"), "stat_bonus")
		if bonus.has(stat):
			value += DataManager.read_int(bonus, stat, 0)
	return value


static func get_weapon_attack(monster: Dictionary, level: int) -> int:
	return _scale(monster, DataManager.read_dict(monster, "weapon"), "base_attack", level)


## Banyaknya giliran tiap ronde: `turns_per_round` milik monster itu bila ada, `boss.turns_per_round`
## di `battle_rules.json` untuk semua bos, dan satu untuk yang lain.
static func get_turns_per_round(monster: Dictionary) -> int:
	if monster.has("turns_per_round"):
		return maxi(1, DataManager.read_int(monster, "turns_per_round", 1))
	if not monster.has("is_boss") or not DataManager.read_bool(monster, "is_boss", false):
		return 1
	return maxi(1, DataManager.read_int(
		DataManager.get_entry("battle_rules", "boss"), "turns_per_round", 1))


## Tambahan peluang kritikal (0-1) semua serangan senjata dan skill monster itu.
static func get_critical_bonus(monster: Dictionary) -> float:
	if not monster.has("critical_bonus"):
		return 0.0
	return DataManager.read_float(monster, "critical_bonus", 0.0)


## Pengali sihir musuh. Kekuatan spell di `runes.json` dibuat untuk MGC party, jadi boss ber-MGC
## tinggi memakai `spell_power_factor` agar sihir areanya tidak langsung menumbangkan semua.
static func get_spell_power_factor(monster: Dictionary) -> float:
	if not monster.has("spell_power_factor"):
		return 1.0
	return DataManager.read_float(monster, "spell_power_factor", 1.0)


## Aksi khusus untuk giliran ke-`turn` (mulai dari 1) menurut `ai`: tiap `special_interval` giliran,
## `special_actions` dipakai bergantian. Kosong bila giliran itu cukup menyerang biasa. Dengan
## `is_enraged` jadwalnya diambil dari sifat `last_order` (fase kedua bos).
static func get_special_action(
		monster: Dictionary, turn: int, is_enraged: bool = false) -> Dictionary:
	var ai: Dictionary = get_trait(monster, "last_order") if is_enraged else {}
	if ai.is_empty():
		if not monster.has("ai"):
			return {}
		ai = DataManager.read_dict(monster, "ai")
	var interval: int = maxi(1, DataManager.read_int(ai, "special_interval", 1))
	var actions: Array = DataManager.read_array(ai, "special_actions")
	if actions.is_empty() or turn % interval != 0:
		return {}
	var entry: Variant = actions[(floori(float(turn) / interval) - 1) % actions.size()]
	return entry if entry is Dictionary else {}


## Skill milik monster itu, atau kosong bila tidak ditemukan.
static func get_skill(monster: Dictionary, skill_id: String) -> Dictionary:
	for skill: Dictionary in DataManager.read_array(monster, "skills"):
		if DataManager.read_string(skill, "id", "") == skill_id:
			return skill
	push_warning("MonsterRules: skill '%s' tidak ditemukan." % skill_id)
	return {}


## Sifat bawaan monster dari `traits` (mis. `counter`, `magic_absorb`, `revive`), atau kosong bila
## ia tidak memilikinya.
static func get_trait(monster: Dictionary, trait_id: String) -> Dictionary:
	if not monster.has("traits"):
		return {}
	var traits: Dictionary = DataManager.read_dict(monster, "traits")
	return DataManager.read_dict(traits, trait_id) if traits.has(trait_id) else {}


## Spell level tertentu dari rune yang dibawa monster (`rune_ids`), atau kosong bila tidak ada.
static func get_spell(monster: Dictionary, rune_id: String, spell_level: int) -> Dictionary:
	if DataManager.read_array(monster, "rune_ids").has(rune_id):
		for spell: Dictionary in DataManager.read_array(DataManager.get_rune(rune_id), "spells"):
			if DataManager.read_int(spell, "spell_level", 0) == spell_level:
				return spell
	push_warning("MonsterRules: spell Lv%d dari '%s' tidak ditemukan." % [spell_level, rune_id])
	return {}


## `reward` = `exp` atau `potch`.
static func get_reward(monster: Dictionary, reward: String, level: int) -> int:
	return _scale(monster, monster, reward, level)


## Bonus EXP dan Potch karena mengalahkan banyak musuh sekaligus: 0.3 berarti +30%. Musuh pertama
## tidak dihitung.
static func get_group_bonus(defeated_count: int) -> float:
	return maxi(0, defeated_count - 1) * DataManager.read_float(
		DataManager.get_entry("battle_rules", "rewards"), "bonus_per_extra_enemy", 0.0)


static func _scale(
		monster: Dictionary, values: Dictionary, key: String, level: int) -> int:
	var scaling: Dictionary = DataManager.read_dict(monster, "scaling_per_level")
	var multiplier: float = 1.0 + (
		DataManager.read_float(scaling, key, 0.0) * (level - get_base_level(monster)))
	return roundi(DataManager.read_int(values, key, 1) * multiplier)


## Baris `drop_table` yang bisa jatuh sekarang. `condition` opsional menahan barang chapter lanjut
## pada monster yang sudah muncul sejak chapter sebelumnya.
static func get_available_drops(monster: Dictionary) -> Array[Dictionary]:
	var drops: Array[Dictionary] = []
	if monster.has("drop_table"):
		for drop: Dictionary in DataManager.read_array(monster, "drop_table"):
			if not drop.has("condition") or GameState.is_condition_met(
					DataManager.read_dict(drop, "condition")):
				drops.append(drop)
	return drops
