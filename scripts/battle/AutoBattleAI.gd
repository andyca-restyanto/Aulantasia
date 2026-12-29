class_name AutoBattleAI
extends RefCounted
## Memilih perintah party saat Auto Battle menyala: membangkitkan teman yang tumbang, menyembuhkan
## teman yang HP-nya di bawah `heal_below_hp_ratio` (`auto_battle` di `battle_rules.json`), selain
## itu menyerang musuh terlemah.
##
## Sihir serangan dan Resonansi sengaja tidak dipakai, agar jatahnya tetap diatur pemain.


static func choose_action(turn_manager: TurnManager, actor: BattleUnit) -> BattleAction:
	var action: BattleAction = _create_revive(turn_manager, actor)
	if action != null:
		return action
	action = _create_heal(turn_manager, actor)
	if action != null:
		return action
	action = BattleAction.create(BattleAction.Type.ATTACK, actor)
	action.target = _find_weakest(turn_manager.get_attack_targets(actor))
	if action.target != null:
		return action
	return BattleAction.create(BattleAction.Type.DEFEND, actor)


## Sihir `revive` untuk semua bila yang tumbang lebih dari satu, selain itu untuk satu orang; `null`
## bila tidak ada yang tumbang atau sihirnya tidak bisa dipakai.
static func _create_revive(turn_manager: TurnManager, actor: BattleUnit) -> BattleAction:
	var fallen: Array[BattleUnit] = turn_manager.get_fallen_allies(actor)
	var preferred_target: String = "all_fallen" if fallen.size() > 1 else "fallen_ally"
	var best: Dictionary = {}
	for spell: Dictionary in actor.get_spells():
		if (
				DataManager.read_string(spell, "effect_type", "") == "revive"
				and turn_manager.is_spell_usable(actor, spell)
				and (best.is_empty() or DataManager.read_string(spell, "target", "") == preferred_target)):
			best = spell
	if best.is_empty():
		return null
	var action: BattleAction = BattleAction.create(BattleAction.Type.RUNE, actor, best)
	if action.get_target_type() == "fallen_ally":
		action.target = fallen[0]
	return action


## Sihir didahulukan karena jatahnya pulih di penginapan; item dipakai bila tidak ada sihir.
static func _create_heal(turn_manager: TurnManager, actor: BattleUnit) -> BattleAction:
	var threshold: float = DataManager.read_float(
		DataManager.get_entry("battle_rules", "auto_battle"), "heal_below_hp_ratio", 0.0)
	var wounded: Array[BattleUnit] = turn_manager.get_living_allies(actor).filter(
		func(unit: BattleUnit) -> bool: return _get_hp_ratio(unit) < threshold)
	if wounded.is_empty():
		return null
	wounded.sort_custom(func(a: BattleUnit, b: BattleUnit) -> bool:
		return _get_hp_ratio(a) < _get_hp_ratio(b))

	var spells: Array[Dictionary] = actor.get_spells().filter(actor.can_cast)
	var action: BattleAction = _pick_heal(
		BattleAction.Type.RUNE, actor, spells, "power_multiplier", wounded)
	if action != null:
		return action
	var items: Array[Dictionary] = []
	for item_id: String in GameState.get_battle_item_ids():
		items.append(DataManager.get_item(item_id))
	return _pick_heal(BattleAction.Type.ITEM, actor, items, "amount", wounded)


## Penyembuh untuk semua bila yang terluka lebih dari satu, selain itu untuk satu orang; yang
## terkuat menurut `power_key` didahulukan. `null` bila tidak ada penyembuh sama sekali.
static func _pick_heal(
		type: BattleAction.Type, actor: BattleUnit, options: Array[Dictionary],
		power_key: String, wounded: Array[BattleUnit]) -> BattleAction:
	var preferred_target: String = "all_allies" if wounded.size() > 1 else "single_ally"
	var best: Dictionary = {}
	for option: Dictionary in options:
		if DataManager.read_string(option, "effect_type", "") != "heal":
			continue
		if best.is_empty() or _is_better_heal(option, best, preferred_target, power_key):
			best = option
	if best.is_empty():
		return null
	var action: BattleAction = BattleAction.create(type, actor, best)
	if action.get_target_type() == "single_ally":
		action.target = wounded[0]
	return action


static func _is_better_heal(
		option: Dictionary, best: Dictionary, preferred_target: String, power_key: String) -> bool:
	var option_fits: bool = DataManager.read_string(option, "target", "") == preferred_target
	var best_fits: bool = DataManager.read_string(best, "target", "") == preferred_target
	if option_fits != best_fits:
		return option_fits
	return (
		DataManager.read_float(option, power_key, 0.0)
		> DataManager.read_float(best, power_key, 0.0))


static func _find_weakest(targets: Array[BattleUnit]) -> BattleUnit:
	var weakest: BattleUnit = null
	for target: BattleUnit in targets:
		if weakest == null or target.current_hp < weakest.current_hp:
			weakest = target
	return weakest


static func _get_hp_ratio(unit: BattleUnit) -> float:
	return float(unit.current_hp) / maxi(1, unit.get_max_hp())
