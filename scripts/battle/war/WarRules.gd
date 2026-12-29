class_name WarRules
extends RefCounted
## Aturan War Battle dari `war_rules.json`: kelas pasukan, medan, skill, dan rumus damage.
##
## Penyihir unggul atas Pasukan Berat, Pasukan Berat atas Infanteri, Infanteri atas Pemanah, dan
## Pemanah atas Penyihir (`strong_multiplier`, sebaliknya `weak_multiplier`). Kavaleri netral.
##
## Damage = `base_damage` x (serang / tahan) x kelas x kekuatan sisa pasukan x medan x kepungan. Level dan
## statistik karakter tidak berpengaruh, jadi tingkat kesulitannya sama untuk semua simpanan.

const TABLE: String = "war_rules"


static func get_constant(key: String) -> float:
	return DataManager.read_float(DataManager.get_entry(TABLE, "combat"), key, 0.0)


static func get_unit_data(unit_key: String) -> Dictionary:
	return DataManager.read_dict(DataManager.get_entry(TABLE, "units"), unit_key)


static func has_unit(unit_key: String) -> bool:
	return DataManager.get_entry(TABLE, "units").has(unit_key)


static func get_class_data(class_key: String) -> Dictionary:
	return DataManager.read_dict(DataManager.get_entry(TABLE, "classes"), class_key)


static func get_terrain(symbol: String) -> Dictionary:
	return DataManager.read_dict(DataManager.get_entry(TABLE, "terrain"), symbol)


static func get_skill(skill_key: String) -> Dictionary:
	return DataManager.read_dict(DataManager.get_entry(TABLE, "skills"), skill_key)


## Banyaknya slot pendukung tiap pasukan yang bisa diatur: `setup.support_slots`, ditambah
## `extra_slots` yang syaratnya terpenuhi (Lunette sudah direkrut).
static func get_support_slots() -> int:
	var slots: int = DataManager.read_int(_get_setup(), "support_slots", 0)
	for entry: Variant in DataManager.read_array(_get_setup(), "extra_slots"):
		if entry is Dictionary and GameState.is_condition_met(DataManager.read_dict(entry, "condition")):
			slots += DataManager.read_int(entry, "amount", 0)
	return maxi(0, slots)


## Bendera Sabela yang sedang dipakai (`banners` di `war_rules.json`, kuncinya flag), atau kosong.
static func get_banner() -> Dictionary:
	var banners: Dictionary = DataManager.get_entry("war_rules", "banners")
	for flag: String in banners:
		if GameState.get_flag(flag):
			return DataManager.read_dict(banners, flag)
	return {}


## Pasukan yang bisa diatur menurut `setup.editable`: `party` = pasukan pihak pemain yang dipimpin
## karakter yang sudah direkrut (Pasukan Raiden, Yumi, Mira, Vesper, Bramwell, Peneliti Menara
## Vespera, dan seterusnya); `commander` = hanya pasukan ber-`is_commander`. Pasukan sekutu, ras, dan
## pendukung lain (mis. Pemanah Elf, Klan Rawa Purnama) selalu terkunci.
static func is_setup_editable(unit: WarUnit) -> bool:
	if unit.side != WarUnit.Team.ALLY or not has_unit(unit.unit_key):
		return false
	match DataManager.read_string(_get_setup(), "editable", ""):
		"party":
			return (
				DataManager.has_entry("characters", unit.unit_key)
				and GameState.is_recruited(unit.unit_key) and not GameState.is_guest(unit.unit_key))
		"commander":
			return unit.is_commander
	return false


## Peran pendukung (`setup.roles`): `archer`, `melee`, `mage`, atau `support`.
static func get_support_role(character_id: String) -> String:
	return DataManager.read_string(get_support(character_id), "role", "support")


static func get_role_name(role_key: String) -> String:
	return DataManager.read_string(
		DataManager.read_dict(DataManager.read_dict(_get_setup(), "roles"), role_key), "name", "")


## `true` bila peran `character_id` boleh mendukung pasukan berkelas `class_key`: pemanah hanya ke
## pasukan pemanah, penyihir hanya ke pasukan penyihir, petarung tidak ke pemanah dan penyihir, dan
## pendukung ke mana saja (`allowed_classes` / `blocked_classes` di `setup.roles`).
static func can_support_class(character_id: String, class_key: String) -> bool:
	return role_allows_class(get_support_role(character_id), class_key)


## Aturan satu peran: `allowed_classes` (hanya kelas ini) lalu `blocked_classes` (bukan kelas ini).
static func role_allows_class(role_key: String, class_key: String) -> bool:
	var role: Dictionary = DataManager.read_dict(DataManager.read_dict(_get_setup(), "roles"), role_key)
	if role.has("allowed_classes") and not DataManager.read_array(role, "allowed_classes").has(class_key):
		return false
	return not (role.has("blocked_classes") and DataManager.read_array(role, "blocked_classes").has(class_key))


## Kunci peran di `setup.roles`, urut seperti di file.
static func get_role_keys() -> Array[String]:
	var keys: Array[String] = []
	for key: Variant in DataManager.read_dict(_get_setup(), "roles"):
		keys.append(str(key))
	return keys


static func has_support(character_id: String) -> bool:
	return DataManager.read_dict(_get_setup(), "supports").has(character_id)


## Efek pendukung seorang karakter: `name`, `effect` (kunci `setup.effects`), `amount`.
static func get_support(character_id: String) -> Dictionary:
	return DataManager.read_dict(DataManager.read_dict(_get_setup(), "supports"), character_id)


static func get_support_amount(character_id: String) -> float:
	return DataManager.read_float(get_support(character_id), "amount", 0.0)


static func get_support_effect(character_id: String) -> String:
	return DataManager.read_string(get_support(character_id), "effect", "")


## Teks efeknya, mis. "Serang +2", dari `setup.effects`.
static func describe_support(character_id: String) -> String:
	var amount: float = get_support_amount(character_id)
	var effect: Dictionary = DataManager.read_dict(
		DataManager.read_dict(_get_setup(), "effects"), get_support_effect(character_id))
	return DataManager.read_string(effect, "text", "").format({
		"amount": roundi(amount), "percent": roundi(amount * 100.0)})


static func _get_setup() -> Dictionary:
	return DataManager.get_entry(TABLE, "setup")


## Rentang `[min, max]` jarak petak.
static func read_range(data: Dictionary) -> Vector2i:
	var values: Array = DataManager.read_array(data, "range")
	return Vector2i(int(values[0]), int(values[1])) if values.size() == 2 else Vector2i.ONE


static func get_distance(a: Vector2i, b: Vector2i) -> int:
	return absi(a.x - b.x) + absi(a.y - b.y)


static func is_in_range(distance: int, limits: Vector2i) -> bool:
	return distance >= limits.x and distance <= limits.y


static func get_class_multiplier(attacker_class: String, defender_class: String) -> float:
	var data: Dictionary = get_class_data(attacker_class)
	if DataManager.read_array(data, "strong_against").has(defender_class):
		return get_constant("strong_multiplier")
	if DataManager.read_array(data, "weak_against").has(defender_class):
		return get_constant("weak_multiplier")
	return 1.0


## Nama kelas di daftar `key` (`strong_against` atau `weak_against`), dipisah koma.
static func get_class_names(class_key: String, key: String) -> String:
	var names: PackedStringArray = []
	for other: Variant in DataManager.read_array(get_class_data(class_key), key):
		names.append(DataManager.read_string(get_class_data(str(other)), "name", ""))
	return ", ".join(names)


## Banyaknya teman penyerang (selain dirinya) yang menempel pada `defender`, untuk bonus kepungan.
static func count_flankers(
		attacker: WarUnit, defender: WarUnit, attacker_side: Array[WarUnit]) -> int:
	return attacker_side.filter(func(ally: WarUnit) -> bool:
		return ally != attacker and get_distance(ally.cell, defender.cell) == 1).size()


## 1 + `flank_bonus` tiap pengepung, paling banyak `flank_limit`.
static func get_flank_multiplier(flankers: int) -> float:
	return 1.0 + get_constant("flank_bonus") * mini(flankers, int(get_constant("flank_limit")))


## Damage tanpa unsur acak, untuk perkiraan dan AI. `troops` = sisa pasukan penyerang, `flankers`
## dari `count_flankers()` (hanya serangan biasa; skill dan balasan tidak mendapat bonusnya).
static func estimate_damage(
		attacker: WarUnit, defender: WarUnit, terrain_defense: float,
		power: float = 1.0, troops: int = -1, flankers: int = 0) -> int:
	var remaining: int = attacker.troops if troops < 0 else troops
	var worn_out: float = get_constant("worn_out_power")
	var strength: float = worn_out + (1.0 - worn_out) * remaining / float(attacker.max_troops)
	var damage: float = (
		get_constant("base_damage") * attacker.attack / maxf(1.0, defender.defense)
		* get_class_multiplier(attacker.class_key, defender.class_key)
		* strength * (1.0 - terrain_defense) * power * get_flank_multiplier(flankers))
	if defender.is_guarding:
		damage *= get_constant("guard_multiplier")
	elif defender.is_bracing:
		damage *= get_constant("brace_multiplier")
	return maxi(int(get_constant("minimum_damage")), roundi(damage))


## Hasil sebenarnya: perkiraan dengan sedikit unsur acak.
static func roll_damage(estimate: int) -> int:
	var spread: float = get_constant("spread")
	return maxi(1, roundi(estimate * randf_range(1.0 - spread, 1.0 + spread)))
