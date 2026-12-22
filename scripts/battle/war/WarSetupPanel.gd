class_name WarSetupPanel
extends Control
## Menu Atur Unit War Battle ala Suikoden: karakter yang tidak memimpin pasukan ditugaskan ke slot
## pendukung pasukan yang dipimpin karakter rekrutan (`WarRules.is_setup_editable()`). Tiap karakter
## punya efeknya sendiri (`setup.supports` di `war_rules.json`): menambah pasukan, serang, tahan,
## atau Rune Khusus (skill). Pasukan sekutu, ras, dan pendukung lain hanya ditampilkan.
##
## Aturan penempatan (`setup.roles`, `WarRules.can_support_class()`): pemanah hanya ke pasukan
## pemanah, penyihir hanya ke pasukan penyihir, petarung tidak ke pemanah dan penyihir, pendukung ke
## mana saja. Satu karakter hanya mengisi satu slot di seluruh pertempuran. Karakter yang ditolak
## dilewati, dan alasannya ditulis di bawah daftar.
##
## "Mulai Bertempur" memakai susunan baru; "Batal" (juga tombol batal) memakai susunan sebelumnya
## tanpa perubahan, jadi pertempuran selalu berlanjut. Semua teks dari `war` di `menu_text.json`.

signal finished(chosen: Dictionary[String, Array])

const ROW_FONT_SIZE: int = 26
const LOCKED_COLOR: Color = Color(0.6, 0.6, 0.66)
const HEADER_COLOR: Color = Color(0.6, 0.85, 1.0)
const INFO_COLOR: Color = Color(0.98, 0.83, 0.5)
## Banyaknya alasan penolakan yang ditulis satu per satu; sisanya diringkas.
const MAX_REJECTIONS: int = 2

var _editable: Array[WarUnit] = []
var _candidates: Array[String] = []
var _saved: Dictionary[String, Array] = {}
## Kunci pasukan -> isi tiap slot (`""` = kosong).
var _slots: Dictionary[String, Array] = {}
## Tiap tombol slot: `[kunci pasukan, nomor slot]`.
var _slot_buttons: Array[Button] = []
var _slot_refs: Array[Array] = []
var _focused: int = -1
var _texts: Callable

@onready var _title_label: Label = %SetupTitle
@onready var _hint_label: Label = %SetupHint
@onready var _rows: VBoxContainer = %SetupRows
@onready var _remaining_label: Label = %SetupRemaining
@onready var _description_label: Label = %SetupDescription
@onready var _rejection_label: Label = %SetupRejection
@onready var _start_button: Button = %SetupStart
@onready var _cancel_button: Button = %SetupCancel


func _ready() -> void:
	hide()
	_start_button.pressed.connect(_finish.bind(true))
	_cancel_button.pressed.connect(_finish.bind(false))
	_cancel_button.focus_entered.connect(_on_slot_focus_entered.bind(-1))
	_start_button.focus_entered.connect(_on_slot_focus_entered.bind(-1))


func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	if event.is_action_pressed(&"ui_cancel") or event.is_action_pressed(&"cancel"):
		get_viewport().set_input_as_handled()
		_finish(false)


## `units` = semua pasukan pemain; yang tidak bisa diatur tampil terkunci. `get_text` = fungsi teks
## HUD. Selesai lewat `finished`.
func open(
		units: Array[WarUnit], candidates: Array[String], saved: Dictionary[String, Array],
		get_text: Callable) -> void:
	_candidates.clear()
	for character_id: String in candidates:
		var id: String = CharacterNames.normalize_id(character_id)
		if CharacterNames.exists(id) and not _candidates.has(id):
			_candidates.append(id)
	_rejection_label.text = ""
	_texts = get_text
	_editable.clear()
	for unit: WarUnit in units:
		if WarRules.is_setup_editable(unit):
			_editable.append(unit)
	_saved = _sanitize(saved)
	_slots = _saved.duplicate(true)
	_title_label.text = _text("setup_title")
	_hint_label.text = _text("setup_hint").format({
		"left": ControlSettings.get_key_name("move_left"),
		"right": ControlSettings.get_key_name("move_right")})
	_start_button.text = _text("setup_start")
	_cancel_button.text = _text("setup_cancel")
	_build_rows(units)
	show()
	if not _slot_buttons.is_empty():
		_slot_buttons[0].grab_focus()
	else:
		_start_button.grab_focus()


func _build_rows(units: Array[WarUnit]) -> void:
	for child: Node in _rows.get_children():
		_rows.remove_child(child)
		child.queue_free()
	_slot_buttons.clear()
	_slot_refs.clear()
	for unit: WarUnit in _editable:
		_add_unit_row(unit, "", HEADER_COLOR)
		for index: int in WarRules.get_support_slots():
			var row: HBoxContainer = HBoxContainer.new()
			row.add_theme_constant_override(&"separation", 16)
			row.add_child(_make_label(
				"    " + _text("setup_slot").format({"number": index + 1}), Color.WHITE))
			var button: Button = Button.new()
			button.custom_minimum_size = Vector2(560, 0)
			button.theme_type_variation = &"CompactButton"
			var button_index: int = _slot_buttons.size()
			button.pressed.connect(_cycle.bind(button_index, 1))
			button.gui_input.connect(_on_slot_gui_input.bind(button_index, button))
			button.focus_entered.connect(_on_slot_focus_entered.bind(button_index))
			row.add_child(button)
			_rows.add_child(row)
			_slot_buttons.append(button)
			_slot_refs.append([unit, index])
	for unit: WarUnit in units:
		if not _editable.has(unit):
			_add_unit_row(unit, _text("setup_locked"), LOCKED_COLOR)
	_refresh()


func _add_unit_row(unit: WarUnit, status: String, color: Color) -> void:
	var row: HBoxContainer = HBoxContainer.new()
	row.add_theme_constant_override(&"separation", 16)
	var name_label: Label = _make_label(_describe_unit(unit), color)
	name_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(name_label)
	if not status.is_empty():
		row.add_child(_make_label(status, color))
	_rows.add_child(row)


func _make_label(text: String, color: Color) -> Label:
	var label: Label = Label.new()
	label.text = text
	label.add_theme_font_size_override(&"font_size", ROW_FONT_SIZE)
	label.add_theme_color_override(&"font_color", color)
	return label


func _refresh() -> void:
	for index: int in _slot_buttons.size():
		var character_id: String = _get_slot(index)
		_slot_buttons[index].text = "< %s >" % (
			_text("setup_empty") if character_id.is_empty()
			else _text("setup_support").format({
				"name": _get_name(character_id), "effect": WarRules.describe_support(character_id)}))
	# Ringkasan hanya untuk pasukan slot yang terpilih, supaya daftar slot tetap lapang.
	_remaining_label.text = ""
	if _focused >= 0:
		var unit: WarUnit = _slot_refs[_focused][0]
		var effects: PackedStringArray = []
		for character_id: Variant in _slots.get(unit.unit_key, []):
			if not str(character_id).is_empty():
				effects.append(WarRules.describe_support(str(character_id)))
		_remaining_label.text = (
			_text("setup_total_none") if effects.is_empty()
			else _text("setup_slot_line").format(
				{"unit": unit.display_name, "effects": ", ".join(effects)}))
	_show_description(_focused)


## Keterangan slot terpilih: selalu tentang karakter yang sekarang mengisi slot itu, atau peran yang
## diterima pasukannya bila kosong. Penolakan ditulis terpisah di `_rejection_label`.
func _show_description(index: int) -> void:
	if index < 0:
		_set_description(_text("setup_cancel_hint"), INFO_COLOR)
		return
	var character_id: String = _get_slot(index)
	var unit: WarUnit = _slot_refs[index][0]
	if character_id.is_empty():
		_set_description(_describe_rule(unit), INFO_COLOR)
		return
	_set_description(_text("setup_support_detail").format({
		"name": _get_name(character_id),
		"role": WarRules.get_role_name(WarRules.get_support_role(character_id)),
		"skill": DataManager.read_string(WarRules.get_support(character_id), "name", ""),
		"effect": WarRules.describe_support(character_id)}), INFO_COLOR)


func _set_description(text: String, color: Color) -> void:
	_description_label.text = text
	_description_label.add_theme_color_override(&"font_color", color)


## Peran yang boleh masuk pasukan ini, mis. "Pasukan Soren (Pemanah) menerima: Pemanah, Pendukung."
func _describe_rule(unit: WarUnit) -> String:
	var names: PackedStringArray = []
	for role_key: String in WarRules.get_role_keys():
		if WarRules.role_allows_class(role_key, unit.class_key):
			names.append(WarRules.get_role_name(role_key))
	return _text("setup_unit_rule").format({
		"unit": unit.display_name, "class": _get_class_name(unit), "roles": ", ".join(names)})


## Ke kandidat berikutnya (`step` 1) atau sebelumnya (-1) untuk slot `index`. Yang perannya tidak
## cocok atau sudah ditugaskan di slot lain dilewati. Pesan penolakannya dibentuk dari ID kandidat
## yang dilewati pada putaran ini juga, jadi nama di pesan selalu karakter yang benar-benar dilewati,
## bukan yang akhirnya terpilih.
func _cycle(index: int, step: int) -> void:
	var unit: WarUnit = _slot_refs[index][0]
	var current: String = _get_slot(index)
	var options: Array[String] = [""]
	options.append_array(_candidates)
	var cursor: int = maxi(0, options.find(current))
	var skipped: PackedStringArray = []
	var chosen: String = current
	for _attempt: int in options.size() - 1:
		cursor = posmod(cursor + step, options.size())
		var candidate: String = options[cursor]
		var reason: String = _get_rejection(candidate, unit, index)
		if reason.is_empty():
			chosen = candidate
			break
		skipped.append(reason)
	_set_slot(index, chosen)
	# Keterangan mengikuti slot yang baru diubah aksi ini, bukan slot yang terakhir difokus.
	_focused = index
	_refresh()
	_show_rejections(skipped, unit, chosen == current and not skipped.is_empty())


## Menulis alasan penolakan putaran terakhir (paling banyak `MAX_REJECTIONS`, sisanya diringkas).
## `is_stuck` = tidak ada kandidat lain yang bisa masuk sama sekali.
func _show_rejections(reasons: PackedStringArray, unit: WarUnit, is_stuck: bool) -> void:
	var lines: PackedStringArray = reasons.slice(0, MAX_REJECTIONS)
	if reasons.size() > MAX_REJECTIONS:
		lines.append(_text("setup_rejected_more").format({"count": reasons.size() - MAX_REJECTIONS}))
	if is_stuck:
		lines = [_text("setup_rejected_none").format({"unit": unit.display_name})]
	_rejection_label.text = "\n".join(lines)


## Alasan `character_id` tidak boleh mengisi slot `index` di `unit`, atau `""` bila boleh.
func _get_rejection(character_id: String, unit: WarUnit, index: int) -> String:
	if character_id.is_empty() or character_id == _get_slot(index):
		return ""
	var holder: WarUnit = _find_holder(character_id)
	if holder != null:
		return _text("setup_rejected_used").format(
			{"name": _get_name(character_id), "unit": holder.display_name})
	if not WarRules.can_support_class(character_id, unit.class_key):
		return _text("setup_rejected_role").format({
			"name": _get_name(character_id),
			"role": WarRules.get_role_name(WarRules.get_support_role(character_id)),
			"unit": unit.display_name, "class": _get_class_name(unit)})
	return ""


func _find_holder(character_id: String) -> WarUnit:
	for unit: WarUnit in _editable:
		if (_slots.get(unit.unit_key, []) as Array).has(character_id):
			return unit
	return null


func _get_slot(index: int) -> String:
	var unit: WarUnit = _slot_refs[index][0]
	var slot: int = _slot_refs[index][1]
	var filled: Array = _slots.get(unit.unit_key, [])
	return str(filled[slot]) if slot < filled.size() else ""


func _set_slot(index: int, character_id: String) -> void:
	var unit: WarUnit = _slot_refs[index][0]
	var slot: int = _slot_refs[index][1]
	var filled: Array = _slots.get(unit.unit_key, [])
	while filled.size() <= slot:
		filled.append("")
	filled[slot] = character_id
	_slots[unit.unit_key] = filled


## Isi tersimpan yang sudah tidak berlaku (bukan kandidat, peran tidak cocok, ganda, pasukan tidak
## ada atau terkunci) dikosongkan.
func _sanitize(saved: Dictionary[String, Array]) -> Dictionary[String, Array]:
	var clean: Dictionary[String, Array] = {}
	var used: Array[String] = []
	for unit: WarUnit in _editable:
		var filled: Array = saved.get(unit.unit_key, [])
		var slots: Array = []
		for index: int in WarRules.get_support_slots():
			var character_id: String = (
				CharacterNames.normalize_id(filled[index]) if index < filled.size() else "")
			if (
					not _candidates.has(character_id) or used.has(character_id)
					or not WarRules.can_support_class(character_id, unit.class_key)):
				character_id = ""
			if not character_id.is_empty():
				used.append(character_id)
			slots.append(character_id)
		clean[unit.unit_key] = slots
	return clean


func _describe_unit(unit: WarUnit) -> String:
	return _text("setup_unit").format({"name": unit.display_name, "class": _get_class_name(unit)})


func _get_class_name(unit: WarUnit) -> String:
	return DataManager.read_string(WarRules.get_class_data(unit.class_key), "name", "")


func _get_name(character_id: String) -> String:
	return CharacterNames.get_display_name(character_id)


func _text(key: String) -> String:
	return str(_texts.call(key)) if _texts.is_valid() else ""


## `is_confirmed` `false` = Batal: susunan sebelumnya dipakai lagi tanpa perubahan.
func _finish(is_confirmed: bool) -> void:
	if not visible:
		return
	hide()
	var result: Dictionary[String, Array] = (_slots if is_confirmed else _saved).duplicate(true)
	finished.emit(result)


func _on_slot_gui_input(event: InputEvent, index: int, button: Button) -> void:
	if event.is_action_pressed(&"ui_left", true):
		_cycle(index, -1)
	elif event.is_action_pressed(&"ui_right", true):
		_cycle(index, 1)
	else:
		return
	button.accept_event()


func _on_slot_focus_entered(index: int) -> void:
	_focused = index
	_rejection_label.text = ""
	_refresh()
