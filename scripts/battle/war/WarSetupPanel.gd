class_name WarSetupPanel
extends Control
## Menu Atur Unit War Battle: tiap pasukan party diberi satu pilihan dari `setup.options` di
## `war_rules.json` (mis. +Serang, +Bertahan, Rune Khusus), dengan batas pemakaian per pertempuran di
## `setup.limits`. Dibuka WarBattleHUD tepat sebelum giliran pertama.
##
## "Mulai Bertempur" memakai susunan baru; "Batal" (juga tombol batal) memakai susunan sebelumnya
## tanpa perubahan, jadi pertempuran selalu berlanjut dan tidak ada jalan keluar yang menggantung.
## Semua teks dari `war` di `menu_text.json`.

signal finished(chosen: Dictionary[String, String])

const NONE: String = "none"
const ROW_FONT_SIZE: int = 26

var _units: Array[WarUnit] = []
var _saved: Dictionary[String, String] = {}
var _chosen: Dictionary[String, String] = {}
## Kunci unit -> tombol pilihannya.
var _buttons: Dictionary[String, Button] = {}
var _focused_key: String = ""
var _texts: Callable

@onready var _title_label: Label = %SetupTitle
@onready var _hint_label: Label = %SetupHint
@onready var _rows: VBoxContainer = %SetupRows
@onready var _remaining_label: Label = %SetupRemaining
@onready var _description_label: Label = %SetupDescription
@onready var _start_button: Button = %SetupStart
@onready var _cancel_button: Button = %SetupCancel


func _ready() -> void:
	hide()
	_start_button.pressed.connect(_finish.bind(true))
	_cancel_button.pressed.connect(_finish.bind(false))
	_cancel_button.focus_entered.connect(_on_option_focus_entered.bind(""))
	_start_button.focus_entered.connect(_on_option_focus_entered.bind(""))


func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	if event.is_action_pressed(&"ui_cancel") or event.is_action_pressed(&"cancel"):
		get_viewport().set_input_as_handled()
		_finish(false)


## `get_text` = fungsi teks HUD (teks khusus pertempuran didahulukan). Selesai lewat `finished`.
func open(units: Array[WarUnit], saved: Dictionary[String, String], get_text: Callable) -> void:
	_units = units
	_texts = get_text
	_saved = _sanitize(saved)
	_chosen = _saved.duplicate()
	_title_label.text = _text("setup_title")
	_hint_label.text = _text("setup_hint").format({
		"left": ControlSettings.get_key_name("move_left"),
		"right": ControlSettings.get_key_name("move_right")})
	_start_button.text = _text("setup_start")
	_cancel_button.text = _text("setup_cancel")
	_build_rows()
	show()
	if not _units.is_empty():
		_buttons[_units[0].unit_key].grab_focus()


func _build_rows() -> void:
	for child: Node in _rows.get_children():
		_rows.remove_child(child)
		child.queue_free()
	_buttons.clear()
	for unit: WarUnit in _units:
		var row: HBoxContainer = HBoxContainer.new()
		row.add_theme_constant_override(&"separation", 16)
		var name_label: Label = Label.new()
		name_label.text = _text("setup_unit").format({
			"name": unit.display_name,
			"class": DataManager.read_string(WarRules.get_class_data(unit.class_key), "name", "")})
		name_label.add_theme_font_size_override(&"font_size", ROW_FONT_SIZE)
		name_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(name_label)
		var button: Button = Button.new()
		button.custom_minimum_size = Vector2(300, 0)
		button.theme_type_variation = &"CompactButton"
		button.pressed.connect(_cycle.bind(unit.unit_key, 1))
		button.gui_input.connect(_on_option_gui_input.bind(unit.unit_key, button))
		button.focus_entered.connect(_on_option_focus_entered.bind(unit.unit_key))
		row.add_child(button)
		_rows.add_child(row)
		_buttons[unit.unit_key] = button
	_refresh()


func _refresh() -> void:
	for unit: WarUnit in _units:
		_buttons[unit.unit_key].text = "< %s >" % _get_option_name(_get_choice(unit.unit_key))
	var parts: PackedStringArray = []
	for option_key: String in WarRules.get_setup_keys():
		var limit: int = WarRules.get_setup_limit(option_key)
		if option_key == NONE or limit < 0:
			continue
		parts.append(_text("setup_remaining").format({
			"name": _get_option_name(option_key), "used": _count(option_key), "max": limit}))
	_remaining_label.text = "   ".join(parts)
	_show_description(_focused_key)


func _show_description(unit_key: String, warning: String = "") -> void:
	if not warning.is_empty():
		_description_label.text = warning
		return
	if unit_key.is_empty():
		_description_label.text = _text("setup_cancel_hint")
		return
	_description_label.text = DataManager.read_string(
		WarRules.get_setup_option(_get_choice(unit_key)), "description", "")


## Pindah ke pilihan berikutnya (`step` 1) atau sebelumnya (-1), melewati yang sudah habis atau tidak
## cocok untuk pasukan ini.
func _cycle(unit_key: String, step: int) -> void:
	var keys: Array[String] = WarRules.get_setup_keys()
	var unit: WarUnit = _get_unit(unit_key)
	if keys.is_empty() or unit == null:
		return
	var index: int = maxi(0, keys.find(_get_choice(unit_key)))
	var skipped: String = ""
	for _attempt: int in keys.size():
		index = posmod(index + step, keys.size())
		var candidate: String = keys[index]
		var blocked: String = _get_block_text(unit, candidate)
		if blocked.is_empty():
			_chosen[unit_key] = candidate
			_refresh()
			return
		if skipped.is_empty():
			skipped = blocked
	_show_description(unit_key, skipped)


## Alasan `option_key` tidak bisa dipilih untuk `unit`, atau `""`.
func _get_block_text(unit: WarUnit, option_key: String) -> String:
	var option_name: String = _get_option_name(option_key)
	if not WarRules.can_use_setup(option_key, unit.skill_key):
		return _text("setup_no_skill").format({"name": option_name})
	var limit: int = WarRules.get_setup_limit(option_key)
	if limit >= 0 and _get_choice(unit.unit_key) != option_key and _count(option_key) >= limit:
		return _text("setup_option_locked").format({"name": option_name})
	return ""


## Pilihan tersimpan yang sudah tidak berlaku (pasukan lain, pilihan dihapus, lewat batas) dibuang.
func _sanitize(saved: Dictionary[String, String]) -> Dictionary[String, String]:
	var clean: Dictionary[String, String] = {}
	var used: Dictionary[String, int] = {}
	for unit: WarUnit in _units:
		var option_key: String = saved.get(unit.unit_key, NONE)
		var limit: int = WarRules.get_setup_limit(option_key)
		if (
				option_key == NONE or not WarRules.can_use_setup(option_key, unit.skill_key)
				or (limit >= 0 and used.get(option_key, 0) >= limit)):
			continue
		used[option_key] = used.get(option_key, 0) + 1
		clean[unit.unit_key] = option_key
	return clean


func _count(option_key: String) -> int:
	var total: int = 0
	for unit_key: String in _chosen:
		if _chosen[unit_key] == option_key:
			total += 1
	return total


func _get_choice(unit_key: String) -> String:
	return _chosen.get(unit_key, NONE)


func _get_unit(unit_key: String) -> WarUnit:
	for unit: WarUnit in _units:
		if unit.unit_key == unit_key:
			return unit
	return null


func _get_option_name(option_key: String) -> String:
	return DataManager.read_string(WarRules.get_setup_option(option_key), "name", option_key)


func _text(key: String) -> String:
	return str(_texts.call(key)) if _texts.is_valid() else ""


## `is_confirmed` `false` = Batal: susunan sebelumnya dipakai lagi tanpa perubahan.
func _finish(is_confirmed: bool) -> void:
	if not visible:
		return
	hide()
	var result: Dictionary[String, String] = {}
	var source: Dictionary[String, String] = _chosen if is_confirmed else _saved
	for unit_key: String in source:
		if source[unit_key] != NONE:
			result[unit_key] = source[unit_key]
	finished.emit(result)


func _on_option_gui_input(event: InputEvent, unit_key: String, button: Button) -> void:
	if event.is_action_pressed(&"ui_left", true):
		_cycle(unit_key, -1)
	elif event.is_action_pressed(&"ui_right", true):
		_cycle(unit_key, 1)
	else:
		return
	button.accept_event()


func _on_option_focus_entered(unit_key: String) -> void:
	_focused_key = unit_key
	_show_description(unit_key)
