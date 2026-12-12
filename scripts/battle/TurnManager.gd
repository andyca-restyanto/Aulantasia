class_name TurnManager
extends Node
## Mengatur ronde dan giliran pertarungan.
##
## Setiap ronde, semua unit hidup bergiliran dari SPD tertinggi. Pada giliran party, manager
## memancarkan `EventBus.battle_turn_started` lalu menunggu `EventBus.battle_command_selected`
## dari BattleHUD. Musuh memilih aksinya sendiri.
##
## Aturan khusus dari BattleRequest juga diterapkan di sini: batas ronde untuk hadiah
## dan debuff awal musuh (`debuffs` di `battle_rules.json`).

## Jeda setelah animasi tiap aksi agar pesannya sempat terbaca.
@export_range(0.0, 5.0, 0.1) var action_delay_seconds: float = 0.7

var rng: RandomNumberGenerator = RandomNumberGenerator.new()
## Ronde yang sedang berjalan, mulai dari 1; 0 sebelum pertarungan dimulai.
var round_number: int = 0

var _party: Array[BattleUnit] = []
var _enemies: Array[BattleUnit] = []
## Unit yang belum mendapat giliran di ronde ini, urut giliran.
var _waiting_units: Array[BattleUnit] = []
var _current_unit: BattleUnit
var _request: BattleRequest
## Musuh kehilangan giliran sampai ronde ini selesai.
var _enemy_stagger_rounds: int = 0


func start_battle(
		party: Array[BattleUnit], enemies: Array[BattleUnit], request: BattleRequest) -> void:
	_party = party
	_enemies = enemies
	_request = request
	_enemy_stagger_rounds = _get_enemy_stagger_rounds(request.initial_enemy_debuff)
	if not _has_living(_party) or not _has_living(_enemies):
		push_error("TurnManager: pertarungan butuh minimal satu unit hidup di tiap pihak.")
		return
	_run_battle()


func are_enemies_staggered() -> bool:
	return round_number <= _enemy_stagger_rounds


func has_limit_reward() -> bool:
	return not _request.on_win_in_limit_item.is_empty()


## `true` selama kemenangan di ronde ini masih memberi `on_win_in_limit_item`.
func is_limit_reward_available() -> bool:
	return has_limit_reward() and (
		_request.turn_limit <= 0 or round_number <= _request.turn_limit)


## Unit yang sedang giliran, diikuti yang masih menunggu di ronde ini.
func get_turn_order() -> Array[BattleUnit]:
	var order: Array[BattleUnit] = _waiting_units.duplicate()
	if _current_unit != null:
		order.push_front(_current_unit)
	return order


## Musuh yang terjangkau senjata `actor` menurut aturan S/M/L.
func get_attack_targets(actor: BattleUnit) -> Array[BattleUnit]:
	var actor_in_front: bool = _is_in_front(actor)
	return _get_living(_get_opponents(actor)).filter(
		func(target: BattleUnit) -> bool:
			return DamageCalculator.is_in_range(
				actor.weapon_range, actor_in_front, _is_in_front(target)))


func get_available_unites(actor: BattleUnit) -> Array[Dictionary]:
	return UniteSystem.get_available(actor, _party, _waiting_units)


## Target yang bisa dipilih untuk sebuah aksi. Kosong jika aksi tidak butuh pilihan target.
func get_target_choices(action: BattleAction) -> Array[BattleUnit]:
	if action.type == BattleAction.Type.ATTACK:
		return get_attack_targets(action.actor)
	match action.get_target_type():
		"single_enemy", "row_enemies":
			return _get_living(_get_opponents(action.actor))
		"single_ally":
			return _get_living(_get_allies(action.actor))
	return []


func is_action_valid(action: BattleAction) -> bool:
	if action == null or action.actor != _current_unit:
		return false
	match action.type:
		BattleAction.Type.RUNE:
			if not action.actor.can_cast(action.data):
				return false
		BattleAction.Type.ITEM:
			if GameState.get_item_count(DataManager.read_string(action.data, "id", "")) <= 0:
				return false
		BattleAction.Type.UNITE:
			if not get_available_unites(action.actor).has(action.data):
				return false
	match action.get_target_type():
		"self", "all_enemies", "all_allies":
			return true
	return get_target_choices(action).has(action.target)


func _run_battle() -> void:
	while _has_living(_party) and _has_living(_enemies):
		if _waiting_units.is_empty():
			_start_round()
			_waiting_units = _build_turn_order()
		_current_unit = _waiting_units.pop_front()
		if not _current_unit.is_alive():
			continue

		_current_unit.is_defending = false
		var action: BattleAction = null
		if _current_unit.team == BattleUnit.Team.ENEMY:
			EventBus.battle_turn_started.emit(_current_unit)
			action = _choose_enemy_action(_current_unit)
		else:
			while action == null:
				EventBus.battle_turn_started.emit(_current_unit)
				var command: BattleAction = await EventBus.battle_command_selected
				if is_action_valid(command):
					action = command
				else:
					push_warning("TurnManager: perintah tidak valid, pilih ulang.")

		await _perform_action(action)
		await get_tree().create_timer(action_delay_seconds).timeout
	_finish_battle()


func _start_round() -> void:
	round_number += 1
	for enemy: BattleUnit in _enemies:
		enemy.set_staggered(are_enemies_staggered())


func _get_enemy_stagger_rounds(debuff_id: String) -> int:
	if debuff_id.is_empty():
		return 0
	var debuffs: Dictionary = DataManager.get_entry("battle_rules", "debuffs")
	return DataManager.read_int(
		DataManager.read_dict(debuffs, debuff_id), "enemy_stagger_rounds", 0)


func _finish_battle() -> void:
	_current_unit = null
	_waiting_units.clear()
	var is_victory: bool = _has_living(_party)
	if is_victory:
		for unit: BattleUnit in _party:
			unit.save_to_game_state()
	EventBus.battle_finished.emit(is_victory)


## SPD tertinggi lebih dulu. Seri: party mendahului musuh, lalu slot terkecil.
func _build_turn_order() -> Array[BattleUnit]:
	var order: Array[BattleUnit] = _get_living(_party)
	if not are_enemies_staggered():
		order.append_array(_get_living(_enemies))
	order.sort_custom(func(a: BattleUnit, b: BattleUnit) -> bool:
		if a.get_stat("spd") != b.get_stat("spd"):
			return a.get_stat("spd") > b.get_stat("spd")
		if a.team != b.team:
			return a.team == BattleUnit.Team.PARTY
		return a.slot < b.slot)
	return order


## Musuh menyerang target acak yang terjangkau, atau bertahan jika tidak ada.
func _choose_enemy_action(enemy: BattleUnit) -> BattleAction:
	var targets: Array[BattleUnit] = get_attack_targets(enemy)
	if targets.is_empty():
		return BattleAction.create(BattleAction.Type.DEFEND, enemy)
	var action: BattleAction = BattleAction.create(BattleAction.Type.ATTACK, enemy)
	action.target = targets[rng.randi_range(0, targets.size() - 1)]
	return action


## Membayar biaya aksi, memainkan animasinya, dan menerapkan efeknya tepat saat aksinya kena.
func _perform_action(action: BattleAction) -> void:
	var unite_members: Array[BattleUnit] = []
	match action.type:
		BattleAction.Type.RUNE:
			action.actor.spend_charge(action.data)
		BattleAction.Type.ITEM:
			GameState.remove_item(DataManager.read_string(action.data, "id", ""))
		BattleAction.Type.UNITE:
			unite_members = UniteSystem.get_members(action.data, _party)
			for member: BattleUnit in unite_members:
				member.is_defending = false
				_waiting_units.erase(member)

	var targets: Array[BattleUnit] = []
	if action.type != BattleAction.Type.DEFEND:
		targets = _get_affected_units(action)
	var partners: Array[BattleUnit] = unite_members.filter(
		func(member: BattleUnit) -> bool: return member != action.actor)
	# Rekan Resonansi bergerak bersamaan dengan pemimpinnya; lama ancang-ancangnya sama.
	for index: int in partners.size():
		partners[index].play_windup(action, targets, _get_partner_offset(index))
	await action.actor.play_windup(action, targets)

	if action.type == BattleAction.Type.DEFEND:
		action.actor.is_defending = true
	var results: Array[DamageCalculator.HitResult] = []
	for target: BattleUnit in targets:
		var result: DamageCalculator.HitResult = _calculate_result(action, target, unite_members)
		if result != null:
			target.apply_result(result)
			results.append(result)
	EventBus.battle_action_resolved.emit(action, results)

	for partner: BattleUnit in partners:
		partner.play_recovery()
	await action.actor.play_recovery()


## Rekan berdiri bergantian di kanan dan kiri pemimpin Resonansi.
func _get_partner_offset(index: int) -> float:
	var side: float = 1.0 if index % 2 == 0 else -1.0
	return side * BattleUnit.UNITE_SPACING * ceilf((index + 1) / 2.0)


func _calculate_result(
		action: BattleAction, target: BattleUnit,
		unite_members: Array[BattleUnit]) -> DamageCalculator.HitResult:
	if action.type == BattleAction.Type.ATTACK:
		return DamageCalculator.calculate_attack(action.actor, target, rng)
	if action.type == BattleAction.Type.UNITE:
		return DamageCalculator.calculate_unite(
			unite_members, DataManager.read_float(action.data, "power_multiplier", 1.0), target, rng)

	var effect_type: String = DataManager.read_string(action.data, "effect_type", "")
	if action.type == BattleAction.Type.ITEM and effect_type == "heal":
		return DamageCalculator.create_heal(target, DataManager.read_int(action.data, "amount", 0))
	if action.type == BattleAction.Type.RUNE:
		var multiplier: float = DataManager.read_float(action.data, "power_multiplier", 1.0)
		match effect_type:
			"heal":
				return DamageCalculator.calculate_magic_heal(action.actor, multiplier, target)
			"magic_damage":
				return DamageCalculator.calculate_magic(action.actor, multiplier, target, rng)
	push_warning("TurnManager: effect_type '%s' tidak dikenal." % effect_type)
	return null


func _get_affected_units(action: BattleAction) -> Array[BattleUnit]:
	match action.get_target_type():
		"all_enemies":
			return _get_living(_get_opponents(action.actor))
		"all_allies":
			return _get_living(_get_allies(action.actor))
		"row_enemies":
			return _get_living(_get_opponents(action.actor)).filter(
				func(unit: BattleUnit) -> bool:
					return unit.is_front_row() == action.target.is_front_row())
	return [action.target]


## Baris efektif untuk jangkauan: bila baris depan sebuah tim habis, baris belakang dianggap maju.
func _is_in_front(unit: BattleUnit) -> bool:
	if unit.is_front_row():
		return true
	return not _get_living(_get_allies(unit)).any(
		func(ally: BattleUnit) -> bool: return ally.is_front_row())


func _get_allies(unit: BattleUnit) -> Array[BattleUnit]:
	return _party if unit.team == BattleUnit.Team.PARTY else _enemies


func _get_opponents(unit: BattleUnit) -> Array[BattleUnit]:
	return _enemies if unit.team == BattleUnit.Team.PARTY else _party


func _get_living(units: Array[BattleUnit]) -> Array[BattleUnit]:
	return units.filter(func(unit: BattleUnit) -> bool: return unit.is_alive())


func _has_living(units: Array[BattleUnit]) -> bool:
	return units.any(func(unit: BattleUnit) -> bool: return unit.is_alive())
