class_name TurnManager
extends Node
## Mengatur ronde dan giliran pertarungan.
##
## Setiap ronde, semua unit hidup bergiliran dari SPD tertinggi, dan bos bergerak dua kali
## (`boss.turns_per_round` di `battle_rules.json`). Pada giliran party, manager
## memancarkan `EventBus.battle_turn_started` lalu menunggu `EventBus.battle_command_selected`
## dari BattleHUD. Musuh memilih aksinya sendiri; jadwal sihir dan skill boss ada di `ai` pada
## `monsters.json`.
##
## Aturan khusus dari BattleRequest juga diterapkan di sini: batas ronde untuk hadiah
## dan debuff awal musuh (`debuffs` di `battle_rules.json`).

## Pukulan beruntun tiap anggota Resonansi sebelum pukulan penutup bersama.
const UNITE_STRIKES_PER_MEMBER: int = 3
const UNITE_CHARGE_SECONDS: float = 0.35
const UNITE_DASH_SECONDS: float = 0.26
const UNITE_STRIKE_SECONDS: float = 0.13
## Ancang-ancang sebelum pukulan penutup, dan lama angka totalnya dibiarkan terbaca.
const UNITE_FINISH_SECONDS: float = 0.22
const UNITE_TOTAL_SECONDS: float = 0.9
const UNITE_RING_RADIUS: float = 0.85
## Putaran posisi di sekeliling target tiap pukulan, agar anggota menyilang dari segala arah.
const UNITE_STRIKE_ANGLE: float = TAU * 0.4
const UNITE_STRIKE_SHAKE: float = 0.05
const UNITE_FINISH_SHAKE: float = 0.2
const UNITE_FINISH_SHAKE_SECONDS: float = 0.55

## Jeda setelah animasi tiap aksi agar pesannya sempat terbaca.
@export_range(0.0, 5.0, 0.1) var action_delay_seconds: float = 0.7
## Panggung untuk animasi Resonansi Cakrawala.
@export var unite_cinematic: UniteCinematic

var rng: RandomNumberGenerator = RandomNumberGenerator.new()
## Ronde yang sedang berjalan, mulai dari 1; 0 sebelum pertarungan dimulai.
var round_number: int = 0

var _party: Array[BattleUnit] = []
var _enemies: Array[BattleUnit] = []
## Unit yang belum mendapat giliran di ronde ini, urut giliran.
var _waiting_units: Array[BattleUnit] = []
var _current_unit: BattleUnit
var _request: BattleRequest
## Ronde terakhir `team_regeneration` memulihkan party, supaya hanya berlaku sekali tiap ronde.
var _team_regeneration_round: int = 0
## Musuh kehilangan giliran sampai ronde ini selesai.
var _enemy_stagger_rounds: int = 0
var _has_fled: bool = false
## Potch yang dibawa tiap musuh pencuri; kembali ke pemain saat musuhnya tumbang.
var _stolen_potch: Dictionary[BattleUnit, int] = {}
## Musuh yang sudah memanggil bantuan; `summon` hanya bekerja sekali untuk tiap musuh.
var _summoners: Array[BattleUnit] = []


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


## Dipanggil BattleArena untuk musuh yang baru datang; gilirannya mulai ronde berikutnya.
func add_enemy(unit: BattleUnit) -> void:
	_enemies.append(unit)


func are_enemies_staggered() -> bool:
	return round_number <= _enemy_stagger_rounds


func has_limit_reward() -> bool:
	return not _request.on_win_in_limit_item.is_empty()


## `true` selama kemenangan di ronde ini masih memberi `on_win_in_limit_item`.
func is_limit_reward_available() -> bool:
	return has_limit_reward() and (
		_request.turn_limit <= 0 or round_number <= _request.turn_limit)


func get_defeated_enemies() -> Array[BattleUnit]:
	return _enemies.filter(func(enemy: BattleUnit) -> bool:
		return not enemy.is_alive() and not enemy.has_escaped)


## Jumlah `exp` atau `potch` semua musuh yang dikalahkan, ditambah bonus jumlah musuhnya.
func get_total_reward(reward: String) -> int:
	var defeated: Array[BattleUnit] = get_defeated_enemies()
	var total: int = 0
	for enemy: BattleUnit in defeated:
		total += MonsterRules.get_reward(
			DataManager.get_enemy(enemy.unit_id), reward, enemy.level)
	return roundi(total * (1.0 + MonsterRules.get_group_bonus(defeated.size())))


func has_fled() -> bool:
	return _has_fled


## Hanya `true` di pertarungan acak (`BattleRequest.can_escape`), dan tidak pernah melawan boss.
func can_flee() -> bool:
	return _request.can_escape and not _enemies.any(func(enemy: BattleUnit) -> bool:
		return DataManager.read_bool(DataManager.get_enemy(enemy.unit_id), "is_boss", false))


func get_flee_chance() -> float:
	return DamageCalculator.get_flee_chance(_get_living(_party), _get_living(_enemies))


func get_living_allies(unit: BattleUnit) -> Array[BattleUnit]:
	return _get_living(_get_allies(unit))


## Teman yang tumbang dan bisa dibangkitkan sihir `revive`. Yang kabur dari arena tidak termasuk.
func get_fallen_allies(unit: BattleUnit) -> Array[BattleUnit]:
	return _get_allies(unit).filter(
		func(ally: BattleUnit) -> bool: return not ally.is_alive() and not ally.has_escaped)


## Charge-nya masih ada, dan sihir `revive` hanya bisa dipakai bila ada teman yang tumbang.
func is_spell_usable(actor: BattleUnit, spell: Dictionary) -> bool:
	if not actor.can_cast(spell):
		return false
	return (
		DataManager.read_optional_string(spell, "effect_type") != "revive"
		or not get_fallen_allies(actor).is_empty())


## Musuh yang terjangkau senjata `actor` menurut aturan S/M/L. Kosong bila senjata S dipakai dari
## baris belakang.
func get_attack_targets(actor: BattleUnit) -> Array[BattleUnit]:
	var actor_in_front: bool = _can_attack_as_front(actor)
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
		"fallen_ally":
			return get_fallen_allies(action.actor)
	return []


func is_action_valid(action: BattleAction) -> bool:
	if action == null or action.actor != _current_unit:
		return false
	match action.type:
		BattleAction.Type.RUNE:
			if not is_spell_usable(action.actor, action.data):
				return false
		BattleAction.Type.ITEM:
			if GameState.get_item_count(DataManager.read_string(action.data, "id", "")) <= 0:
				return false
		BattleAction.Type.FLEE:
			return can_flee()
		BattleAction.Type.UNITE:
			if not get_available_unites(action.actor).has(action.data):
				return false
	match action.get_target_type():
		"self", "all_enemies", "all_allies", "all_fallen":
			return true
	return get_target_choices(action).has(action.target)


func _run_battle() -> void:
	while not _has_fled and _has_living(_party) and _has_living(_enemies):
		if _waiting_units.is_empty():
			_start_round()
			_waiting_units = _build_turn_order()
		_current_unit = _waiting_units.pop_front()
		if not _current_unit.is_alive():
			continue

		_current_unit.turns_this_round += 1
		_current_unit.shell_multiplier = 1.0
		_current_unit.is_defending = false
		if _current_unit.is_bound:
			_current_unit.is_bound = false
			EventBus.battle_effect_triggered.emit(
				"bound_skip", {"target": _current_unit.display_name})
			await get_tree().create_timer(action_delay_seconds).timeout
			continue
		var action: BattleAction = null
		if _current_unit.team == BattleUnit.Team.ENEMY:
			EventBus.battle_turn_started.emit(_current_unit)
			if _current_unit.turns_this_round == 1:
				await _regrow(_current_unit)
			else:
				EventBus.battle_effect_triggered.emit(
					"acts_again", {"actor": _current_unit.display_name})
			action = _choose_enemy_action(_current_unit)
		else:
			await _regenerate(_current_unit)
			await _regenerate_team(_current_unit)
			while action == null:
				EventBus.battle_turn_started.emit(_current_unit)
				var command: BattleAction = await EventBus.battle_command_selected
				if is_action_valid(command):
					action = command
				else:
					push_warning("TurnManager: perintah tidak valid, pilih ulang.")

		await _perform_action(action)
		await _make_last_stands()
		_return_stolen_potch()
		await _burst_steam_armor()
		await _give_last_orders()
		await _revive_fallen()
		await get_tree().create_timer(action_delay_seconds).timeout
	_finish_battle()


func _start_round() -> void:
	round_number += 1
	for enemy: BattleUnit in _enemies:
		enemy.set_staggered(are_enemies_staggered())
	for unit: BattleUnit in _party + _enemies:
		unit.turns_this_round = 0
		if round_number > 1:
			unit.pass_round()


func _get_enemy_stagger_rounds(debuff_id: String) -> int:
	if debuff_id.is_empty():
		return 0
	var debuffs: Dictionary = DataManager.get_entry("battle_rules", "debuffs")
	return DataManager.read_int(
		DataManager.read_dict(debuffs, debuff_id), "enemy_stagger_rounds", 0)


func _finish_battle() -> void:
	_current_unit = null
	_waiting_units.clear()
	var is_victory: bool = not _has_fled and _has_living(_party)
	# Kalah mengembalikan keadaan party seperti semula, sedangkan kabur membawa lukanya.
	if not is_victory and not _has_fled:
		for thief: BattleUnit in _stolen_potch:
			GameState.add_potch(_stolen_potch[thief])
	if is_victory or _has_fled:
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
	return _add_extra_turns(order)


## Giliran tambahan bos disebar merata di ronde itu, supaya pemain selalu sempat menyembuhkan di
## antaranya: bila giliran pertamanya di awal, yang kedua datang setelah separuh unit lain bergerak.
func _add_extra_turns(order: Array[BattleUnit]) -> Array[BattleUnit]:
	var places: Array[Dictionary] = []
	for index: int in order.size():
		var turns: int = order[index].get_turns_per_round()
		for turn: int in turns:
			places.append({
				"unit": order[index],
				"place": fposmod(index + turn * order.size() / float(turns), order.size()),
				"is_extra": turn > 0})
	places.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		if not is_equal_approx(a["place"], b["place"]):
			return a["place"] < b["place"]
		return not a["is_extra"] and b["is_extra"])
	var result: Array[BattleUnit] = []
	for entry: Dictionary in places:
		result.append(entry["unit"])
	return result


## Musuh memakai aksi khusus bila jadwalnya tiba. Selain itu ia menyerang target acak yang
## terjangkau, atau bertahan jika tidak ada.
func _choose_enemy_action(enemy: BattleUnit) -> BattleAction:
	enemy.turns_taken += 1
	var special: BattleAction = _create_special_action(enemy)
	if special != null:
		return special
	var targets: Array[BattleUnit] = get_attack_targets(enemy)
	if targets.is_empty():
		return BattleAction.create(BattleAction.Type.DEFEND, enemy)
	var action: BattleAction = BattleAction.create(BattleAction.Type.ATTACK, enemy)
	action.target = targets[rng.randi_range(0, targets.size() - 1)]
	return action


## Sihir atau skill yang dijadwalkan untuk giliran ini, atau `null`. Sihir bisa mengenai siapa saja;
## skill hanya yang terjangkau senjatanya.
func _create_special_action(enemy: BattleUnit) -> BattleAction:
	var monster: Dictionary = DataManager.get_enemy(enemy.unit_id)
	var entry: Dictionary = MonsterRules.get_special_action(monster, enemy.turns_taken, enemy.is_enraged)
	if entry.is_empty():
		return null
	var type: BattleAction.Type = BattleAction.Type.SKILL
	var data: Dictionary = {}
	var targets: Array[BattleUnit] = []
	if entry.has("rune_id"):
		type = BattleAction.Type.RUNE
		data = MonsterRules.get_spell(
			monster, DataManager.read_string(entry, "rune_id", ""),
			DataManager.read_int(entry, "spell_level", 1))
		targets = _get_living(_get_opponents(enemy))
	else:
		data = MonsterRules.get_skill(monster, DataManager.read_string(entry, "skill_id", ""))
		if DataManager.read_optional_string(data, "effect_type") == "summon" and _summoners.has(enemy):
			return null
		targets = _get_skill_targets(enemy, data)
	if data.is_empty() or targets.is_empty():
		return null
	var action: BattleAction = BattleAction.create(type, enemy, data)
	action.target = targets[rng.randi_range(0, targets.size() - 1)]
	return action


## Skill untuk diri sendiri, untuk teman yang lukanya paling parah, atau untuk lawan yang terjangkau.
func _get_skill_targets(enemy: BattleUnit, skill: Dictionary) -> Array[BattleUnit]:
	match DataManager.read_optional_string(skill, "target"):
		"self":
			return [enemy]
		"single_ally":
			var wounded: Array[BattleUnit] = get_living_allies(enemy).filter(
				func(unit: BattleUnit) -> bool: return unit.current_hp < unit.get_max_hp())
			wounded.sort_custom(func(a: BattleUnit, b: BattleUnit) -> bool:
				return a.current_hp * b.get_max_hp() < b.current_hp * a.get_max_hp())
			return wounded.slice(0, 1)
	return get_attack_targets(enemy)


## Membayar biaya aksi, memainkan animasinya, dan menerapkan efeknya tepat saat aksinya kena.
func _perform_action(action: BattleAction) -> void:
	if action.type == BattleAction.Type.FLEE:
		await _perform_flee(action.actor)
		return
	if action.type == BattleAction.Type.UNITE:
		await _perform_unite(action)
		return
	var skill_effect: String = (
		DataManager.read_optional_string(action.data, "effect_type")
		if action.type == BattleAction.Type.SKILL else "")
	if skill_effect == "escape":
		EventBus.battle_action_resolved.emit(action, [] as Array[DamageCalculator.HitResult])
		await action.actor.escape(UniteCinematic.get_center(_get_living(_party)))
		return
	if skill_effect == "summon":
		await _perform_summon(action)
		return
	var is_charge_saved: bool = false
	match action.type:
		BattleAction.Type.RUNE:
			if rng.randf() < action.actor.get_passive("charge_save_chance"):
				is_charge_saved = true
			else:
				action.actor.spend_charge(action.data)
		BattleAction.Type.ITEM:
			GameState.remove_item(DataManager.read_string(action.data, "id", ""))

	var targets: Array[BattleUnit] = []
	if action.type != BattleAction.Type.DEFEND:
		targets = _get_affected_units(action)
	await action.actor.play_windup(action, targets)

	if action.type == BattleAction.Type.DEFEND:
		action.actor.is_defending = true
	var results: Array[DamageCalculator.HitResult] = []
	for target: BattleUnit in targets:
		var result: DamageCalculator.HitResult = _calculate_result(action, target)
		if result != null:
			target.apply_result(result)
			results.append(result)
	EventBus.battle_action_resolved.emit(action, results)
	if action.type == BattleAction.Type.RUNE:
		_stop_regrowth(action, results)
		_crack_steam_armor(action, results)
		if action.data.has("drain_ratio"):
			_drain_life(action, results)
		_apply_status(action, targets, results)
		if is_charge_saved:
			EventBus.battle_effect_triggered.emit("charge_saved", {"actor": action.actor.display_name})
	if skill_effect == "harden":
		action.actor.shell_multiplier = DataManager.read_float(
			action.data, "physical_damage_multiplier", 1.0)
	if action.type == BattleAction.Type.SKILL and action.data.has("on_hit"):
		for result: DamageCalculator.HitResult in results:
			_apply_on_hit(
				action.actor, result, DataManager.read_dict(action.data, "on_hit"))

	if action.type == BattleAction.Type.ATTACK:
		_steal_life(action.actor, results)
		results = await _perform_extra_attacks(action, results)
	_reflect_damage(action.actor, results)
	_harvest_charge(action.actor, targets)
	await action.actor.play_recovery()
	if action.type == BattleAction.Type.ATTACK:
		for result: DamageCalculator.HitResult in results:
			await _perform_counter(action.actor, result)


## Memanggil semua ID di `monsters` skill itu. Yang tidak kebagian slot kosong tidak datang.
func _perform_summon(action: BattleAction) -> void:
	_summoners.append(action.actor)
	EventBus.battle_action_resolved.emit(action, [] as Array[DamageCalculator.HitResult])
	await action.actor.play_resonance_charge()
	for enemy_id: Variant in DataManager.read_array(action.data, "monsters"):
		EventBus.battle_summon_requested.emit(str(enemy_id))


## Pukulan tambahan dari Rune ber-`attack_count` dan peluang `double_strike_chance`, ke sasaran yang sama selama ia masih berdiri.
## Mengembalikan hasil yang menentukan balasan: pukulan terakhir yang kena, supaya satu perintah
## Serang dibalas paling banyak sekali.
func _perform_extra_attacks(
		action: BattleAction, first_results: Array[DamageCalculator.HitResult]
		) -> Array[DamageCalculator.HitResult]:
	var answered: Array[DamageCalculator.HitResult] = first_results
	var count: int = action.actor.get_attack_count()
	if rng.randf() < action.actor.get_passive("double_strike_chance"):
		count += 1
	for index: int in range(1, count):
		if action.target == null or not action.target.is_alive():
			break
		await action.actor.play_windup(action, [action.target])
		var result: DamageCalculator.HitResult = _calculate_result(action, action.target)
		action.target.apply_result(result)
		var results: Array[DamageCalculator.HitResult] = [result]
		EventBus.battle_action_resolved.emit(action, results)
		EventBus.battle_effect_triggered.emit("attack_again", {"count": index + 1})
		_steal_life(action.actor, results)
		_reflect_damage(action.actor, results)
		if not result.is_miss:
			answered = results
	return answered


## Rune ber-`life_steal`: sebagian damage serangan senjata kembali menjadi HP penyerangnya.
func _steal_life(actor: BattleUnit, results: Array[DamageCalculator.HitResult]) -> void:
	var ratio: float = actor.get_life_steal()
	if ratio <= 0.0:
		return
	var damage: int = 0
	for result: DamageCalculator.HitResult in results:
		if not result.is_miss and not result.is_blocked and not result.is_heal:
			damage += result.amount
	_heal_from_rune(actor, roundi(damage * ratio), "life_steal")


## Sihir ber-`drain_ratio`: sebagian damage-nya menjadi HP perapalnya, atau dibagi rata ke semua
## temannya yang masih berdiri bila `drain_shared`.
func _drain_life(action: BattleAction, results: Array[DamageCalculator.HitResult]) -> void:
	var damage: int = 0
	for result: DamageCalculator.HitResult in results:
		if not result.is_miss and not result.is_heal:
			damage += result.amount
	var amount: int = roundi(damage * DataManager.read_float(action.data, "drain_ratio", 0.0))
	if (
			not action.data.has("drain_shared")
			or not DataManager.read_bool(action.data, "drain_shared", false)):
		_heal_from_rune(action.actor, amount, "life_steal")
		return
	var allies: Array[BattleUnit] = get_living_allies(action.actor)
	var share: int = roundi(float(amount) / maxi(1, allies.size()))
	var healed: int = 0
	for ally: BattleUnit in allies:
		var healing: DamageCalculator.HitResult = DamageCalculator.create_heal(ally, share)
		if healing.amount > 0:
			ally.apply_result(healing)
			healed += healing.amount
	if healed > 0:
		EventBus.battle_effect_triggered.emit("life_shared", {"amount": healed})


## Efek sementara sihir (`status` di `runes.json`): `stats` mengubah statistik, `barrier` memasang
## pelindung sebesar pengali itu kali kekuatan pulih perapalnya. Sihir serangan hanya mengenakannya
## pada sasaran yang kena dan masih berdiri. Bos hanya terkena `status.boss_factor` bagiannya.
func _apply_status(
		action: BattleAction, targets: Array[BattleUnit],
		results: Array[DamageCalculator.HitResult]) -> void:
	if not action.data.has("status"):
		return
	var status: Dictionary = DataManager.read_dict(action.data, "status")
	var rounds: int = DataManager.read_int(status, "rounds", 1)
	var changes: Dictionary = DataManager.read_dict(status, "stats") if status.has("stats") else {}
	var affected: Array[BattleUnit] = targets.filter(func(unit: BattleUnit) -> bool:
		return unit.is_alive() and not results.any(func(hit: DamageCalculator.HitResult) -> bool:
			return hit.target == unit and (hit.is_miss or hit.is_heal)))
	if affected.is_empty():
		return
	for unit: BattleUnit in affected:
		var factor: float = 1.0
		if unit.team == BattleUnit.Team.ENEMY and DataManager.read_bool(
				DataManager.get_enemy(unit.unit_id), "is_boss", false):
			factor = DataManager.read_float(
				DataManager.get_entry("battle_rules", "status"), "boss_factor", 1.0)
		var notes: PackedStringArray = []
		for stat_key: String in changes:
			var amount: float = DataManager.read_float(changes, stat_key, 0.0) * factor
			unit.change_stat(stat_key, amount, rounds)
			notes.append(BattleUnit.describe_stat_change(stat_key, amount))
		if status.has("barrier"):
			unit.set_barrier(roundi(DamageCalculator.get_spell_heal_power(
				action.actor, DataManager.read_float(status, "barrier", 0.0))), rounds)
			notes.append(DataManager.read_string(
				DataManager.get_entry("battle_text", "floating"), "barrier", ""))
		unit.show_note(
			"\n".join(notes), "heal" if unit.team == action.actor.team else "damage")
	EventBus.battle_effect_triggered.emit("status_applied", {"rounds": rounds})


## `damage_reflect`: sebagian damage yang diterima (senjata maupun sihir) kembali ke penyerangnya.
## Pantulannya tidak pernah dipantulkan lagi.
func _reflect_damage(attacker: BattleUnit, results: Array[DamageCalculator.HitResult]) -> void:
	var total: int = 0
	var reflectors: PackedStringArray = []
	for result: DamageCalculator.HitResult in results:
		if (
				result.is_miss or result.is_blocked or result.is_heal
				or result.target.team == attacker.team):
			continue
		var amount: int = roundi(result.amount * result.target.get_passive("damage_reflect"))
		if amount > 0:
			total += amount
			reflectors.append(result.target.display_name)
	if total <= 0 or not attacker.is_alive():
		return
	var reflected: DamageCalculator.HitResult = DamageCalculator.HitResult.new()
	reflected.target = attacker
	reflected.amount = total
	attacker.apply_result(reflected)
	EventBus.battle_effect_triggered.emit("damage_reflect", {
		"actor": ", ".join(reflectors), "target": attacker.display_name, "amount": total})


## `kill_charge`: mengalahkan musuh dengan senjata atau sihir mengembalikan charge sihir, satu untuk
## tiap musuh yang tumbang.
func _harvest_charge(actor: BattleUnit, targets: Array[BattleUnit]) -> void:
	var amount: int = int(actor.get_passive("kill_charge"))
	if amount <= 0 or not actor.is_alive():
		return
	var restored: int = 0
	for target: BattleUnit in targets:
		if target.team == actor.team or target.is_alive():
			continue
		for index: int in amount:
			if actor.restore_charge():
				restored += 1
	if restored > 0:
		EventBus.battle_effect_triggered.emit(
			"kill_charge", {"actor": actor.display_name, "amount": restored})


## `last_stand`: pemakainya bangkit seketika dari pukulan mematikan, sekali tiap pertarungan.
func _make_last_stands() -> void:
	for unit: BattleUnit in _party:
		if unit.make_last_stand():
			EventBus.battle_effect_triggered.emit("last_stand", {"target": unit.display_name})
			await get_tree().create_timer(action_delay_seconds).timeout


## `team_regeneration`: seluruh party pulih di awal giliran pemakainya. Bila beberapa orang
## memakainya, hanya yang bergerak lebih dulu di ronde itu yang berlaku.
func _regenerate_team(unit: BattleUnit) -> void:
	var ratio: float = unit.get_passive("team_regeneration")
	if ratio <= 0.0 or _team_regeneration_round == round_number:
		return
	_team_regeneration_round = round_number
	var healed: int = 0
	for ally: BattleUnit in get_living_allies(unit):
		var healing: DamageCalculator.HitResult = DamageCalculator.create_heal(
			ally, roundi(ally.get_max_hp() * ratio))
		if healing.amount > 0:
			ally.apply_result(healing)
			healed += healing.amount
	if healed > 0:
		EventBus.battle_effect_triggered.emit(
			"team_regeneration", {"actor": unit.display_name, "amount": healed})
		await get_tree().create_timer(action_delay_seconds).timeout


## Rune ber-`turn_regeneration`: pulih di awal giliran sebelum pemain memilih perintah.
func _regenerate(unit: BattleUnit) -> void:
	if _heal_from_rune(unit, unit.get_turn_regeneration(), "turn_regeneration"):
		await get_tree().create_timer(action_delay_seconds).timeout


## `false` bila tidak ada HP yang benar-benar pulih, supaya pesannya tidak muncul sia-sia.
func _heal_from_rune(unit: BattleUnit, amount: int, message_key: String) -> bool:
	var healing: DamageCalculator.HitResult = DamageCalculator.create_heal(unit, amount)
	if healing.amount <= 0:
		return false
	unit.apply_result(healing)
	EventBus.battle_effect_triggered.emit(message_key, {
		"actor": unit.display_name, "target": unit.display_name, "amount": healing.amount})
	return true


## Akibat tambahan skill yang kena, menurut `on_hit`-nya di `monsters.json`.
func _apply_on_hit(
		actor: BattleUnit, result: DamageCalculator.HitResult, effect: Dictionary) -> void:
	var target: BattleUnit = result.target
	if result.is_miss or result.is_blocked:
		return
	if effect.has("chance") and rng.randf() >= DataManager.read_float(effect, "chance", 1.0):
		return
	var values: Dictionary = {"actor": actor.display_name, "target": target.display_name}
	var type: String = DataManager.read_string(effect, "type", "")
	match type:
		"drain_hp":
			actor.apply_result(DamageCalculator.create_heal(
				actor, roundi(result.amount * DataManager.read_float(effect, "ratio", 0.0))))
		"drain_charge":
			if not target.is_alive() or not target.lose_charge():
				return
		"bind":
			if not target.is_alive():
				return
			target.is_bound = true
		"steal_potch":
			var amount: int = mini(GameState.potch, DataManager.read_int(effect, "amount", 0))
			if amount <= 0 or not GameState.spend_potch(amount):
				return
			_stolen_potch[actor] = _stolen_potch.get(actor, 0) + amount
			values["amount"] = amount
		_:
			push_warning("TurnManager: on_hit '%s' tidak dikenal." % type)
			return
	EventBus.battle_effect_triggered.emit(type, values)


## Sifat `counter` musuh, atau `counter_chance` dari perlengkapan party: membalas senjata jarak
## dekat (S) yang mengenainya, bila ia masih berdiri.
func _perform_counter(attacker: BattleUnit, hit: DamageCalculator.HitResult) -> void:
	var defender: BattleUnit = hit.target
	if hit.is_miss or not defender.is_alive() or attacker.weapon_range != "S":
		return
	var counter: Dictionary = {}
	if defender.team == BattleUnit.Team.ENEMY:
		counter = MonsterRules.get_trait(DataManager.get_enemy(defender.unit_id), "counter")
	elif defender.get_passive("counter_chance") > 0.0:
		counter = {
			"chance": defender.get_passive("counter_chance"),
			"power_multiplier": DataManager.read_float(
				DataManager.get_entry("battle_rules", "counter"), "party_power_multiplier", 1.0)}
	if counter.is_empty() or rng.randf() >= DataManager.read_float(counter, "chance", 0.0):
		return
	await get_tree().create_timer(action_delay_seconds).timeout
	var action: BattleAction = BattleAction.create(BattleAction.Type.ATTACK, defender)
	action.target = attacker
	await defender.play_windup(action, [attacker])
	var result: DamageCalculator.HitResult = DamageCalculator.calculate_attack(
		defender, attacker, rng, DataManager.read_float(counter, "power_multiplier", 1.0))
	attacker.apply_result(result)
	EventBus.battle_action_resolved.emit(action, [result] as Array[DamageCalculator.HitResult])
	EventBus.battle_effect_triggered.emit("counter", {"actor": defender.display_name})
	await defender.play_recovery()


## Musuh bersifat `revive` bangkit sekali setelah tumbang.
func _revive_fallen() -> void:
	for enemy: BattleUnit in _enemies:
		if enemy.can_revive():
			await get_tree().create_timer(action_delay_seconds).timeout
			enemy.revive()
			EventBus.battle_effect_triggered.emit("revive", {"target": enemy.display_name})


## Sifat `regrow`: pulih di awal giliran pertamanya tiap ronde, kecuali sejak itu ia terkena sihir
## berelemen `stopped_by`.
func _regrow(enemy: BattleUnit) -> void:
	var amount: int = enemy.get_regrowth()
	if amount <= 0:
		return
	var values: Dictionary = {"target": enemy.display_name}
	if enemy.is_regrowth_stopped:
		enemy.is_regrowth_stopped = false
		EventBus.battle_effect_triggered.emit("regrow_stopped", values)
	elif enemy.current_hp < enemy.get_max_hp():
		enemy.apply_result(DamageCalculator.create_heal(enemy, amount))
		EventBus.battle_effect_triggered.emit("regrow", values)
	else:
		return
	await get_tree().create_timer(action_delay_seconds).timeout


func _stop_regrowth(action: BattleAction, results: Array[DamageCalculator.HitResult]) -> void:
	var element: String = RuneRules.get_spell_element(
		DataManager.read_optional_string(action.data, "anim_id"))
	if element.is_empty():
		return
	for result: DamageCalculator.HitResult in results:
		if result.is_heal or result.is_miss or result.target.team != BattleUnit.Team.ENEMY:
			continue
		var regrow: Dictionary = MonsterRules.get_trait(
			DataManager.get_enemy(result.target.unit_id), "regrow")
		if not regrow.is_empty() and DataManager.read_string(regrow, "stopped_by", "") == element:
			result.target.is_regrowth_stopped = true


## Sihir berelemen `cracked_by` meretakkan tabung baju uap, sekali tiap kena.
func _crack_steam_armor(action: BattleAction, results: Array[DamageCalculator.HitResult]) -> void:
	var element: String = RuneRules.get_spell_element(
		DataManager.read_optional_string(action.data, "anim_id"))
	for result: DamageCalculator.HitResult in results:
		var target: BattleUnit = result.target
		if result.is_heal or result.is_miss or target.steam_multiplier >= 1.0:
			continue
		var steam: Dictionary = MonsterRules.get_trait(
			DataManager.get_enemy(target.unit_id), "steam_armor")
		if element.is_empty() or DataManager.read_string(steam, "cracked_by", "") != element:
			continue
		target.steam_cracks += 1
		if not target.should_burst_steam():
			EventBus.battle_effect_triggered.emit("steam_cracked", {"target": target.display_name})


func _burst_steam_armor() -> void:
	for enemy: BattleUnit in _enemies:
		if not enemy.should_burst_steam():
			continue
		enemy.burst_steam()
		EventBus.battle_effect_triggered.emit("steam_burst", {"target": enemy.display_name})
		await get_tree().create_timer(action_delay_seconds).timeout


## Bos bersifat `last_order` memulai fase keduanya begitu HP-nya cukup rendah.
func _give_last_orders() -> void:
	for enemy: BattleUnit in _enemies:
		if not enemy.should_enrage():
			continue
		enemy.enrage()
		EventBus.battle_effect_triggered.emit("last_order", {"target": enemy.display_name})
		await get_tree().create_timer(action_delay_seconds).timeout


func _return_stolen_potch() -> void:
	for thief: BattleUnit in _stolen_potch.keys():
		if thief.is_alive() or thief.has_escaped:
			continue
		GameState.add_potch(_stolen_potch[thief])
		EventBus.battle_effect_triggered.emit(
			"potch_returned", {"target": thief.display_name, "amount": _stolen_potch[thief]})
		_stolen_potch.erase(thief)


## Berhasil: seluruh party berlari keluar dan pertarungan selesai. Gagal: giliran `actor` hangus.
func _perform_flee(actor: BattleUnit) -> void:
	var is_success: bool = rng.randf() < get_flee_chance()
	var threat: Vector3 = UniteCinematic.get_center(_get_living(_enemies))
	EventBus.battle_flee_attempted.emit(actor, is_success)
	if not is_success:
		await actor.play_failed_flee(threat)
		return
	_has_fled = true
	for member: BattleUnit in _get_living(_party):
		if member != actor:
			member.play_flee(threat)
	await actor.play_flee(threat)


## Resonansi Cakrawala: arena meredup, berkas cahaya menghubungkan anggota, semuanya melesat
## serempak dan memukul beruntun, lalu damage diterapkan sekaligus di pukulan penutup.
func _perform_unite(action: BattleAction) -> void:
	var members: Array[BattleUnit] = UniteSystem.get_members(action.data, _party)
	for member: BattleUnit in members:
		member.is_defending = false
		member.is_bound = false
		_waiting_units.erase(member)
	var targets: Array[BattleUnit] = _get_affected_units(action)
	var power_multiplier: float = DataManager.read_float(action.data, "power_multiplier", 1.0)
	var results: Array[DamageCalculator.HitResult] = []
	var total: int = 0
	for target: BattleUnit in targets:
		results.append(DamageCalculator.calculate_unite(members, power_multiplier, target, rng))
		total += results.back().amount
	EventBus.battle_unite_started.emit(action)

	await unite_cinematic.begin(members)
	for member: BattleUnit in members:
		member.play_resonance_charge()
	await unite_cinematic.link_members(members)
	await get_tree().create_timer(UNITE_CHARGE_SECONDS).timeout

	var focus: Vector3 = UniteCinematic.get_center(targets)
	unite_cinematic.follow_to(focus, UNITE_DASH_SECONDS)
	_surround(members, focus, UNITE_DASH_SECONDS)
	await get_tree().create_timer(UNITE_DASH_SECONDS).timeout
	var strike_count: int = await _strike_in_turns(members, results)

	unite_cinematic.cut_links()
	_surround(members, focus, UNITE_FINISH_SECONDS)
	await get_tree().create_timer(UNITE_FINISH_SECONDS).timeout
	for index: int in maxi(members.size(), targets.size()):
		members[index % members.size()].play_resonance_strike(
			targets[index % targets.size()], index < targets.size(), index % 2 == 1)
	for result: DamageCalculator.HitResult in results:
		result.target.apply_result(result, false)
	unite_cinematic.shake(UNITE_FINISH_SHAKE, UNITE_FINISH_SHAKE_SECONDS)
	unite_cinematic.show_total(focus, total, strike_count + 1)
	EventBus.battle_action_resolved.emit(action, results)
	await get_tree().create_timer(UNITE_TOTAL_SECONDS).timeout

	for member: BattleUnit in members:
		member.play_recovery()
	await unite_cinematic.end()


## Semua anggota melesat serempak ke sisi `center` yang menghadap mereka.
func _surround(members: Array[BattleUnit], center: Vector3, seconds: float) -> void:
	var origin: Vector3 = UniteCinematic.get_center(members)
	var side: Vector3 = origin - center
	var base_angle: float = atan2(side.z, side.x)
	for index: int in members.size():
		var spread: float = (index - (members.size() - 1) * 0.5) * PI / members.size()
		members[index].dash_to(center + _get_ring_point(base_angle + spread), seconds)


## Anggota bergantian memukul, tebasan diselingi sihir. Damage tiap target dibagi rata ke
## pukulan yang mengenainya. Mengembalikan jumlah pukulan.
func _strike_in_turns(
		members: Array[BattleUnit], results: Array[DamageCalculator.HitResult]) -> int:
	var strike_count: int = maxi(members.size() * UNITE_STRIKES_PER_MEMBER, results.size())
	for strike: int in strike_count:
		var result: DamageCalculator.HitResult = results[strike % results.size()]
		var member: BattleUnit = members[strike % members.size()]
		member.dash_to(
			result.target.global_position + _get_ring_point(strike * UNITE_STRIKE_ANGLE),
			UNITE_STRIKE_SECONDS * 0.5)
		await get_tree().create_timer(UNITE_STRIKE_SECONDS * 0.5).timeout
		member.play_resonance_strike(result.target, strike % 3 == 2, strike % 2 == 1)
		# Selisih pembagian masuk ke pukulan-pukulan awal.
		var hits_on_target: int = ceili(float(strike_count - strike % results.size()) / results.size())
		var hit_index: int = floori(float(strike) / results.size())
		result.target.flinch(
			floori(float(result.amount + hits_on_target - 1 - hit_index) / hits_on_target))
		unite_cinematic.shake(UNITE_STRIKE_SHAKE, UNITE_STRIKE_SECONDS)
		await get_tree().create_timer(UNITE_STRIKE_SECONDS * 0.5).timeout
	return strike_count


func _get_ring_point(angle: float) -> Vector3:
	return Vector3(cos(angle), 0.0, sin(angle)) * UNITE_RING_RADIUS


func _calculate_result(
		action: BattleAction, target: BattleUnit) -> DamageCalculator.HitResult:
	if action.type == BattleAction.Type.ATTACK:
		return DamageCalculator.calculate_attack(action.actor, target, rng)
	var effect_type: String = DataManager.read_string(action.data, "effect_type", "")
	if action.type == BattleAction.Type.SKILL:
		match effect_type:
			"harden":
				return null
			"mend":
				return DamageCalculator.create_heal(target, roundi(
					target.get_max_hp() * DataManager.read_float(action.data, "hp_ratio", 0.0)))
		return DamageCalculator.calculate_attack(
			action.actor, target, rng,
			DataManager.read_float(action.data, "power_multiplier", 1.0),
			(DataManager.read_float(action.data, "critical_bonus", 0.0)
				if action.data.has("critical_bonus") else 0.0))

	if action.type == BattleAction.Type.ITEM and effect_type == "heal":
		return DamageCalculator.create_heal(target, DataManager.read_int(action.data, "amount", 0))
	if action.type == BattleAction.Type.RUNE:
		var multiplier: float = DataManager.read_float(action.data, "power_multiplier", 1.0)
		match effect_type:
			"heal":
				return DamageCalculator.calculate_magic_heal(action.actor, multiplier, target)
			"magic_damage":
				return DamageCalculator.calculate_magic_damage(
					action.actor, multiplier,
					DataManager.read_float(action.data, "spell_power", 0.0), target, rng)
			"buff":
				# Tanpa damage atau pemulihan; efeknya dipasang `_apply_status()`.
				return null
			"revive":
				return DamageCalculator.create_revive(
					target, DataManager.read_float(action.data, "hp_ratio", 0.0))
	push_warning("TurnManager: effect_type '%s' tidak dikenal." % effect_type)
	return null


func _get_affected_units(action: BattleAction) -> Array[BattleUnit]:
	match action.get_target_type():
		"all_enemies":
			return _get_living(_get_opponents(action.actor))
		"all_allies":
			return _get_living(_get_allies(action.actor))
		"all_fallen":
			return get_fallen_allies(action.actor)
		"row_enemies":
			return _get_living(_get_opponents(action.actor)).filter(
				func(unit: BattleUnit) -> bool:
					return unit.is_front_row() == action.target.is_front_row())
	return [action.target]


## Baris belakang boleh menyerang seperti baris depan hanya bila baris depannya terisi dan semuanya
## sudah tumbang. Baris depan yang kosong sejak awal tidak dihitung.
func _can_attack_as_front(unit: BattleUnit) -> bool:
	if unit.is_front_row():
		return true
	var front: Array[BattleUnit] = _get_allies(unit).filter(
		func(ally: BattleUnit) -> bool: return ally.is_front_row())
	return not front.is_empty() and not _has_living(front)


## Baris efektif sebagai target: bila tidak ada yang berdiri di baris depan, baris belakang bisa
## dikenai, agar tidak ada formasi yang kebal serangan.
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
