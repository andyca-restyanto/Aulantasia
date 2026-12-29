class_name WarBattleArena
extends Node3D
## War Battle: pertempuran antarpasukan di atas petak, bergiliran antara pemain dan musuh.
##
## Peta, pasukan, dan peristiwanya dibaca dari `war_battles.json`; kelas, skill, dan rumusnya dari
## `war_rules.json` (lihat WarRules). Pemain menang dengan bertahan `hold_turns` giliran, dan kalah
## bila pasukan komandan habis atau musuh menginjak mulut lorong (`is_goal`). Hasilnya dipancarkan
## lewat `EventBus.war_battle_finished`; yang kalah bisa mengulang dari awal.

## Yang sedang ditunggu dari pemain. BUSY = animasi, dialog, atau giliran musuh.
enum Phase { BUSY, SELECT, MOVE, ACTION, TARGET }

const UNIT_SCENE: PackedScene = preload("res://scenes/battle/WarUnit.tscn")
const PROJECTILE_SCENE: PackedScene = preload("res://scenes/battle/effects/WeaponProjectile.tscn")
const SLASH_SCENE: PackedScene = preload("res://scenes/battle/effects/SlashEffect.tscn")
const BURST_SCENE: PackedScene = preload("res://scenes/battle/effects/BurstEffect.tscn")
const HEAL_SCENE: PackedScene = preload("res://scenes/battle/effects/HealEffect.tscn")
const AURA_SCENE: PackedScene = preload("res://scenes/battle/effects/AuraEffect.tscn")

const MOVE_COLOR: Color = Color(0.25, 0.55, 1.0, 0.42)
const TARGET_COLOR: Color = Color(1.0, 0.2, 0.15, 0.46)
const SUPPORT_COLOR: Color = Color(0.25, 0.95, 0.45, 0.42)
## Jangkauan serang musuh yang sedang ditunjuk kursor.
const DANGER_COLOR: Color = Color(1.0, 0.5, 0.1, 0.34)
const GOAL_COLOR: Color = Color(1.0, 0.82, 0.3, 0.3)
const ENEMY_BANNER_COLOR: Color = Color(1.0, 0.45, 0.38)
const ALLY_BANNER_COLOR: Color = Color(0.6, 0.85, 1.0)
const VICTORY_COLOR: Color = Color(1.0, 0.86, 0.5)
## Pesan menang tampil cukup lama supaya lagu kemenangannya sampai ke puncak.
const VICTORY_SECONDS: float = 4.2
const BURNING_SUN_COLOR: Color = Color(1.0, 0.36, 0.14)
const TEXT_LIFT: Vector3 = Vector3(0.0, 1.7, 0.0)
const HIT_LIFT: Vector3 = Vector3(0.0, 0.6, 0.0)
const TEXT_SCALE: float = 1.5
const ACTION_PAUSE: float = 0.35
const CURSOR_ACTIONS: Dictionary[StringName, Vector2i] = {
	&"move_up": Vector2i.UP, &"move_down": Vector2i.DOWN,
	&"move_left": Vector2i.LEFT, &"move_right": Vector2i.RIGHT}

## Dipakai saat scene ini dijalankan sendirian (F6); di game diisi `setup()`.
@export var war_battle_id: String = "war_ch2_sylvanveil"

var turn: int = 0
var phase: Phase = Phase.BUSY

var _data: Dictionary = {}
var _hold_turns: int = 1
var _allies: Array[WarUnit] = []
var _enemies: Array[WarUnit] = []
## Musuh yang belum bergerak di giliran musuh.
var _waiting: Array[WarUnit] = []
## `true` bila pertempuran ini diulang: dialog pembuka dilewati.
var _is_retry: bool = false
var _is_over: bool = false
var _cursor: Vector2i = Vector2i.ZERO
var _selected: WarUnit
## Petak asal pasukan terpilih, untuk membatalkan gerakannya.
var _origin: Vector2i = Vector2i.ZERO
var _came_from: Dictionary[Vector2i, Vector2i] = {}
var _options: Array[Vector2i] = []
## Petak yang bisa diserang tiap musuh di giliran berikutnya, dihitung saat memilih pasukan.
var _danger: Dictionary[WarUnit, Array] = {}
## Skill yang sedang dibidik; kosong untuk serangan biasa.
var _aimed_skill: String = ""

@onready var _grid: WarGrid = %Grid
@onready var _units: Node3D = %Units
@onready var _cursor_mesh: Node3D = %Cursor
@onready var _hud: WarBattleHUD = %HUD
@onready var _camera: Camera3D = %Camera
@onready var _sun: DirectionalLight3D = %Sun
@onready var _landmark: Node3D = %Landmark
@onready var _burnt_landmark: Node3D = %BurntLandmark


func setup(new_war_battle_id: String, is_retry: bool) -> void:
	war_battle_id = new_war_battle_id
	_is_retry = is_retry


func _ready() -> void:
	_data = DataManager.get_entry("war_battles", war_battle_id)
	_hold_turns = maxi(1, DataManager.read_int(_data, "hold_turns", 1))
	_hud.action_chosen.connect(_on_hud_action_chosen)
	_hud.set_battle_texts(DataManager.read_dict(_data, "texts") if _data.has("texts") else {})
	_grid.build(DataManager.read_array(_data, "map"))
	_grid.add_markers(_grid.get_goals(), GOAL_COLOR)
	_landmark.show()
	_burnt_landmark.hide()
	_spawn_party()
	_spawn_units(DataManager.read_array(_data, "allies"), WarUnit.Team.ALLY)
	_spawn_units(DataManager.read_array(_data, "enemies"), WarUnit.Team.ENEMY)
	_move_cursor(_allies[0].cell)
	_hud.show_turn(1, _hold_turns, _get_evacuated(1))
	EventBus.war_battle_started.emit(war_battle_id)
	if not _is_retry:
		await _play_dialogue(DataManager.read_optional_string(_data, "intro_dialogue"))
	await _ask_unit_setup()
	_begin_ally_phase()


func _unhandled_input(event: InputEvent) -> void:
	if phase == Phase.BUSY:
		return
	if event.is_action_pressed(&"cancel") or _is_mouse_press(event, MOUSE_BUTTON_RIGHT):
		get_viewport().set_input_as_handled()
		cancel()
		return
	# Selama memilih tindakan, tombol di HUD yang menerima masukan lainnya.
	if phase == Phase.ACTION:
		return
	var motion: InputEventMouseMotion = event as InputEventMouseMotion
	if motion != null:
		_point_cursor(motion.position)
		return
	if event.is_action_pressed(&"interact"):
		get_viewport().set_input_as_handled()
		confirm()
		return
	if _is_mouse_press(event, MOUSE_BUTTON_LEFT):
		get_viewport().set_input_as_handled()
		if _point_cursor((event as InputEventMouseButton).position):
			confirm()
		return
	for action: StringName in CURSOR_ACTIONS:
		if event.is_action_pressed(action, true):
			get_viewport().set_input_as_handled()
			_move_cursor(_cursor + CURSOR_ACTIONS[action])
			return


func get_allies() -> Array[WarUnit]:
	return _allies


func get_enemies() -> Array[WarUnit]:
	return _enemies


func get_unit_at(cell: Vector2i) -> WarUnit:
	for unit: WarUnit in _allies + _enemies:
		if unit.cell == cell:
			return unit
	return null


# --- Perintah pemain ---

## Konfirmasi di petak kursor.
func confirm() -> void:
	match phase:
		Phase.SELECT:
			var unit: WarUnit = get_unit_at(_cursor)
			if unit == null:
				_ask_end_turn()
			elif unit.side == WarUnit.Team.ALLY and not unit.has_acted:
				_select(unit)
		Phase.MOVE:
			if _options.has(_cursor):
				_move_selected(_cursor)
		Phase.TARGET:
			if _options.has(_cursor):
				_use_on(_cursor)


func cancel() -> void:
	match phase:
		Phase.MOVE:
			_return_to_select()
		Phase.ACTION:
			_hud.hide_actions()
			_selected.cell = _origin
			_selected.position = _grid.get_world(_origin)
			_select(_selected)
		Phase.TARGET:
			_open_actions()


func _select(unit: WarUnit) -> void:
	_selected = unit
	_origin = unit.cell
	_came_from = {}
	_options = _get_reachable(unit, _came_from)
	var threatened: Array[Vector2i] = []
	for enemy: WarUnit in _enemies:
		if _options.any(
				func(cell: Vector2i) -> bool:
					return WarRules.is_in_range(
						WarRules.get_distance(cell, enemy.cell), unit.attack_range)):
			threatened.append(enemy.cell)
	_grid.clear_highlights()
	_grid.show_highlights(_options, MOVE_COLOR)
	_grid.show_highlights(threatened, TARGET_COLOR)
	_danger.clear()
	for enemy: WarUnit in _enemies:
		_danger[enemy] = _get_danger_cells(enemy)
	phase = Phase.MOVE
	_hud.set_end_turn_enabled(false)
	_hud.set_hint("hint_move")
	_move_cursor(unit.cell)


func _move_selected(target: Vector2i) -> void:
	phase = Phase.BUSY
	_grid.clear_highlights()
	await _walk(_selected, target, _came_from)
	_open_actions()


func _open_actions() -> void:
	_grid.clear_highlights()
	phase = Phase.ACTION
	_move_cursor(_selected.cell)
	var entries: Dictionary[String, String] = {"attack": _hud.get_text("attack")}
	var disabled: Array[String] = []
	if _get_attack_cells(_selected).is_empty():
		disabled.append("attack")
	if not _selected.skill_key.is_empty():
		entries["skill"] = _hud.get_text("skill").format({
			"name": DataManager.read_string(WarRules.get_skill(_selected.skill_key), "name", ""),
			"uses": _selected.skill_uses})
		if _selected.skill_uses <= 0 or _get_skill_cells(_selected).is_empty():
			disabled.append("skill")
	entries["wait"] = _hud.get_text("wait")
	entries["back"] = _hud.get_text("back")
	_hud.set_hint("hint_action")
	_hud.show_actions(entries, disabled)


func _aim(skill_key: String) -> void:
	_aimed_skill = skill_key
	_hud.hide_actions()
	var is_support: bool = false
	if skill_key.is_empty():
		_options = _get_attack_cells(_selected)
	else:
		_options = _get_skill_cells(_selected)
		is_support = _is_support(WarRules.get_skill(skill_key))
	_grid.show_highlights(_options, SUPPORT_COLOR if is_support else TARGET_COLOR)
	phase = Phase.TARGET
	_hud.set_hint("hint_target_ally" if is_support else "hint_target")
	_move_cursor(_options[0])


func _use_on(cell: Vector2i) -> void:
	phase = Phase.BUSY
	_grid.clear_highlights()
	var unit: WarUnit = _selected
	if _aimed_skill.is_empty():
		await _attack(unit, get_unit_at(cell))
	else:
		await _use_skill(unit, cell)
	await _finish_unit(unit)


## `unit` bisa sudah dihapus karena serangan balasan, jadi parameternya tidak bertipe WarUnit.
func _finish_unit(unit: Variant) -> void:
	phase = Phase.BUSY
	if is_instance_valid(unit):
		unit.has_acted = true
	_selected = null
	if await _check_defeat():
		return
	if _enemies.is_empty() or _allies.all(func(ally: WarUnit) -> bool: return ally.has_acted):
		_begin_enemy_phase()
		return
	_return_to_select()


func _return_to_select() -> void:
	_grid.clear_highlights()
	_selected = null
	phase = Phase.SELECT
	_hud.set_end_turn_enabled(true)
	_hud.set_hint("hint_select")
	_move_cursor(_cursor)


func _ask_end_turn() -> void:
	phase = Phase.BUSY
	var idle: int = _allies.filter(
		func(ally: WarUnit) -> bool: return not ally.has_acted).size()
	if await _hud.ask(_hud.get_text("end_question").format({"count": idle}), "yes", "no"):
		_begin_enemy_phase()
	else:
		_return_to_select()


func _on_hud_action_chosen(action_key: String) -> void:
	if action_key == "end_turn":
		if phase == Phase.SELECT:
			_ask_end_turn()
		return
	if phase != Phase.ACTION:
		return
	match action_key:
		"attack":
			_aim("")
		"skill":
			_aim(_selected.skill_key)
		"wait":
			_hud.hide_actions()
			_selected.is_bracing = true
			_show_text(_selected, _hud.get_text("guarding"), WarUnit.TEAM_COLORS[WarUnit.Team.ALLY])
			_finish_unit(_selected)
		"back":
			cancel()


# --- Giliran ---

func _begin_ally_phase() -> void:
	turn += 1
	if turn > _hold_turns:
		_win()
		return
	phase = Phase.BUSY
	_hud.show_turn(turn, _hold_turns, _get_evacuated(turn))
	await _run_events()
	# Semua musuh sudah habis dan tidak ada bala bantuan lagi.
	if _enemies.is_empty() and not _has_later_events():
		_win()
		return
	await _start_side(_allies)
	if await _check_defeat():
		return
	if _enemies.is_empty():
		_begin_ally_phase()
		return
	await _hud.play_banner("phase_ally", ALLY_BANNER_COLOR)
	_cursor = _allies[0].cell
	_return_to_select()


func _begin_enemy_phase() -> void:
	phase = Phase.BUSY
	_grid.clear_highlights()
	_hud.set_end_turn_enabled(false)
	_hud.set_hint("hint_enemy")
	for ally: WarUnit in _allies:
		ally.has_acted = false
	await _start_side(_enemies)
	if not _enemies.is_empty():
		await _hud.play_banner("phase_enemy", ENEMY_BANNER_COLOR)
	# `_hurt()` ikut mengurangi daftar ini saat ada pasukan yang habis karena serangan balasan.
	_waiting = _enemies.duplicate()
	while not _waiting.is_empty():
		var plan: WarAI.Plan = WarAI.choose(_waiting, _enemies, _allies, _grid)
		_waiting.erase(plan.unit)
		_move_cursor(plan.unit.cell)
		await _walk(plan.unit, plan.cell, plan.came_from)
		if plan.uses_skill:
			await _use_skill(plan.unit, plan.skill_cell)
		elif plan.target != null:
			await _attack(plan.unit, plan.target)
		if await _check_defeat():
			return
	_begin_ally_phase()


## Perlindungan sekali giliran berakhir, dan yang berdiri di api kehilangan pasukan.
func _start_side(units: Array[WarUnit]) -> void:
	for unit: WarUnit in units.duplicate():
		unit.is_guarding = false
		unit.is_bracing = false
		var burn: int = _grid.get_burn(unit.cell)
		if burn <= 0:
			continue
		BattleEffect.spawn(
			BURST_SCENE, self, unit.position + HIT_LIFT,
			BattleEffect.get_color("element_colors", "Fire"))
		await _hurt(unit, burn)
		await _pause(ACTION_PAUSE)


func _run_events() -> void:
	for event: Dictionary in DataManager.read_array(_data, "events"):
		if DataManager.read_int(event, "turn", 0) != turn:
			continue
		for step: Dictionary in DataManager.read_array(event, "steps"):
			await _run_step(step)


func _run_step(step: Dictionary) -> void:
	match DataManager.read_string(step, "type", ""):
		"dialogue":
			await _play_dialogue(DataManager.read_string(step, "dialogue_id", ""))
		"spawn":
			# `"side": "ally"` mendatangkan bala bantuan untuk pemain.
			var is_ally: bool = step.get("side") == "ally"
			_spawn_units(
				DataManager.read_array(step, "units"),
				WarUnit.Team.ALLY if is_ally else WarUnit.Team.ENEMY)
			await _pause(ACTION_PAUSE)
		"surrender":
			await _surrender(DataManager.read_float(step, "ratio", 0.5))
		"ignite":
			for value: Variant in DataManager.read_array(step, "cells"):
				_grid.ignite(_read_cell(value))
				await _pause(0.06)
		"burn_landmark":
			_landmark.hide()
			_burnt_landmark.show()
			var tween: Tween = create_tween()
			tween.tween_property(_sun, "light_color", BURNING_SUN_COLOR, 1.0)
			await tween.finished


## Sebagian musuh (`ratio`, yang paling belakang dulu) meletakkan senjata dan meninggalkan petak.
func _surrender(ratio: float) -> void:
	var leaving: Array[WarUnit] = _enemies.duplicate()
	leaving.sort_custom(func(a: WarUnit, b: WarUnit) -> bool: return a.cell.y > b.cell.y)
	leaving.resize(ceili(leaving.size() * ratio))
	for unit: WarUnit in leaving:
		_enemies.erase(unit)
		_show_text(unit, _hud.get_text("surrendered"), WarUnit.TEAM_COLORS[WarUnit.Team.ALLY])
		unit.play_surrender()
		await _pause(0.18)
	await _pause(ACTION_PAUSE)


func _has_later_events() -> bool:
	return DataManager.read_array(_data, "events").any(
		func(event: Dictionary) -> bool: return DataManager.read_int(event, "turn", 0) > turn)


func _get_evacuated(for_turn: int) -> int:
	var counts: Array = DataManager.read_array(_data, "evacuated_by_turn")
	return int(counts[mini(for_turn, counts.size()) - 1]) if not counts.is_empty() else 0


# --- Akhir pertempuran ---

func _win() -> void:
	_end()
	GameState.set_flag(DataManager.read_string(_data, "victory_flag", ""), true)
	var potch: int = DataManager.read_int(_data, "reward_potch", 0)
	GameState.add_potch(potch)
	EventBus.war_battle_won.emit(war_battle_id)
	await _hud.play_banner(
		"victory", VICTORY_COLOR, _hud.get_text("victory_reward").format({"potch": potch}),
		VICTORY_SECONDS)
	EventBus.war_battle_finished.emit(true)


## `true` bila pertempuran berakhir kalah; layar pilihannya dibuka di sini.
func _check_defeat() -> bool:
	if _is_over:
		return true
	var reason: String = ""
	if not _allies.any(func(ally: WarUnit) -> bool: return ally.is_commander):
		reason = "defeat_commander"
	elif _enemies.any(func(enemy: WarUnit) -> bool: return _grid.is_goal(enemy.cell)):
		reason = "defeat_goal"
	if reason.is_empty():
		return false
	_end()
	await _hud.play_banner("defeat", ENEMY_BANNER_COLOR)
	# Mengulang ada di tombol batal, yang mendapat fokus awal.
	if await _hud.ask(_hud.get_text(reason), "return_to_title", "retry"):
		EventBus.war_battle_finished.emit(false)
	else:
		EventBus.war_battle_retry_requested.emit()
	return true


func _end() -> void:
	_is_over = true
	phase = Phase.BUSY
	_grid.clear_highlights()
	_hud.set_end_turn_enabled(false)
	_hud.hide_actions()


# --- Aksi pasukan ---

func _walk(unit: WarUnit, target: Vector2i, came_from: Dictionary[Vector2i, Vector2i]) -> void:
	var path: Array[Vector3] = _grid.get_path_points(came_from, unit.cell, target)
	unit.cell = target
	if not path.is_empty():
		await unit.walk(path)


func _attack(attacker: WarUnit, defender: WarUnit) -> void:
	var can_counter: bool = _can_counter(attacker, defender)
	defender.face(attacker.cell - defender.cell)
	await attacker.strike(defender, PROJECTILE_SCENE, SLASH_SCENE)
	var is_standing: bool = await _hurt(defender, WarRules.roll_damage(
		WarRules.estimate_damage(
			attacker, defender, _grid.get_defense(defender.cell), 1.0, -1,
			WarRules.count_flankers(attacker, defender, _get_side(attacker)))))
	await _pause(ACTION_PAUSE)
	if not is_standing or not can_counter:
		return
	await defender.strike(attacker, PROJECTILE_SCENE, SLASH_SCENE)
	await _hurt(attacker, WarRules.roll_damage(_estimate_counter(attacker, defender, 0)))
	await _pause(ACTION_PAUSE)


func _can_counter(attacker: WarUnit, defender: WarUnit) -> bool:
	return WarRules.is_in_range(
		WarRules.get_distance(attacker.cell, defender.cell), defender.attack_range)


## `losses` = pasukan yang diperkirakan hilang dari `defender` sebelum ia membalas.
func _estimate_counter(attacker: WarUnit, defender: WarUnit, losses: int) -> int:
	return WarRules.estimate_damage(
		defender, attacker, _grid.get_defense(attacker.cell),
		WarRules.get_constant("counter_multiplier"), defender.troops - losses)


func _use_skill(unit: WarUnit, cell: Vector2i) -> void:
	var skill: Dictionary = WarRules.get_skill(unit.skill_key)
	var color: Color = DataManager.read_color(skill, "color", Color.WHITE)
	var targets: Array[WarUnit] = _get_skill_targets(unit, skill, cell)
	unit.skill_uses -= 1
	unit.face(cell - unit.cell)
	BattleEffect.spawn(AURA_SCENE, self, unit.position, color)
	_show_text(unit, DataManager.read_string(skill, "name", ""), color)
	await _pause(0.6)
	for target: WarUnit in targets:
		await _apply_skill(unit, target, skill, color)
	await _pause(ACTION_PAUSE)


func _apply_skill(unit: WarUnit, target: WarUnit, skill: Dictionary, color: Color) -> void:
	# Rune Khusus (menu Atur Unit) memperkuat damage dan pemulihan skill.
	var power: float = DataManager.read_float(skill, "power", 0.0) * (1.0 + unit.skill_power_bonus)
	match DataManager.read_string(skill, "effect", ""):
		"damage":
			BattleEffect.spawn(BURST_SCENE, self, target.position + HIT_LIFT, color)
			await _hurt(target, WarRules.roll_damage(WarRules.estimate_damage(
				unit, target, _grid.get_defense(target.cell), power)))
		"heal":
			var healed: int = mini(int(power), target.max_troops - target.troops)
			BattleEffect.spawn(HEAL_SCENE, self, target.position, color)
			target.change_troops(healed)
			_show_text(target, "+%d" % healed, BattleEffect.get_color("text_colors", "heal"))
		"guard":
			target.is_guarding = true
			BattleEffect.spawn(AURA_SCENE, self, target.position, color)
			_show_text(target, _hud.get_text("guarding"), color)
		"rally":
			target.has_acted = false
			BattleEffect.spawn(AURA_SCENE, self, target.position, color)
			_show_text(target, _hud.get_text("rally"), color)
	await _pause(ACTION_PAUSE)


## `false` bila pasukannya habis; node-nya sudah dihapus saat fungsi ini selesai.
func _hurt(unit: WarUnit, damage: int) -> bool:
	unit.change_troops(-damage)
	_show_text(unit, str(damage), BattleEffect.get_color("text_colors", "damage"))
	if unit.is_alive():
		return true
	_allies.erase(unit)
	_enemies.erase(unit)
	_waiting.erase(unit)
	_show_text(
		unit, _hud.get_text("defeated").format({"name": unit.display_name}),
		WarUnit.TEAM_COLORS[unit.side])
	await unit.play_defeat()
	return false


func _show_text(unit: WarUnit, text: String, color: Color) -> void:
	# Pesan panjang dikecilkan supaya tidak menutupi pasukan di sebelahnya.
	var size_scale: float = TEXT_SCALE if text.length() <= 4 else TEXT_SCALE * 0.6
	FloatingText.spawn(self, unit.position + TEXT_LIFT, text, color, size_scale, 0.3)


# --- Jangkauan ---

func _get_side(unit: WarUnit) -> Array[WarUnit]:
	return _allies if unit.side == WarUnit.Team.ALLY else _enemies


## Semua petak yang bisa diserang `enemy` setelah bergerak, termasuk dengan skillnya.
func _get_danger_cells(enemy: WarUnit) -> Array[Vector2i]:
	var blocked: Array[Vector2i] = []
	for ally: WarUnit in _allies:
		# Pasukan yang sedang dipilih akan pindah, jadi petaknya dianggap kosong.
		if ally != _selected:
			blocked.append(ally.cell)
	var limits: Vector2i = enemy.attack_range
	if not enemy.skill_key.is_empty() and enemy.skill_uses > 0:
		var skill_limits: Vector2i = WarRules.read_range(WarRules.get_skill(enemy.skill_key))
		limits = Vector2i(mini(limits.x, skill_limits.x), maxi(limits.y, skill_limits.y))
	var cells: Dictionary[Vector2i, bool] = {}
	for start: Vector2i in _grid.get_costs([enemy.cell], enemy.move, blocked):
		for y: int in range(-limits.y, limits.y + 1):
			for x: int in range(-limits.y, limits.y + 1):
				var cell: Vector2i = start + Vector2i(x, y)
				if (
						not cells.has(cell) and WarRules.is_in_range(absi(x) + absi(y), limits)
						and _grid.is_walkable(cell)):
					cells[cell] = true
	return cells.keys()


func _get_reachable(unit: WarUnit, came_from: Dictionary[Vector2i, Vector2i]) -> Array[Vector2i]:
	var blocked: Array[Vector2i] = []
	for enemy: WarUnit in _enemies:
		blocked.append(enemy.cell)
	var cells: Array[Vector2i] = []
	for cell: Vector2i in _grid.get_costs([unit.cell], unit.move, blocked, came_from):
		var other: WarUnit = get_unit_at(cell)
		if other == null or other == unit:
			cells.append(cell)
	return cells


func _get_attack_cells(unit: WarUnit) -> Array[Vector2i]:
	var cells: Array[Vector2i] = []
	for enemy: WarUnit in _enemies:
		if WarRules.is_in_range(WarRules.get_distance(unit.cell, enemy.cell), unit.attack_range):
			cells.append(enemy.cell)
	return cells


## Petak yang bisa dibidik skill `unit` dan mengenai paling sedikit satu sasaran; yang mengenai
## paling banyak ada di depan.
func _get_skill_cells(unit: WarUnit) -> Array[Vector2i]:
	var skill: Dictionary = WarRules.get_skill(unit.skill_key)
	var limits: Vector2i = WarRules.read_range(skill)
	var counts: Dictionary[Vector2i, int] = {}
	for y: int in range(unit.cell.y - limits.y, unit.cell.y + limits.y + 1):
		for x: int in range(unit.cell.x - limits.y, unit.cell.x + limits.y + 1):
			var cell: Vector2i = Vector2i(x, y)
			if not _grid.is_walkable(cell):
				continue
			if not WarRules.is_in_range(WarRules.get_distance(unit.cell, cell), limits):
				continue
			var count: int = _get_skill_targets(unit, skill, cell).size()
			if count > 0:
				counts[cell] = count
	var cells: Array[Vector2i] = counts.keys()
	cells.sort_custom(func(a: Vector2i, b: Vector2i) -> bool: return counts[a] > counts[b])
	return cells


func _get_skill_targets(unit: WarUnit, skill: Dictionary, cell: Vector2i) -> Array[WarUnit]:
	var radius: int = DataManager.read_int(skill, "radius", 0)
	var effect: String = DataManager.read_string(skill, "effect", "")
	var is_player: bool = unit.side == WarUnit.Team.ALLY
	return (_allies if _is_support(skill) == is_player else _enemies).filter(
		func(target: WarUnit) -> bool:
			if WarRules.get_distance(target.cell, cell) > radius:
				return false
			match effect:
				"heal":
					return target.troops < target.max_troops
				"rally":
					return target != unit and target.has_acted
			return true)


func _is_support(skill: Dictionary) -> bool:
	return DataManager.read_string(skill, "target", "") == "ally"


# --- Kursor ---

func _move_cursor(cell: Vector2i) -> void:
	if not _grid.is_inside(cell):
		return
	_cursor = cell
	_cursor_mesh.position = _grid.get_world(cell)
	var unit: WarUnit = get_unit_at(cell)
	if phase == Phase.SELECT:
		_grid.clear_highlights()
		if unit != null and unit.side == WarUnit.Team.ENEMY:
			_grid.show_highlights(_get_danger_cells(unit), DANGER_COLOR)
	_hud.show_cell(unit, _grid.get_terrain(cell), _get_forecast(cell, unit), _get_threat(cell))


## Ancaman bila pasukan terpilih berhenti di `cell`: berapa musuh yang bisa menyerangnya di giliran
## berikutnya dan perkiraan damage semuanya. Kosong di luar pemilihan petak.
func _get_threat(cell: Vector2i) -> String:
	if phase != Phase.MOVE or not _options.has(cell):
		return ""
	var count: int = 0
	var damage: int = 0
	for enemy: WarUnit in _danger:
		if _danger[enemy].has(cell):
			damage += WarRules.estimate_damage(enemy, _selected, _grid.get_defense(cell))
			count += 1
	return _hud.get_text("threat" if count > 0 else "threat_none").format(
		{"count": count, "damage": damage})


## Perkiraan hasil selama membidik; kosong di luar itu.
func _get_forecast(cell: Vector2i, target: WarUnit) -> String:
	if phase != Phase.TARGET or target == null or not _options.has(cell):
		return ""
	var power: float = 1.0
	if not _aimed_skill.is_empty():
		var skill: Dictionary = WarRules.get_skill(_aimed_skill)
		power = DataManager.read_float(skill, "power", 0.0)
		match DataManager.read_string(skill, "effect", ""):
			"heal":
				return _hud.get_text("forecast_heal").format(
					{"amount": mini(int(power), target.max_troops - target.troops)})
			"guard", "rally":
				return ""
	var flankers: int = 0
	if _aimed_skill.is_empty():
		flankers = WarRules.count_flankers(_selected, target, _allies)
	else:
		power *= 1.0 + _selected.skill_power_bonus
	var damage: int = WarRules.estimate_damage(
		_selected, target, _grid.get_defense(target.cell), power, -1, flankers)
	var counter: String = _hud.get_text("no_counter")
	if _aimed_skill.is_empty() and damage < target.troops and _can_counter(_selected, target):
		counter = str(_estimate_counter(_selected, target, damage))
	var text: String = _hud.get_text("forecast").format({"damage": damage, "counter": counter})
	var matchup: String = _hud.describe_matchup(
		WarRules.get_class_multiplier(_selected.class_key, target.class_key))
	if not matchup.is_empty():
		text += "\n" + matchup
	if flankers > 0:
		text += "\n" + _hud.get_text("forecast_flank").format(
			{"percent": roundi((WarRules.get_flank_multiplier(flankers) - 1.0) * 100.0)})
	return text


## `false` bila `screen_position` di luar papan.
func _point_cursor(screen_position: Vector2) -> bool:
	var hit: Variant = Plane(Vector3.UP).intersects_ray(
		_camera.project_ray_origin(screen_position), _camera.project_ray_normal(screen_position))
	if hit == null:
		return false
	var cell: Vector2i = _grid.get_cell(hit)
	if not _grid.is_inside(cell):
		return false
	if cell != _cursor:
		_move_cursor(cell)
	return true


func _is_mouse_press(event: InputEvent, button: MouseButton) -> bool:
	var mouse: InputEventMouseButton = event as InputEventMouseButton
	return mouse != null and mouse.pressed and mouse.button_index == button


# --- Penempatan ---

## Pasukan party aktif lalu cadangan, dilengkapi `fallback_units` bila kurang dari `party_limit`.
## Anggota yang menunggu di bar markas atau sudah punya pasukan sendiri di `allies` tidak ikut.
func _spawn_party() -> void:
	var taken: Array[String] = []
	for entry: Dictionary in DataManager.read_array(_data, "allies"):
		taken.append(DataManager.read_string(entry, "unit", ""))
	var members: Array[String] = [GameState.get_protagonist_id()]
	for member_id: String in GameState.active_party + GameState.reserve_party:
		if (
				WarRules.has_unit(member_id) and not members.has(member_id)
				and not taken.has(member_id) and not GameState.is_awaiting_hq_bar(member_id)):
			members.append(member_id)
	for fallback: String in DataManager.read_array(_data, "fallback_units"):
		members.append(fallback)
	var cells: Array = DataManager.read_array(_data, "party_cells")
	var count: int = mini(DataManager.read_int(_data, "party_limit", 1), cells.size())
	for index: int in mini(count, members.size()):
		_spawn_unit(members[index], WarUnit.Team.ALLY, _read_cell(cells[index]))


func _spawn_units(entries: Array, side: WarUnit.Team) -> void:
	for entry: Dictionary in entries:
		_spawn_unit(DataManager.read_string(entry, "unit", ""), side, _read_cell(entry.get("cell")))


## Petak yang sudah terisi diganti petak kosong terdekat.
func _spawn_unit(unit_key: String, side: WarUnit.Team, wanted: Vector2i) -> void:
	for cell: Vector2i in _grid.get_costs([wanted], WarGrid.BLOCKED, []):
		if get_unit_at(cell) != null:
			continue
		var unit: WarUnit = UNIT_SCENE.instantiate()
		_units.add_child(unit)
		unit.setup(unit_key, side, cell)
		if side == WarUnit.Team.ENEMY and _data.has("enemy_strength"):
			unit.apply_strength(DataManager.read_dict(_data, "enemy_strength"))
		unit.position = _grid.get_world(cell)
		(_allies if side == WarUnit.Team.ALLY else _enemies).append(unit)
		return


## Menu Atur Unit, terbuka sendiri tepat sebelum giliran pertama. Pasukan yang dipimpin karakter
## rekrutan bisa diberi pendukung (`WarRules.is_setup_editable()`); pasukan sekutu lain hanya tampil.
## Pilihan sebelumnya untuk pertempuran ini (`GameState.get_war_supports()`) dipakai lagi, juga saat
## mengulang.
func _ask_unit_setup() -> void:
	var banner: Dictionary = WarRules.get_banner()
	if not banner.is_empty():
		for unit: WarUnit in _allies:
			unit.apply_banner(banner)
	var units: Array[WarUnit] = []
	var has_editable: bool = false
	for unit: WarUnit in _allies:
		if WarRules.has_unit(unit.unit_key):
			units.append(unit)
			has_editable = has_editable or WarRules.is_setup_editable(unit)
	if not has_editable or WarRules.get_support_slots() == 0:
		return
	var chosen: Dictionary[String, Array] = await _hud.ask_unit_setup(
		units, _get_support_candidates(), GameState.get_war_supports(war_battle_id))
	GameState.set_war_supports(war_battle_id, chosen)
	for unit: WarUnit in units:
		if chosen.has(unit.unit_key) and WarRules.is_setup_editable(unit):
			var supports: Array[String] = []
			supports.assign(chosen[unit.unit_key])
			unit.apply_supports(supports)


## Karakter yang bisa jadi pendukung: sudah direkrut (bukan Guest, tidak sedang dipinjam cerita),
## punya efek di `setup.supports`, dan tidak sedang memimpin pasukan sendiri di pertempuran ini.
func _get_support_candidates() -> Array[String]:
	var leaders: Array[String] = []
	for unit: WarUnit in _allies:
		leaders.append(unit.unit_key)
	var candidates: Array[String] = []
	for character_id: String in GameState.get_recruited_ids():
		if (
				WarRules.has_support(character_id) and not leaders.has(character_id)
				and not GameState.is_guest(character_id) and not GameState.is_absent(character_id)):
			candidates.append(character_id)
	return candidates


func _read_cell(value: Variant) -> Vector2i:
	var pair: Array = value if value is Array else []
	return Vector2i(int(pair[0]), int(pair[1])) if pair.size() == 2 else Vector2i.ZERO


func _play_dialogue(dialogue_id: String) -> void:
	if not DataManager.has_entry("dialogue", dialogue_id):
		return
	EventBus.dialogue_requested.emit(dialogue_id)
	await EventBus.dialogue_finished


func _pause(seconds: float) -> void:
	await get_tree().create_timer(seconds, false).timeout
