class_name DamageCalculator
extends RefCounted
## Rumus pertarungan tanpa state. Semua konstanta dibaca dari `data/json/battle_rules.json`.


## Hasil sebuah aksi pada satu target.
class HitResult extends RefCounted:
	var target: BattleUnit
	var amount: int = 0
	var is_heal: bool = false
	var is_critical: bool = false
	var is_miss: bool = false
	var is_blocked: bool = false


## S: baris depan ke baris depan. M: baris mana pun ke baris depan. L: bebas.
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
## ditangkis (peluang Block target), dan kritis (LCK).
static func calculate_attack(
		attacker: BattleUnit, target: BattleUnit, rng: RandomNumberGenerator) -> HitResult:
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
		attacker.get_stat("lck") * DataManager.read_float(rules, "critical_per_luck", 0.0))
	var is_critical: bool = rng.randf() < critical_chance
	var power: float = get_attack_power(attacker) * DataManager.read_float(
		DataManager.get_entry("battle_rules", "damage"), "attack_factor", 1.0)
	var multiplier: float = (
		DataManager.read_float(rules, "critical_multiplier", 1.0) if is_critical else 1.0)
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


## Sihir: MGC x pengali spell melawan MDF, tidak bisa meleset.
static func calculate_magic(
		caster: BattleUnit, power_multiplier: float,
		target: BattleUnit, rng: RandomNumberGenerator) -> HitResult:
	return _calculate_damage(_get_magic_power(caster, power_multiplier), target, "mdf", rng)


static func calculate_magic_heal(
		caster: BattleUnit, power_multiplier: float, target: BattleUnit) -> HitResult:
	return create_heal(target, roundi(_get_magic_power(caster, power_multiplier)))


static func create_heal(target: BattleUnit, amount: int) -> HitResult:
	var result: HitResult = HitResult.new()
	result.target = target
	result.is_heal = true
	# Hanya HP yang benar-benar pulih.
	result.amount = clampi(amount, 0, target.get_max_hp() - target.current_hp)
	return result


static func get_attack_power(unit: BattleUnit) -> float:
	return unit.get_stat("pwr") + unit.weapon_attack


static func _get_magic_power(caster: BattleUnit, power_multiplier: float) -> float:
	var rules: Dictionary = DataManager.get_entry("battle_rules", "damage")
	return (caster.get_stat("mgc") * power_multiplier
		* DataManager.read_float(rules, "magic_power_factor", 1.0))


## Damage dasar = max(`minimum_damage`, int(power - pertahanan x `defense_factor`)). `multiplier`
## (kritikal) mengalikan hasil akhirnya, sehingga tidak ikut menembus pertahanan.
static func _calculate_damage(
		power: float, target: BattleUnit, defense_stat: String,
		rng: RandomNumberGenerator, multiplier: float = 1.0) -> HitResult:
	var rules: Dictionary = DataManager.get_entry("battle_rules", "damage")
	var minimum_damage: int = DataManager.read_int(rules, "minimum_damage", 1)
	var base_damage: int = maxi(minimum_damage, int(power - (
		target.get_stat(defense_stat) * DataManager.read_float(rules, "defense_factor", 1.0))))
	var damage: float = base_damage * multiplier
	var variance: float = DataManager.read_float(rules, "variance", 0.0)
	damage *= rng.randf_range(1.0 - variance, 1.0 + variance)
	if target.is_defending:
		damage *= DataManager.read_float(rules, "defend_multiplier", 1.0)

	var result: HitResult = HitResult.new()
	result.target = target
	result.amount = maxi(minimum_damage, roundi(damage))
	return result
