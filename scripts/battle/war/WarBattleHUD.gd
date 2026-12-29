class_name WarBattleHUD
extends CanvasLayer
## HUD War Battle: giliran dan tujuan, keterangan pasukan, menu tindakan, perkiraan serangan,
## petunjuk, serta spanduk giliran. Semua teks dari `war` di `menu_text.json`.

signal action_chosen(action_key: String)

const BANNER_SECONDS: float = 0.9

var _battle_texts: Dictionary = {}

@onready var _turn_label: Label = %TurnLabel
@onready var _objective_label: Label = %ObjectiveLabel
@onready var _evacuated_label: Label = %EvacuatedLabel
@onready var _end_turn_button: Button = %EndTurnButton
@onready var _unit_panel: Control = %UnitPanel
@onready var _unit_icon: TextureRect = %UnitIcon
@onready var _unit_name: Label = %UnitName
@onready var _unit_bar: ProgressBar = %UnitBar
@onready var _unit_info: Label = %UnitInfo
@onready var _terrain_label: Label = %TerrainLabel
@onready var _action_panel: Control = %ActionPanel
@onready var _actions: VBoxContainer = %Actions
@onready var _hint_label: Label = %HintLabel
@onready var _banner: Control = %Banner
@onready var _banner_label: Label = %BannerLabel
@onready var _confirm_panel: ConfirmPanel = %ConfirmPanel
@onready var _setup_panel: WarSetupPanel = %WarSetupPanel


func _ready() -> void:
	_unit_panel.hide()
	_action_panel.hide()
	_banner.modulate.a = 0.0
	_end_turn_button.text = get_text("end_turn")
	_end_turn_button.pressed.connect(action_chosen.emit.bind("end_turn"))
	set_end_turn_enabled(false)
	EventBus.dialogue_started.connect(_on_event_bus_dialogue_started)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)


## Teks khusus pertempuran ini (`texts` di `war_battles.json`), mengganti teks `war` yang kuncinya sama.
func set_battle_texts(texts: Dictionary) -> void:
	_battle_texts = texts


func get_text(key: String) -> String:
	if _battle_texts.has(key):
		return DataManager.read_string(_battle_texts, key, "")
	return DataManager.read_string(DataManager.get_entry("menu_text", "war"), key, "")


func show_turn(turn: int, total: int, evacuated: int) -> void:
	_turn_label.text = get_text("turn").format({"turn": turn, "total": total})
	_objective_label.text = get_text("objective" if turn < total else "objective_last").format(
		{"turns": total - turn + 1})
	_evacuated_label.text = get_text("evacuated").format({"count": evacuated})
	_evacuated_label.visible = not _evacuated_label.text.is_empty()


func set_hint(key: String) -> void:
	_hint_label.text = get_text(key).format({"button": ControlSettings.get_key_name("interact")})


func set_end_turn_enabled(is_enabled: bool) -> void:
	_end_turn_button.disabled = not is_enabled


## `unit` `null` = hanya keterangan petaknya. `threat` = ancaman musuh di petak itu.
func show_cell(
		unit: WarUnit, terrain: Dictionary, forecast: String = "", threat: String = "") -> void:
	_unit_panel.visible = true
	var terrain_key: String = (
		"terrain_burn" if DataManager.read_int(terrain, "burn", 0) > 0 else "terrain")
	_terrain_label.text = get_text(terrain_key).format({
		"name": DataManager.read_string(terrain, "name", ""),
		"defense": roundi(DataManager.read_float(terrain, "defense", 0.0) * 100.0)})
	if not threat.is_empty():
		_terrain_label.text += "\n" + threat
	for control: Control in [_unit_icon, _unit_name, _unit_bar, _unit_info]:
		control.visible = unit != null
	if unit == null:
		return
	_unit_icon.texture = unit.get_icon()
	_unit_name.text = unit.display_name
	_unit_name.add_theme_color_override(&"font_color", WarUnit.TEAM_COLORS[unit.side])
	_unit_bar.max_value = unit.max_troops
	_unit_bar.value = unit.troops
	_unit_bar.modulate = WarUnit.TEAM_COLORS[unit.side]
	_unit_info.text = forecast if not forecast.is_empty() else _describe(unit)


## Keunggulan tipe untuk perkiraan serangan; kosong bila seimbang.
func describe_matchup(multiplier: float) -> String:
	if is_equal_approx(multiplier, 1.0):
		return ""
	return get_text("forecast_strong" if multiplier > 1.0 else "forecast_weak").format(
		{"multiplier": String.num(multiplier, 2).replace(".", ",")})


func _describe(unit: WarUnit) -> String:
	var limits: Vector2i = unit.attack_range
	var lines: PackedStringArray = [
		get_text("unit_class").format({
			"name": DataManager.read_string(WarRules.get_class_data(unit.class_key), "name", ""),
			"move": unit.move,
			"range": str(limits.x) if limits.x == limits.y else "%d-%d" % [limits.x, limits.y]}),
		get_text("unit_stats").format({
			"troops": unit.troops, "max": unit.max_troops,
			"attack": int(unit.attack), "defense": int(unit.defense)})]
	var strong: String = WarRules.get_class_names(unit.class_key, "strong_against")
	var weak: String = WarRules.get_class_names(unit.class_key, "weak_against")
	if not strong.is_empty() and not weak.is_empty():
		lines.append(get_text("unit_matchup").format({"strong": strong, "weak": weak}))
	if not unit.skill_key.is_empty():
		var skill: Dictionary = WarRules.get_skill(unit.skill_key)
		lines.append(get_text("unit_skill").format({
			"name": DataManager.read_string(skill, "name", ""),
			"description": DataManager.read_string(skill, "description", "")}))
	if not unit.supports.is_empty():
		var names: PackedStringArray = []
		for character_id: String in unit.supports:
			names.append(DataManager.read_string(
				DataManager.get_character(character_id), "name", character_id))
		lines.append(get_text("unit_supports").format({"names": ", ".join(names)}))
	if unit.has_acted:
		lines.append(get_text("unit_done"))
	return "\n".join(lines)


## `entries`: kunci tindakan -> teks tombol; `disabled` = kunci yang tidak bisa dipilih.
func show_actions(entries: Dictionary[String, String], disabled: Array[String]) -> void:
	hide_actions()
	var first: Button = null
	for key: String in entries:
		var button: Button = Button.new()
		button.text = entries[key]
		button.theme_type_variation = &"CompactButton"
		button.disabled = disabled.has(key)
		button.pressed.connect(action_chosen.emit.bind(key))
		_actions.add_child(button)
		if first == null and not button.disabled:
			first = button
	_action_panel.show()
	if first != null:
		first.grab_focus()


func hide_actions() -> void:
	_action_panel.hide()
	for button: Node in _actions.get_children():
		_actions.remove_child(button)
		button.queue_free()


func play_banner(
		key: String, color: Color, subtitle: String = "", hold_seconds: float = BANNER_SECONDS) -> void:
	_banner_label.text = get_text(key) if subtitle.is_empty() else "%s\n%s" % [
		get_text(key), subtitle]
	_banner_label.add_theme_color_override(&"font_color", color)
	var tween: Tween = create_tween()
	tween.tween_property(_banner, "modulate:a", 1.0, 0.2)
	tween.tween_interval(hold_seconds)
	tween.tween_property(_banner, "modulate:a", 0.0, 0.25)
	await tween.finished


## Menu Atur Unit: pasukan yang bisa diatur diberi pendukung dari `candidates`. Mengembalikan
## kunci pasukan -> isi slot (`""` = kosong) setelah pemain selesai.
func ask_unit_setup(
		units: Array[WarUnit], candidates: Array[String],
		saved: Dictionary[String, Array]) -> Dictionary[String, Array]:
	_setup_panel.open(units, candidates, saved, get_text)
	var chosen: Dictionary[String, Array] = await _setup_panel.finished
	return chosen


func ask(message: String, confirm_key: String, cancel_key: String) -> bool:
	return await _confirm_panel.ask(message, get_text(confirm_key), get_text(cancel_key))


## Kotak dialog menempati tempat yang sama dengan keterangan pasukan.
func _on_event_bus_dialogue_started(_dialogue_id: String) -> void:
	hide()


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	show()
