class_name RunePanel
extends HBoxContainer
## Memasang dan melepas Rune di toko Rune: pilih anggota, pilih slot, lalu pilih Rune dari
## simpanan party. Aturannya dijaga `GameState.equip_rune()`.

const COMPACT_STYLE: StringName = &"CompactButton"
const SELECTED_STYLE: StringName = &"SelectedCardButton"
const FONT_SIZE: int = 24

var _character_id: String = ""
var _slot_name: String = RuneRules.SLOTS[0]
var _member_buttons: Dictionary[String, Button] = {}
var _slot_buttons: Dictionary[String, Button] = {}

@onready var _member_list: VBoxContainer = %MemberList
@onready var _slot_list: VBoxContainer = %SlotList
@onready var _option_list: VBoxContainer = %OptionList
@onready var _message_label: Label = %MessageLabel
@onready var _name_label: Label = %NameLabel
@onready var _element_label: Label = %ElementLabel
@onready var _description_label: Label = %DescriptionLabel


func _ready() -> void:
	for slot_name: String in RuneRules.SLOTS:
		var button: Button = _create_button(_slot_list)
		button.focus_entered.connect(_show_slot.bind(slot_name))
		button.pressed.connect(_focus_first_option)
		_slot_buttons[slot_name] = button


func open() -> void:
	for button: Button in _member_buttons.values():
		_member_list.remove_child(button)
		button.queue_free()
	_member_buttons.clear()
	for character_id: String in GameState.active_party + GameState.reserve_party:
		var button: Button = _create_button(_member_list)
		button.focus_entered.connect(_show_member.bind(character_id))
		button.pressed.connect(_focus_slot)
		_member_buttons[character_id] = button
	_refresh_members()
	show()
	_member_buttons[GameState.active_party[0]].grab_focus()


## Kembali satu kolom: Rune, slot, lalu anggota. `false` jika sudah di daftar anggota.
func go_back() -> bool:
	var focused: Control = get_viewport().gui_get_focus_owner()
	if focused == null:
		return false
	if _option_list.is_ancestor_of(focused):
		_slot_buttons[_slot_name].grab_focus()
		return true
	if _slot_list.is_ancestor_of(focused):
		_member_buttons[_character_id].grab_focus()
		return true
	return false


# --- Anggota & slot ---

func _refresh_members() -> void:
	for character_id: String in _member_buttons:
		var state: GameState.CharacterState = GameState.get_character_state(character_id)
		_member_buttons[character_id].text = RuneText.get_text("member").format({
			"name": _get_character_name(character_id),
			"level": state.level,
			"charges": "/".join(PackedStringArray(
				GameState.get_max_spell_charges(state).map(str)))})


func _show_member(character_id: String) -> void:
	_character_id = character_id
	for other: String in _member_buttons:
		_member_buttons[other].theme_type_variation = (
			SELECTED_STYLE if other == character_id else COMPACT_STYLE)
	_refresh_slots()
	_show_slot(_slot_name)


func _refresh_slots() -> void:
	for slot_name: String in _slot_buttons:
		var rune_id: String = _get_rune_id(slot_name)
		var rune_text: String = RuneText.get_text("empty")
		if not GameState.is_rune_slot_unlocked(_character_id, slot_name):
			rune_text = RuneText.get_text("slot_locked").format({
				"level": RuneRules.get_slot_unlock_level(
					DataManager.get_character(_character_id), slot_name)})
		elif not rune_id.is_empty():
			rune_text = RuneText.get_rune_name(rune_id)
		_slot_buttons[slot_name].text = RuneText.get_text("slot").format(
			{"slot": RuneText.get_slot_name(slot_name), "rune": rune_text})


func _show_slot(slot_name: String) -> void:
	_slot_name = slot_name
	for other: String in _slot_buttons:
		_slot_buttons[other].theme_type_variation = (
			SELECTED_STYLE if other == slot_name else COMPACT_STYLE)
	_build_options()
	_preview(_get_rune_id(slot_name))


func _focus_slot() -> void:
	_slot_buttons[_slot_name].grab_focus()


# --- Pilihan Rune ---

func _build_options() -> void:
	for option: Node in _option_list.get_children():
		# Bisa dipanggil dari sinyal tombol ini sendiri, jadi penghapusannya ditunda.
		_option_list.remove_child(option)
		option.queue_free()
	var rune_id: String = _get_rune_id(_slot_name)
	_message_label.text = ""
	if not GameState.is_rune_slot_unlocked(_character_id, _slot_name):
		_message_label.text = RuneText.get_text("hint_slot_locked")
	elif RuneRules.is_rune_locked(rune_id):
		_message_label.text = RuneText.get_text("hint_rune_locked").format(
			{"name": RuneText.get_rune_name(rune_id)})
	else:
		if not rune_id.is_empty():
			_add_option("", RuneText.get_text("remove"))
		for stashed_id: String in GameState.get_stashed_rune_ids():
			_add_option(stashed_id, RuneText.get_text("option").format({
				"name": RuneText.get_rune_name(stashed_id),
				"count": GameState.get_stashed_rune_count(stashed_id)}))
		if _option_list.get_child_count() == 0:
			_message_label.text = RuneText.get_text("no_runes")
	_message_label.visible = not _message_label.text.is_empty()


func _add_option(rune_id: String, label: String) -> void:
	var button: Button = _create_button(_option_list)
	button.text = label
	button.focus_entered.connect(_preview.bind(rune_id))
	button.pressed.connect(_equip.bind(rune_id))


func _focus_first_option() -> void:
	if _option_list.get_child_count() > 0:
		(_option_list.get_child(0) as Button).grab_focus()


func _equip(rune_id: String) -> void:
	GameState.equip_rune(_character_id, _slot_name, rune_id)
	_refresh_members()
	_refresh_slots()
	# Fokus ke slot juga membangun ulang daftar Rune.
	_focus_slot()


func _preview(rune_id: String) -> void:
	_name_label.text = ""
	_element_label.text = ""
	_description_label.text = ""
	if rune_id.is_empty():
		return
	var rune: Dictionary = DataManager.get_rune(rune_id)
	_name_label.text = RuneText.get_rune_name(rune_id)
	_element_label.text = RuneText.describe_element(rune)
	var lines: PackedStringArray = [DataManager.read_string(rune, "description", "")]
	lines.append_array(RuneText.describe_spells(rune))
	_description_label.text = "\n\n".join(lines)


func _create_button(parent: Container) -> Button:
	var button: Button = Button.new()
	button.theme_type_variation = COMPACT_STYLE
	button.alignment = HORIZONTAL_ALIGNMENT_LEFT
	button.add_theme_font_size_override("font_size", FONT_SIZE)
	button.mouse_entered.connect(button.grab_focus)
	parent.add_child(button)
	return button


func _get_rune_id(slot_name: String) -> String:
	return GameState.get_character_state(_character_id).equipped_runes[slot_name]


func _get_character_name(character_id: String) -> String:
	return DataManager.read_string(
		DataManager.get_character(character_id), "name", character_id)
