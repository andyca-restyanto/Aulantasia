class_name BattleHUD
extends CanvasLayer
## Antarmuka pertarungan: menu perintah, daftar spell/item/unite, pemilihan target,
## status party, urutan giliran, dan pesan aksi.
##
## Aturan ditanyakan ke TurnManager; perintah pemain dikirim lewat
## `EventBus.battle_command_selected`. Semua teks berasal dari `data/json/battle_text.json`.

const STATUS_PANEL_SCENE: PackedScene = preload("res://scenes/ui/BattleStatusPanel.tscn")
## Tinggi penanda di atas kaki unit, dalam unit dunia.
const CURSOR_HEIGHT: float = 1.05
## Judul kelompok spell (nama Rune).
const HEADER_COLOR: Color = Color(0.98, 0.83, 0.5)
const HEADER_FONT_SIZE: int = 22

var _turn_manager: TurnManager
var _request: BattleRequest
var _actor: BattleUnit
## Unit yang sedang disorot saat memilih target.
var _highlighted_target: BattleUnit
## Dipanggil saat pemain menekan batal.
var _go_back: Callable

@onready var _message_label: Label = %MessageLabel
@onready var _turn_order_label: Label = %TurnOrderLabel
@onready var _command_panel: Control = %CommandPanel
@onready var _attack_button: Button = %AttackButton
@onready var _rune_button: Button = %RuneButton
@onready var _item_button: Button = %ItemButton
@onready var _defend_button: Button = %DefendButton
@onready var _unite_button: Button = %UniteButton
## Tetap tampil sendirian selama Auto Battle menyala, agar bisa dimatikan kapan saja.
@onready var _auto_button: Button = %AutoButton
@onready var _flee_button: Button = %FleeButton
@onready var _manual_buttons: Array[Button] = [
	_attack_button, _rune_button, _item_button, _defend_button, _unite_button, _flee_button]
@onready var _option_panel: Control = %OptionPanel
@onready var _options: VBoxContainer = %Options
@onready var _status_panels: HBoxContainer = %StatusPanels
@onready var _actor_cursor: Control = %ActorCursor
@onready var _target_cursor: Control = %TargetCursor


func _ready() -> void:
	_attack_button.text = _get_text("commands", "attack")
	_rune_button.text = _get_text("commands", "rune")
	_item_button.text = _get_text("commands", "item")
	_defend_button.text = _get_text("commands", "defend")
	_unite_button.text = _get_text("commands", "unite")
	_attack_button.pressed.connect(_on_attack_button_pressed)
	_rune_button.pressed.connect(_show_spells)
	_item_button.pressed.connect(_show_items)
	_defend_button.pressed.connect(_on_defend_button_pressed)
	_unite_button.pressed.connect(_show_unites)
	_auto_button.toggled.connect(_on_auto_button_toggled)
	_flee_button.pressed.connect(_on_flee_button_pressed)
	EventBus.battle_turn_started.connect(_on_event_bus_battle_turn_started)
	EventBus.battle_unite_started.connect(_on_event_bus_battle_unite_started)
	EventBus.battle_action_resolved.connect(_on_event_bus_battle_action_resolved)
	EventBus.battle_flee_attempted.connect(_on_event_bus_battle_flee_attempted)
	EventBus.battle_effect_triggered.connect(_on_event_bus_battle_effect_triggered)
	EventBus.battle_finished.connect(_on_event_bus_battle_finished)
	EventBus.character_leveled_up.connect(_on_event_bus_character_leveled_up)
	_message_label.text = ""
	_turn_order_label.text = ""
	_close_menus()


func _process(_delta: float) -> void:
	_place_cursor(_actor_cursor, _actor)
	_place_cursor(_target_cursor, _highlighted_target)


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed(&"ui_cancel"):
		return
	if _auto_button.button_pressed:
		get_viewport().set_input_as_handled()
		_auto_button.button_pressed = false
	elif _go_back.is_valid():
		get_viewport().set_input_as_handled()
		_go_back.call()


## Dipanggil BattleArena setelah semua unit siap, sebelum pertarungan dimulai.
func setup(
		turn_manager: TurnManager, party: Array[BattleUnit], request: BattleRequest) -> void:
	_turn_manager = turn_manager
	_request = request
	for unit: BattleUnit in party:
		var panel: BattleStatusPanel = STATUS_PANEL_SCENE.instantiate()
		_status_panels.add_child(panel)
		panel.setup(unit)


## Menambahkan EXP ke pesan kemenangan.
func show_experience_reward(amount: int) -> void:
	_message_label.text += " " + _get_text("messages", "exp_reward").format({"amount": amount})


## Menambahkan uang hadiah ke pesan kemenangan.
func show_potch_reward(amount: int) -> void:
	_message_label.text += " " + _get_text("messages", "potch_reward").format({"amount": amount})


## Menambahkan keterangan bonus jumlah musuh, bila ada.
func show_group_bonus(defeated_count: int) -> void:
	var bonus: float = MonsterRules.get_group_bonus(defeated_count)
	if bonus > 0.0:
		_message_label.text += " " + _get_text("messages", "group_bonus").format(
			{"count": defeated_count, "percent": roundi(bonus * 100.0)})


## Menambahkan nama item hadiah ke pesan kemenangan.
func show_reward(item_id: String, amount: int = 1) -> void:
	var key: String = "reward" if amount == 1 else "reward_many"
	_message_label.text += " " + _get_text("messages", key).format({
		"amount": amount,
		"name": DataManager.read_string(DataManager.get_item(item_id), "name", item_id)})


# --- Menu ---

func _show_commands() -> void:
	_go_back = Callable()
	_highlighted_target = null
	_option_panel.hide()
	_message_label.text = _get_text("messages", "choose_command").format(
		{"actor": _actor.display_name})

	# Tidak ada target berarti senjata S dipakai dari baris belakang.
	var can_attack: bool = not _turn_manager.get_attack_targets(_actor).is_empty()
	if not can_attack:
		_message_label.text += " " + _get_text("messages", "out_of_reach")
	_set_enabled(_attack_button, can_attack)
	_set_enabled(_rune_button, _actor.get_spells().any(_actor.can_cast))
	_set_enabled(_item_button, not GameState.get_battle_item_ids().is_empty())
	_set_enabled(_unite_button, not _turn_manager.get_available_unites(_actor).is_empty())
	if _turn_manager.can_flee():
		_flee_button.text = _get_text("labels", "flee_option").format(
			{"chance": roundi(_turn_manager.get_flee_chance() * 100.0)})
	_refresh_command_panel(true)
	if _attack_button.disabled:
		_defend_button.grab_focus()
	else:
		_attack_button.grab_focus()


## Spell dikelompokkan per Rune, urut slot. Semua spell selevel memakai jatah charge yang sama.
func _show_spells() -> void:
	_open_options(_show_commands)
	for rune_id: String in _actor.get_rune_ids():
		var rune: Dictionary = DataManager.get_rune(rune_id)
		var spells: Array = DataManager.read_array(rune, "spells")
		if spells.is_empty():
			continue
		_add_header(DataManager.read_string(rune, "name", rune_id))
		for spell: Dictionary in spells:
			_add_spell_option(spell)
	_focus_first_option()


func _add_spell_option(spell: Dictionary) -> void:
	var level: int = DataManager.read_int(spell, "spell_level", 1)
	var spell_name: String = DataManager.read_string(spell, "name", "")
	if _actor.get_locked_spells().has(spell):
		_add_option(_get_text("labels", "locked_spell_option").format({
			"level": level,
			"name": spell_name,
			"requirement": _describe_unlock_condition(
				DataManager.read_dict(spell, "unlock_condition")),
		}), false)
		return
	# Level karakter belum cukup untuk punya charge di spell level ini.
	if _actor.max_spell_charges[level - 1] <= 0:
		_add_option(_get_text("labels", "unopened_spell_option").format(
			{"level": level, "name": spell_name}), false)
		return
	_add_data_option(_get_text("labels", "spell_option").format({
		"level": level,
		"name": spell_name,
		"charges": _actor.spell_charges[level - 1],
		"max_charges": _actor.max_spell_charges[level - 1],
	}), BattleAction.Type.RUNE, spell, _show_spells, _actor.can_cast(spell))


func _add_header(text: String) -> void:
	var label: Label = Label.new()
	label.text = text
	label.add_theme_color_override("font_color", HEADER_COLOR)
	label.add_theme_font_size_override("font_size", HEADER_FONT_SIZE)
	_options.add_child(label)


func _show_items() -> void:
	_open_options(_show_commands)
	for item_id: String in GameState.get_battle_item_ids():
		var item: Dictionary = DataManager.get_item(item_id)
		var label: String = _get_text("labels", "item_option").format({
			"name": DataManager.read_string(item, "name", item_id),
			"count": GameState.get_item_count(item_id),
		})
		_add_data_option(label, BattleAction.Type.ITEM, item, _show_items)
	_focus_first_option()


func _show_unites() -> void:
	_open_options(_show_commands)
	for unite: Dictionary in _turn_manager.get_available_unites(_actor):
		_add_data_option(
			DataManager.read_string(unite, "name", ""), BattleAction.Type.UNITE, unite, _show_unites)
	_focus_first_option()


## Meminta target bila aksi membutuhkannya, atau langsung mengirim aksi.
func _choose_target(action: BattleAction, go_back: Callable) -> void:
	var targets: Array[BattleUnit] = _turn_manager.get_target_choices(action)
	if targets.is_empty():
		_submit(action)
		return
	_open_options(go_back)
	_message_label.text = _get_text("messages", "choose_target")
	for target: BattleUnit in targets:
		var button: Button = _add_option(target.display_name)
		button.focus_entered.connect(func() -> void: _highlighted_target = target)
		button.pressed.connect(func() -> void:
			action.target = target
			_submit(action))
	_focus_first_option()


func _submit(action: BattleAction) -> void:
	_close_menus()
	EventBus.battle_command_selected.emit(action)


func _close_menus() -> void:
	_go_back = Callable()
	_highlighted_target = null
	_option_panel.hide()
	_refresh_command_panel(false)


## Menampilkan seluruh perintah, atau hanya tombol Auto Battle bila sedang menyala.
func _refresh_command_panel(is_choosing: bool) -> void:
	var is_auto: bool = _auto_button.button_pressed
	for button: Button in _manual_buttons:
		button.visible = is_choosing
	# Di luar pertarungan acak, Kabur tidak ditawarkan sama sekali.
	_flee_button.visible = is_choosing and _turn_manager.can_flee()
	_auto_button.text = (
		_get_text("labels", "auto_on") if is_auto else _get_text("commands", "auto"))
	_command_panel.visible = is_choosing or is_auto
	if is_auto:
		_auto_button.grab_focus()


func _open_options(go_back: Callable) -> void:
	_go_back = go_back
	_highlighted_target = null
	_command_panel.hide()
	for option: Node in _options.get_children():
		# Bisa dipanggil dari sinyal tombol ini sendiri, jadi penghapusannya ditunda.
		_options.remove_child(option)
		option.queue_free()
	_option_panel.show()


func _add_option(label: String, is_enabled: bool = true) -> Button:
	var button: Button = Button.new()
	button.theme_type_variation = &"CompactButton"
	button.text = label
	button.alignment = HORIZONTAL_ALIGNMENT_LEFT
	_set_enabled(button, is_enabled)
	_options.add_child(button)
	# Mengarahkan mouse = menyorot, sama seperti memindahkan fokus dengan keyboard.
	if is_enabled:
		button.mouse_entered.connect(button.grab_focus)
	return button


## Opsi untuk spell, item, atau unite; deskripsinya tampil saat disorot.
func _add_data_option(
		label: String, type: BattleAction.Type, data: Dictionary,
		reopen: Callable, is_enabled: bool = true) -> void:
	var button: Button = _add_option(label, is_enabled)
	button.focus_entered.connect(func() -> void:
		_message_label.text = DataManager.read_optional_string(data, "description"))
	button.pressed.connect(func() -> void:
		_choose_target(BattleAction.create(type, _actor, data), reopen))


func _focus_first_option() -> void:
	for option: Node in _options.get_children():
		var button: Button = option as Button
		if button != null and not button.disabled:
			button.grab_focus()
			return


func _set_enabled(button: Button, is_enabled: bool) -> void:
	button.disabled = not is_enabled
	button.focus_mode = Control.FOCUS_ALL if is_enabled else Control.FOCUS_NONE


# --- Tampilan ---

func _place_cursor(cursor: Control, unit: BattleUnit) -> void:
	var camera: Camera3D = get_viewport().get_camera_3d()
	cursor.visible = unit != null and camera != null
	if cursor.visible:
		var screen_position: Vector2 = camera.unproject_position(
			unit.global_position + Vector3.UP * CURSOR_HEIGHT)
		cursor.position = screen_position - Vector2(cursor.size.x * 0.5, cursor.size.y)


func _get_text(section: String, key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("battle_text", section), key, key)


func _describe_unlock_condition(condition: Dictionary) -> String:
	var text: String = _get_text("unlock_conditions", DataManager.read_string(condition, "type", ""))
	if condition.has("required_count"):
		text = text.format({"count": DataManager.read_int(condition, "required_count", 0)})
	return text


func _describe_action(
		action: BattleAction, results: Array[DamageCalculator.HitResult]) -> String:
	# Kunci teks = nama tipe aksi dalam huruf kecil (ATTACK -> "attack").
	var type_name: String = BattleAction.Type.find_key(action.type)
	var parts: PackedStringArray = [_get_text("messages", type_name.to_lower()).format({
		"actor": action.actor.display_name,
		"name": DataManager.read_optional_string(action.data, "name"),
	})]
	for result: DamageCalculator.HitResult in results:
		if result.is_critical:
			parts.append(_get_text("messages", "critical"))
		var result_key: String = "damage"
		if result.is_miss:
			result_key = "miss"
		elif result.is_blocked:
			result_key = "block"
		elif result.is_heal:
			result_key = "heal"
		parts.append(_get_text("messages", result_key).format({
			"target": result.target.display_name, "amount": result.amount}))
		if not result.target.is_alive():
			parts.append(_get_text("messages", "defeated").format(
				{"target": result.target.display_name}))
	return " ".join(parts)


func _on_attack_button_pressed() -> void:
	_choose_target(BattleAction.create(BattleAction.Type.ATTACK, _actor), _show_commands)


func _on_defend_button_pressed() -> void:
	_submit(BattleAction.create(BattleAction.Type.DEFEND, _actor))


func _on_flee_button_pressed() -> void:
	_submit(BattleAction.create(BattleAction.Type.FLEE, _actor))


## Menyalakan hanya mungkin dari menu perintah, jadi giliran yang sedang dipilih langsung diambil alih.
func _on_auto_button_toggled(is_on: bool) -> void:
	if is_on:
		_submit(AutoBattleAI.choose_action(_turn_manager, _actor))
	else:
		_refresh_command_panel(false)


## Ditunda satu langkah: TurnManager baru menunggu perintah setelah sinyal gilirannya selesai.
func _submit_auto_action() -> void:
	if _auto_button.button_pressed:
		_submit(AutoBattleAI.choose_action(_turn_manager, _actor))
	else:
		_show_commands()


func _on_event_bus_battle_turn_started(unit: BattleUnit) -> void:
	_actor = unit
	var names: PackedStringArray = []
	for waiting_unit: BattleUnit in _turn_manager.get_turn_order():
		if waiting_unit.is_alive():
			names.append(waiting_unit.display_name)
	var parts: PackedStringArray = []
	if _request.turn_limit > 0 and _turn_manager.has_limit_reward():
		var limit_key: String = (
			"round_limit" if _turn_manager.is_limit_reward_available() else "round_limit_missed")
		parts.append(_get_text("labels", limit_key).format(
			{"round": _turn_manager.round_number, "limit": _request.turn_limit}))
	if _turn_manager.are_enemies_staggered():
		parts.append(_get_text("debuffs", _request.initial_enemy_debuff))
	parts.append(_get_text("labels", "turn_order").format({"names": " > ".join(names)}))
	_turn_order_label.text = "   |   ".join(parts)
	if unit.team != BattleUnit.Team.PARTY:
		return
	if _auto_button.button_pressed:
		_submit_auto_action.call_deferred()
	else:
		_show_commands()


func _on_event_bus_battle_unite_started(action: BattleAction) -> void:
	_message_label.text = _get_text("messages", "unite").format({
		"name": DataManager.read_string(action.data, "name", "")})


func _on_event_bus_battle_action_resolved(
		action: BattleAction, results: Array[DamageCalculator.HitResult]) -> void:
	_message_label.text = _describe_action(action, results)


func _on_event_bus_battle_flee_attempted(actor: BattleUnit, is_success: bool) -> void:
	_message_label.text = _get_text(
		"messages", "flee_success" if is_success else "flee_failed").format(
		{"actor": actor.display_name})


## Menyambung pesan aksi yang memicunya.
func _on_event_bus_battle_effect_triggered(message_key: String, values: Dictionary) -> void:
	_message_label.text += " " + _get_text("messages", message_key).format(values)


func _on_event_bus_battle_finished(is_victory: bool) -> void:
	_actor = null
	_auto_button.set_pressed_no_signal(false)
	_close_menus()
	_turn_order_label.text = ""
	if _turn_manager.has_fled():
		return
	_message_label.text = _get_text("messages", "victory" if is_victory else "defeat")


func _on_event_bus_character_leveled_up(character_id: String, level: int) -> void:
	_message_label.text += " " + _get_text("messages", "level_up").format({
		"level": level,
		"name": DataManager.read_string(
			DataManager.get_character(character_id), "name", character_id)})
