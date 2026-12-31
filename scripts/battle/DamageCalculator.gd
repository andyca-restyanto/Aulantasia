class_name DamageCalculator
extends RefCounted
## Rumus pertarungan tanpa state. Semua konstanta dibaca dari `data/json/battle_rules.json`.


## Hasil sebuah aksi pada satu target.
class HitResult extends RefCounted:
	var target: BattleUnit
	var amount: int = 0
	var is_heal: bool = false
	## Penyembuhan yang membangkitkan anggota yang tumbang.
	var is_revive: bool = false
	var is_critical: bool = false
	var is_miss: bool = false
	var is_blocked: bool = false


## S: baris depan ke baris depan. M: baris mana pun ke baris depan. L: bebas. Kapan baris belakang
## dianggap maju ditentukan TurnManager.
static func is_in_range(
		weapon_range: String, attacker_in_front: bool, target_in_front: bool) -> bool:
	match weapon_range:
		"S":
			return attacker_in_front and target_in_front
		"M":
			return target_in_front
		"L":
			return true
	push_warning("DamageCalculator: jangkauan senjata '%s' tidak dikenal." % weapon_range)
	return false


## Serangan senjata: (PWR + serangan senjata) x `attack_factor` melawan DEF. Bisa meleset (SKL vs SPD),
## ditangkis (peluang Block target), dan kritis (LCK + pasif Rune atau `critical_bonus` monster).
## `power_multiplier` dan `skill_critical_bonus` untuk skill musuh.
static func calculate_attack(
		attacker: BattleUnit, target: BattleUnit, rng: RandomNumberGenerator,
		power_multiplier: float = 1.0, skill_critical_bonus: float = 0.0) -> HitResult:
	var rules: Dictionary = DataManager.get_entry("battle_rules", "accuracy")
	var hit_chance: float = clampf(
		DataManager.read_float(rules, "base_hit_chance", 1.0)
			+ (attacker.get_stat("skl") - target.get_stat("spd"))
			* DataManager.read_float(rules, "hit_per_skill_difference", 0.0),
		DataManager.read_float(rules, "minimum_hit_chance", 0.0), 1.0)
	if rng.randf() >= hit_chance:
		var miss: HitResult = HitResult.new()
		miss.target = target
		miss.is_miss = true
		return miss
	if target.block_chance > 0.0 and rng.randf() < target.block_chance:
		var blocked: HitResult = HitResult.new()
		blocked.target = target
		blocked.is_blocked = true
		return blocked

	var critical_chance: float = (
		attacker.get_stat("lck") * DataManager.read_float(rules, "critical_per_luck", 0.0)
		+ attacker.get_critical_bonus() + skill_critical_bonus)
	var is_critical: bool = rng.randf() < critical_chance
	var power: float = get_attack_power(attacker) * power_multiplier * DataManager.read_float(
		DataManager.get_entry("battle_rules", "damage"), "attack_factor", 1.0)
	var multiplier: float = (
		DataManager.read_float(rules, "critical_multiplier", 1.0) if is_critical else 1.0)
	multiplier *= attacker.get_desperation_factor()
	var result: HitResult = _calculate_damage(power, target, "def", rng, multiplier)
	result.is_critical = is_critical
	return result


## Unite Attack: gabungan serangan semua anggota x pengali, tidak bisa meleset.
static func calculate_unite(
		members: Array[BattleUnit], power_multiplier: float,
		target: BattleUnit, rng: RandomNumberGenerator) -> HitResult:
	var power: float = 0.0
	for member: BattleUnit in members:
		power += get_attack_power(member)
	return _calculate_damage(power * power_multiplier, target, "def", rng)


## Sihir serangan: (MGC + sihir senjata) x `attack_factor` x `power_multiplier` spell + `spell_power`
## spell, lalu dikurangi MDF x `defense_factor` (`magic` di `battle_rules.json`). Tidak bisa meleset.
## Kekuatan sihir musuh dikali `spell_power_factor`-nya, dan sihir party dikali efek pasif Rune
## `magic_power_bonus`, sebelum dikurangi MDF.
static func calculate_magic_damage(
		caster: BattleUnit, power_multiplier: float, spell_power: float,
		target: BattleUnit, rng: RandomNumberGenerator) -> HitResult:
	var rules: Dictionary = DataManager.get_entry("battle_rules", "magic")
	var power: float = (
		_get_magic_stat(caster) * DataManager.read_float(rules, "attack_factor", 1.0)
		* power_multiplier + spell_power) * caster.spell_power_factor * caster.get_magic_power_factor()
	var result: HitResult = _apply_damage(power, target, "mdf", rng, rules)
	if target.magic_absorb_ratio > 0.0:
		return create_heal(target, roundi(result.amount * target.magic_absorb_ratio))
	return result


## Penyembuhan: (MGC + sihir senjata) x `power_multiplier` spell-nya x `heal_factor`.
static func calculate_magic_heal(
		caster: BattleUnit, power_multiplier: float, target: BattleUnit) -> HitResult:
	return create_heal(target, roundi(get_spell_heal_power(caster, power_multiplier)))


## Kekuatan pulih sebuah sihir di pertarungan; dipakai juga untuk besar pelindung (`barrier`).
static func get_spell_heal_power(caster: BattleUnit, power_multiplier: float) -> float:
	return (
		get_magic_heal_power(_get_magic_stat(caster), power_multiplier)
		* caster.spell_power_factor * caster.get_magic_power_factor())


## `magic` = MGC + sihir senjata. Dipakai juga oleh sihir penyembuh di luar pertarungan (GameState).
static func get_magic_heal_power(magic: int, power_multiplier: float) -> float:
	return magic * power_multiplier * DataManager.read_float(
		DataManager.get_entry("battle_rules", "magic"), "heal_factor", 1.0)


static func create_heal(target: BattleUnit, amount: int) -> HitResult:
	var result: HitResult = HitResult.new()
	result.target = target
	result.is_heal = true
	# Hanya HP yang benar-benar pulih.
	result.amount = clampi(amount, 0, target.get_max_hp() - target.current_hp)
	return result


## Membangkitkan target yang tumbang dengan `hp_ratio` bagian dari HP penuhnya, paling sedikit 1.
static func create_revive(target: BattleUnit, hp_ratio: float) -> HitResult:
	var result: HitResult = create_heal(target, maxi(1, roundi(target.get_max_hp() * hp_ratio)))
	result.is_revive = true
	return result


## Peluang kabur (0-1) dari selisih rata-rata SPD kedua pihak, menurut `flee` di `battle_rules.json`.
static func get_flee_chance(party: Array[BattleUnit], enemies: Array[BattleUnit]) -> float:
	var rules: Dictionary = DataManager.get_entry("battle_rules", "flee")
	var difference: float = _get_average_speed(party) - _get_average_speed(enemies)
	return clampf(
		DataManager.read_float(rules, "base_chance", 0.0)
			+ difference * DataManager.read_float(rules, "chance_per_speed_difference", 0.0),
		DataManager.read_float(rules, "minimum_chance", 0.0),
		DataManager.read_float(rules, "maximum_chance", 1.0))


static func _get_average_speed(units: Array[BattleUnit]) -> float:
	if units.is_empty():
		return 0.0
	var total: float = 0.0
	for unit: BattleUnit in units:
		total += unit.get_stat("spd")
	return total / units.size()


static func get_attack_power(unit: BattleUnit) -> float:
	return unit.get_stat("pwr") + unit.weapon_attack * unit.get_stat_factor("pwr")


static func _get_magic_stat(caster: BattleUnit) -> int:
	return caster.get_stat("mgc") + roundi(caster.weapon_magic * caster.get_stat_factor("mgc"))


## Serangan fisik dan Resonansi, menurut `damage` di `battle_rules.json`.
static func _calculate_damage(
		power: float, target: BattleUnit, defense_stat: String,
		rng: RandomNumberGenerator, multiplier: float = 1.0) -> HitResult:
	return _apply_damage(
		power, target, defense_stat, rng, DataManager.get_entry("battle_rules", "damage"),
		multiplier)


## Damage dasar = max(`minimum_damage`, int(power - pertahanan x `defense_factor`)), keduanya dari
## `rules`. `multiplier` (kritikal) mengalikan hasil akhirnya, sehingga tidak ikut menembus
## pertahanan. Variasi acak dan pengali bertahan berlaku untuk semua jenis damage.
static func _apply_damage(
		power: float, target: BattleUnit, defense_stat: String, rng: RandomNumberGenerator,
		rules: Dictionary, multiplier: float = 1.0) -> HitResult:
	var shared_rules: Dictionary = DataManager.get_entry("battle_rules", "damage")
	var minimum_damage: int = DataManager.read_int(rules, "minimum_damage", 1)
	var base_damage: int = maxi(minimum_damage, int(power - (
		target.get_stat(defense_stat) * DataManager.read_float(rules, "defense_factor", 1.0))))
	var damage: float = base_damage * multiplier
	var variance: float = DataManager.read_float(shared_rules, "variance", 0.0)
	damage *= rng.randf_range(1.0 - variance, 1.0 + variance)
	if target.is_defending:
		damage *= DataManager.read_float(shared_rules, "defend_multiplier", 1.0)
	# Cangkang, baju uap, dan Rune `damage_reduction` hanya menahan serangan fisik, jadi sihir tetap masuk penuh.
	if defense_stat == "def":
		damage *= target.shell_multiplier * target.steam_multiplier * (1.0 - target.get_damage_reduction())
	elif defense_stat == "mdf":
		damage *= 1.0 - target.get_magic_damage_reduction()

	var result: HitResult = HitResult.new()
	result.target = target
	result.amount = maxi(minimum_damage, roundi(damage))
	return result
