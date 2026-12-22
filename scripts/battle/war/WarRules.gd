class_name WarRules
extends RefCounted
## Aturan War Battle dari `war_rules.json`: kelas pasukan, medan, skill, dan rumus damage.
##
## Penyihir unggul atas Pasukan Berat, Pasukan Berat atas Infanteri, Infanteri atas Pemanah, dan
## Pemanah atas Penyihir (`strong_multiplier`, sebaliknya `weak_multiplier`). Kavaleri netral.
##
## Damage = `base_damage` x (serang / tahan) x kelas x kekuatan sisa pasukan x medan. Level dan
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


## Pilihan menu Atur Unit (`setup.options`), urut seperti di file. `none` selalu yang pertama.
static func get_setup_keys() -> Array[String]:
	var keys: Array[String] = []
	for key: Variant in DataManager.read_dict(DataManager.get_entry(TABLE, "setup"), "options"):
		keys.append(str(key))
	return keys


static func get_setup_option(option_key: String) -> Dictionary:
	return DataManager.read_dict(
		DataManager.read_dict(DataManager.get_entry(TABLE, "setup"), "options"), option_key)


## Berapa pasukan paling banyak memakai `option_key` di satu pertempuran; -1 = tanpa batas.
static func get_setup_limit(option_key: String) -> int:
	var limits: Dictionary = DataManager.read_dict(DataManager.get_entry(TABLE, "setup"), "limits")
	return DataManager.read_int(limits, option_key, -1) if limits.has(option_key) else -1


## `true` bila pasukan dengan `skill_key` boleh memakai pilihan ini (Rune Khusus butuh skill).
static func can_use_setup(option_key: String, skill_key: String) -> bool:
	var option: Dictionary = get_setup_option(option_key)
	if option.is_empty():
		return false
	var needs_skill: bool = (
		option.has("requires_skill") and DataManager.read_bool(option, "requires_skill", false))
	return not needs_skill or not skill_key.is_empty()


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


## Damage tanpa unsur acak, untuk perkiraan dan AI. `troops` = sisa pasukan penyerang.
static func estimate_damage(
		attacker: WarUnit, defender: WarUnit, terrain_defense: float,
		power: float = 1.0, troops: int = -1) -> int:
	var remaining: int = attacker.troops if troops < 0 else troops
	var worn_out: float = get_constant("worn_out_power")
	var strength: float = worn_out + (1.0 - worn_out) * remaining / float(attacker.max_troops)
	var damage: float = (
		get_constant("base_damage") * attacker.attack / maxf(1.0, defender.defense)
		* get_class_multiplier(attacker.class_key, defender.class_key)
		* strength * (1.0 - terrain_defense) * power)
	if defender.is_guarding:
		damage *= get_constant("guard_multiplier")
	return maxi(int(get_constant("minimum_damage")), roundi(damage))


## Hasil sebenarnya: perkiraan dengan sedikit unsur acak.
static func roll_damage(estimate: int) -> int:
	var spread: float = get_constant("spread")
	return maxi(1, roundi(estimate * randf_range(1.0 - spread, 1.0 + spread)))
