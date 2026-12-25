class_name GearPanel
extends Control
## Halaman perlengkapan satu karakter di dalam PartyMenu.
##
## Pilih slot, lalu pilih item dari inventori; statistik barunya tampil sebelum dipasang.
## Perlengkapan Guest hanya bisa dilihat.

signal closed

const COMPACT_STYLE: StringName = &"CompactButton"
const SELECTED_STYLE: StringName = &"SelectedCardButton"
const FONT_SIZE: int = 24
const BETTER_COLOR: Color = Color(0.6, 0.95, 0.65)
const WORSE_COLOR: Color = Color(1.0, 0.55, 0.45)

var _character_id: String = ""
var _is_read_only: bool = false
var _slot_name: String = GearRules.SLOTS[0]
var _slot_buttons: Dictionary[String, Button] = {}

@onready var _title_label: Label = %TitleLabel
@onready var _close_button: Button = %CloseButton
@onready var _portrait: TextureRect = %Portrait
@onready var _slot_list: VBoxContainer = %SlotList
@onready var _option_list: VBoxContainer = %OptionList
@onready var _empty_label: Label = %EmptyLabel
@onready var _description_label: Label = %DescriptionLabel
@onready var _stats_title_label: Label = %StatsTitleLabel
@onready var _stats_list: VBoxContainer = %StatsList


func _ready() -> void:
	hide()
	_close_button.text = _get_text("close")
	_stats_title_label.text = _get_text("stats_title")
	for slot_name: String in GearRules.SLOTS:
		var button: Button = _create_button(_slot_list)
		button.focus_entered.connect(_show_slot.bind(slot_name))
		button.pressed.connect(_focus_first_option)
		_slot_buttons[slot_name] = button
	_close_button.pressed.connect(close)


func _unhandled_input(event: InputEvent) -> void:
	if not is_visible_in_tree():
		return
	if event.is_action_pressed(&"ui_cancel"):
		# Dari daftar item kembali dulu ke slotnya.
		var focused: Control = get_viewport().gui_get_focus_owner()
		if focused != null and _option_list.is_ancestor_of(focused):
			_slot_buttons[_slot_name].grab_focus()
		else:
			close()
	elif event.is_action_pressed(&"open_menu"):
		close()
	else:
		return
	get_viewport().set_input_as_handled()


func open(character_id: String, is_read_only: bool = false) -> void:
	_character_id = character_id
	_is_read_only = is_read_only
	_title_label.text = _get_text("title").format({"name": _get_character_name()})
	_portrait.texture = TextureFallback.load_portrait(DataManager.get_character(character_id))
	_refresh_slots()
	show()
	_slot_buttons[GearRules.SLOTS[0]].grab_focus()


func close() -> void:
	hide()
	closed.emit()


# --- Slot & item ---

func _refresh_slots() -> void:
	var gear: Dictionary[String, String] = _get_gear()
	var slot_names: Dictionary = DataManager.read_dict(
		DataManager.get_entry("menu_text", "gear"), "slots")
	for slot_name: String in _slot_buttons:
		var item_id: String = gear[slot_name]
		_slot_buttons[slot_name].text = _get_text("slot").format({
			"slot": DataManager.read_string(slot_names, slot_name, slot_name),
			"item": _get_text("empty") if item_id.is_empty() else _get_item_name(item_id)})


func _show_slot(slot_name: String) -> void:
	_slot_name = slot_name
	for other: String in _slot_buttons:
		_slot_buttons[other].theme_type_variation = (
			SELECTED_STYLE if other == slot_name else COMPACT_STYLE)
	_build_options()
	_preview(_get_gear()[slot_name])


func _build_options() -> void:
	for option: Node in _option_list.get_children():
		# Bisa dipanggil dari sinyal tombol ini sendiri, jadi penghapusannya ditunda.
		_option_list.remove_child(option)
		option.queue_free()
	if _is_read_only:
		_empty_label.text = _get_text("read_only")
		_empty_label.show()
		return
	if not _get_gear()[_slot_name].is_empty():
		_add_option("", _get_text("remove"), true)
	# Item yang tidak bisa dipakai tetap tampil agar pemain tahu alasannya.
	for item_id: String in GameState.get_owned_item_ids(GameState.CATEGORY_EQUIPMENT):
		var item: Dictionary = DataManager.get_item(item_id)
		if DataManager.read_string(item, "slot", "") != _slot_name:
			continue
		var is_usable: bool = GearRules.can_equip(
			DataManager.get_character(_character_id), item, _slot_name)
		_add_option(item_id, _get_text("option" if is_usable else "option_locked").format({
			"name": _get_item_name(item_id),
			"count": GameState.get_item_count(item_id),
			"bonus": GearText.describe_bonus(item),
			"character": _get_character_name()}), is_usable)

	var is_shield_locked: bool = (
		_slot_name == GearRules.SHIELD_SLOT
		and not GameState.get_character_state(_character_id).can_equip_shield)
	_empty_label.visible = is_shield_locked or _option_list.get_child_count() == 0
	_empty_label.text = _get_text("no_shield" if is_shield_locked else "no_items").format(
		{"name": _get_character_name()})


func _add_option(item_id: String, label: String, is_enabled: bool) -> void:
	var button: Button = _create_button(_option_list)
	button.text = label
	if not is_enabled:
		button.disabled = true
		button.focus_mode = Control.FOCUS_NONE
		return
	button.focus_entered.connect(_preview.bind(item_id))
	button.mouse_entered.connect(button.grab_focus)
	button.pressed.connect(_equip.bind(item_id))


func _create_button(parent: Container) -> Button:
	var button: Button = Button.new()
	button.theme_type_variation = COMPACT_STYLE
	button.alignment = HORIZONTAL_ALIGNMENT_LEFT
	button.add_theme_font_size_override("font_size", FONT_SIZE)
	parent.add_child(button)
	return button


func _focus_first_option() -> void:
	for option: Node in _option_list.get_children():
		var button: Button = option as Button
		if button != null and not button.disabled:
			button.grab_focus()
			return


func _equip(item_id: String) -> void:
	GameState.equip_gear(_character_id, _slot_name, item_id)
	_refresh_slots()
	# Fokus ke slot juga membangun ulang daftar item.
	_slot_buttons[_slot_name].grab_focus()


# --- Statistik ---

## Menampilkan statistik sekarang dan perubahannya bila slot terpilih diisi `item_id`.
func _preview(item_id: String) -> void:
	for label: Node in _stats_list.get_children():
		_stats_list.remove_child(label)
		label.queue_free()
	var data: Dictionary = DataManager.get_character(_character_id)
	var level: int = GameState.get_character_state(_character_id).level
	var gear: Dictionary[String, String] = _get_gear()
	var new_gear: Dictionary[String, String] = gear.duplicate()
	new_gear[_slot_name] = item_id
	_description_label.text = _describe_item(item_id, new_gear)
	var old_stats: Dictionary[String, int] = GearRules.get_total_stats(data, level, gear)
	var new_stats: Dictionary[String, int] = GearRules.get_total_stats(
		data, level, new_gear)
	for stat: String in new_stats:
		_add_stat(
			GearText.format_change(
				GearText.get_stat_name(stat), str(old_stats[stat]), str(new_stats[stat])),
			new_stats[stat] - old_stats[stat])
	var old_block: float = GearRules.get_block_chance(gear)
	var new_block: float = GearRules.get_block_chance(new_gear)
	_add_stat(
		GearText.format_change(
			GearText.get_block_name(),
			GearText.format_percent(old_block), GearText.format_percent(new_block)),
		new_block - old_block)


## Keterangan item, ditambah bonus setnya (dihitung seolah item ini sudah terpasang).
func _describe_item(item_id: String, gear: Dictionary[String, String]) -> String:
	if item_id.is_empty():
		return ""
	var description: String = DataManager.read_string(
		DataManager.get_item(item_id), "description", "")
	var set_text: String = GearText.describe_set(item_id, gear)
	return description if set_text.is_empty() else "%s\n%s" % [set_text, description]


func _add_stat(text: String, difference: float) -> void:
	var label: Label = Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", FONT_SIZE)
	if not is_zero_approx(difference):
		label.add_theme_color_override(
			"font_color", BETTER_COLOR if difference > 0.0 else WORSE_COLOR)
	_stats_list.add_child(label)


func _get_gear() -> Dictionary[String, String]:
	return GameState.get_character_state(_character_id).equipped_gear


func _get_character_name() -> String:
	return DataManager.read_string(
		DataManager.get_character(_character_id), "name", _character_id)


func _get_item_name(item_id: String) -> String:
	return DataManager.read_string(DataManager.get_item(item_id), "name", item_id)


func _get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "gear"), key, "")
