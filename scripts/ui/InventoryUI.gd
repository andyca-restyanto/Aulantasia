class_name InventoryUI
extends Control
## Isi tas party di dalam PartyMenu, dibagi empat tab: Item, Rune, Equipment, dan Key Item.
##
## Item pemulih bisa dipakai di sini, dan Key Item yang punya `use_action` di `items_equip.json`
## bisa digunakan. Rune dan Equipment hanya ditampilkan, termasuk yang sedang dipakai anggota.
## Teksnya `inventory` di `menu_text.json`.

signal closed
## Key Item Atlas dipakai; PartyMenu membuka WorldMapUI lalu memanggil `resume()`.
signal world_map_requested
## Batu Pulang dipakai; PartyMenu menanyakan kepastiannya, lalu memindahkan pemain atau `resume()`.
signal return_home_requested

const COMPACT_STYLE: StringName = &"CompactButton"
const SELECTED_STYLE: StringName = &"SelectedCardButton"
const FONT_SIZE: int = 24

const TAB_ITEM: String = "item"
const TAB_RUNE: String = "rune"
const TAB_EQUIPMENT: String = "equipment"
const TAB_KEY_ITEM: String = "key_item"
const TABS: Array[String] = [TAB_ITEM, TAB_RUNE, TAB_EQUIPMENT, TAB_KEY_ITEM]

## Nilai `use_action` Key Item di `items_equip.json`.
const ACTION_FIRMAMENT_TABLET: String = "open_firmament_tablet"
const ACTION_WORLD_MAP: String = "open_world_map"
const ACTION_RETURN_HOME: String = "return_to_hq"

var _tab: String = TAB_ITEM
var _tab_buttons: Dictionary[String, Button] = {}
var _entry_buttons: Array[Button] = []
## Baris yang terakhir dipilih; `null` jika daftarnya kosong.
var _entry_button: Button
## Disembunyikan sementara karena FirmamentTabletUI sedang terbuka.
var _is_waiting_for_tablet: bool = false

@onready var _title_label: Label = %TitleLabel
@onready var _close_button: Button = %CloseButton
@onready var _tab_bar: HBoxContainer = %TabBar
@onready var _entry_list: VBoxContainer = %EntryList
@onready var _empty_label: Label = %EmptyLabel
@onready var _name_label: Label = %NameLabel
@onready var _info_label: Label = %InfoLabel
@onready var _description_label: Label = %DescriptionLabel
@onready var _target_list: VBoxContainer = %TargetList
@onready var _hint_label: Label = %HintLabel


func _ready() -> void:
	hide()
	_title_label.text = _get_text("title")
	_close_button.text = _get_text("close")
	var tab_names: Dictionary = DataManager.read_dict(_get_texts(), "tabs")
	for tab: String in TABS:
		var button: Button = _create_button(_tab_bar)
		button.alignment = HORIZONTAL_ALIGNMENT_CENTER
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		button.text = DataManager.read_string(tab_names, tab, tab)
		button.focus_entered.connect(_show_tab.bind(tab))
		button.pressed.connect(_focus_first_entry)
		_tab_buttons[tab] = button
	_close_button.pressed.connect(close)
	EventBus.firmament_tablet_closed.connect(_on_event_bus_firmament_tablet_closed)
	if get_tree().current_scene == self:
		open()


func _unhandled_input(event: InputEvent) -> void:
	if not is_visible_in_tree():
		return
	if event.is_action_pressed(&"ui_cancel"):
		_go_back()
	elif event.is_action_pressed(&"open_menu"):
		close()
	else:
		return
	get_viewport().set_input_as_handled()


func open() -> void:
	show()
	_tab_buttons[TAB_ITEM].grab_focus()


func close() -> void:
	hide()
	closed.emit()


## Kembali satu langkah: sasaran, daftar, lalu tab.
func _go_back() -> void:
	var focused: Control = get_viewport().gui_get_focus_owner()
	if focused != null and _target_list.is_ancestor_of(focused):
		_entry_button.grab_focus()
	elif focused != null and _entry_list.is_ancestor_of(focused):
		_tab_buttons[_tab].grab_focus()
	else:
		close()


# --- Daftar ---

func _show_tab(tab: String) -> void:
	_tab = tab
	for other: String in _tab_buttons:
		_tab_buttons[other].theme_type_variation = (
			SELECTED_STYLE if other == tab else COMPACT_STYLE)
	_build_entries()
	if _entry_buttons.is_empty():
		_clear_detail()
	else:
		_show_first_detail()


func _build_entries() -> void:
	_clear_children(_entry_list)
	_entry_buttons.clear()
	_entry_button = null
	match _tab:
		TAB_ITEM:
			for item_id: String in GameState.get_owned_item_ids(GameState.CATEGORY_CONSUMABLE):
				_add_entry(
					_format_entry(_get_item_name(item_id), GameState.get_item_count(item_id)),
					_show_item.bind(item_id), _choose_target.bind(item_id, ""))
		TAB_RUNE:
			for rune_id: String in GameState.get_stashed_rune_ids():
				_add_entry(
					_format_entry(
						RuneText.get_rune_name(rune_id), GameState.get_stashed_rune_count(rune_id)),
					_show_rune.bind(rune_id))
			_add_worn_runes()
		TAB_EQUIPMENT:
			for item_id: String in GameState.get_owned_item_ids(GameState.CATEGORY_EQUIPMENT):
				_add_entry(
					_format_entry(_get_item_name(item_id), GameState.get_item_count(item_id)),
					_show_equipment.bind(item_id))
			_add_worn_equipment()
		TAB_KEY_ITEM:
			for item_id: String in GameState.key_items:
				_add_entry(
					_get_text("key_entry").format({"name": _get_item_name(item_id)}),
					_show_key_item.bind(item_id), _use_key_item.bind(item_id))
	_empty_label.visible = _entry_buttons.is_empty()
	_empty_label.text = DataManager.read_string(
		DataManager.read_dict(_get_texts(), "empty"), _tab, "")


func _add_worn_runes() -> void:
	for character_id: String in GameState.get_recruited_ids():
		var runes: Dictionary[String, String] = (
			GameState.get_character_state(character_id).equipped_runes)
		for rune_id: String in runes.values():
			if not rune_id.is_empty():
				_add_entry(
					_format_worn(RuneText.get_rune_name(rune_id), character_id),
					_show_rune.bind(rune_id))


func _add_worn_equipment() -> void:
	for character_id: String in GameState.get_recruited_ids():
		var gear: Dictionary[String, String] = (
			GameState.get_character_state(character_id).equipped_gear)
		for item_id: String in gear.values():
			if not item_id.is_empty():
				_add_entry(
					_format_worn(_get_item_name(item_id), character_id),
					_show_equipment.bind(item_id))


func _add_entry(
		label: String, show_detail: Callable, on_pressed: Callable = Callable()) -> void:
	var button: Button = _create_button(_entry_list)
	button.text = label
	button.focus_entered.connect(_select_entry.bind(button, show_detail))
	button.set_meta(&"show_detail", show_detail)
	if on_pressed.is_valid():
		button.pressed.connect(on_pressed)
	_entry_buttons.append(button)


func _select_entry(button: Button, show_detail: Callable) -> void:
	_entry_button = button
	for other: Button in _entry_buttons:
		other.theme_type_variation = SELECTED_STYLE if other == button else COMPACT_STYLE
	_clear_children(_target_list)
	show_detail.call()


func _focus_first_entry() -> void:
	if not _entry_buttons.is_empty():
		_entry_buttons[0].grab_focus()


# --- Keterangan ---

func _clear_detail() -> void:
	_clear_children(_target_list)
	_set_detail("", "", "", "")


## Baris pertama langsung diterangkan walaupun fokusnya masih di tab.
func _show_first_detail() -> void:
	_clear_children(_target_list)
	(_entry_buttons[0].get_meta(&"show_detail") as Callable).call()


func _show_item(item_id: String) -> void:
	_set_detail(
		_get_item_name(item_id), "", _get_item_description(item_id),
		"hint_use" if GameState.is_field_item(item_id) else "hint_not_here")


func _show_rune(rune_id: String) -> void:
	var rune: Dictionary = DataManager.get_rune(rune_id)
	var lines: PackedStringArray = [DataManager.read_string(rune, "description", "")]
	lines.append_array(RuneText.describe_spells(rune))
	_set_detail(
		RuneText.get_rune_name(rune_id), RuneText.describe_element(rune), "\n\n".join(lines),
		"hint_rune")


func _show_equipment(item_id: String) -> void:
	_set_detail(
		_get_item_name(item_id), GearText.describe_bonus(DataManager.get_item(item_id)),
		_get_item_description(item_id), "hint_equipment")


func _show_key_item(item_id: String) -> void:
	_set_detail(
		_get_item_name(item_id), "", _get_item_description(item_id),
		"hint_key" if _get_use_action(item_id).is_empty() else "hint_key_use")


func _set_detail(title: String, info: String, description: String, hint_key: String) -> void:
	_name_label.text = title
	_info_label.text = info
	_info_label.visible = not info.is_empty()
	_description_label.text = description
	_hint_label.text = "" if hint_key.is_empty() else _get_text(hint_key)


# --- Memakai item ---

## Menampilkan sasaran `item_id`; fokusnya ke `focus_id`, atau ke sasaran pertama yang bisa.
func _choose_target(item_id: String, focus_id: String) -> void:
	_clear_children(_target_list)
	if not GameState.is_field_item(item_id):
		return
	var first_button: Button = null
	if _is_for_all(item_id):
		first_button = _add_target(item_id, "", _get_text("target_all"))
	else:
		for character_id: String in GameState.active_party + GameState.reserve_party:
			var button: Button = _add_target(item_id, character_id, _describe_target(character_id))
			if button != null and (first_button == null or character_id == focus_id):
				first_button = button
	if first_button == null:
		_hint_label.text = _get_text("hint_no_need")
		return
	_hint_label.text = _get_text("hint_target")
	first_button.grab_focus()


## Mengembalikan `null` jika item itu tidak ada gunanya untuk sasaran ini.
func _add_target(item_id: String, character_id: String, label: String) -> Button:
	var button: Button = _create_button(_target_list)
	button.text = label
	if not GameState.can_use_field_item(item_id, character_id):
		button.disabled = true
		button.focus_mode = Control.FOCUS_NONE
		return null
	button.pressed.connect(_use_item.bind(item_id, character_id))
	return button


func _use_item(item_id: String, character_id: String) -> void:
	if not GameState.use_field_item(item_id, character_id):
		return
	var message: String = (
		_get_text("hint_used_all") if character_id.is_empty() else _get_text("hint_used")).format(
			{"item": _get_item_name(item_id), "name": _get_character_name(character_id)})
	var index: int = _entry_buttons.find(_entry_button)
	_build_entries()
	if _entry_buttons.is_empty():
		_tab_buttons[_tab].grab_focus()
	else:
		_entry_buttons[mini(index, _entry_buttons.size() - 1)].grab_focus()
		# Selama masih ada sisa dan masih berguna, sasarannya tetap terbuka.
		if GameState.get_item_count(item_id) > 0:
			_choose_target(item_id, character_id)
	_hint_label.text = message


func _use_key_item(item_id: String) -> void:
	match _get_use_action(item_id):
		"":
			return
		ACTION_FIRMAMENT_TABLET:
			if not EventBus.firmament_tablet_requested.has_connections():
				return
			_is_waiting_for_tablet = true
			hide()
			EventBus.firmament_tablet_requested.emit()
		ACTION_WORLD_MAP:
			if not world_map_requested.has_connections():
				return
			hide()
			world_map_requested.emit()
		ACTION_RETURN_HOME:
			_request_return_home()
		_:
			push_warning("InventoryUI: use_action milik '%s' tidak dikenal." % item_id)


## Di tempat yang melarangnya (`blocks_return` di `waystones.json`) hanya alasannya yang ditulis.
func _request_return_home() -> void:
	var map: WorldMap = get_tree().current_scene as WorldMap
	if map == null or not return_home_requested.has_connections():
		return
	var reason: String = WaystoneRules.get_return_block(map.map_id)
	if not reason.is_empty():
		_hint_label.text = reason
		return
	hide()
	return_home_requested.emit()


func _on_event_bus_firmament_tablet_closed() -> void:
	if _is_waiting_for_tablet:
		_is_waiting_for_tablet = false
		resume()


## Tampil lagi di baris yang tadi dipilih, setelah layar yang dibuka Key Item ditutup.
func resume() -> void:
	show()
	_entry_button.grab_focus()


# --- Bantuan ---

func _create_button(parent: Container) -> Button:
	var button: Button = Button.new()
	button.theme_type_variation = COMPACT_STYLE
	button.alignment = HORIZONTAL_ALIGNMENT_LEFT
	button.add_theme_font_size_override(&"font_size", FONT_SIZE)
	parent.add_child(button)
	return button


## Bisa dipanggil dari sinyal tombol di dalamnya, jadi penghapusannya ditunda.
func _clear_children(container: Container) -> void:
	for child: Node in container.get_children():
		container.remove_child(child)
		child.queue_free()


func _describe_target(character_id: String) -> String:
	var state: GameState.CharacterState = GameState.get_character_state(character_id)
	return _get_text("target").format({
		"name": _get_character_name(character_id),
		"hp": state.current_hp,
		"max_hp": GameState.get_total_stats(state)["hp"],
		"charges": "/".join(PackedStringArray(state.spell_charges.map(str)))})


func _format_entry(entry_name: String, count: int) -> String:
	return _get_text("entry").format({"name": entry_name, "count": count})


func _format_worn(entry_name: String, character_id: String) -> String:
	return _get_text("worn_entry").format(
		{"name": entry_name, "character": _get_character_name(character_id)})


func _is_for_all(item_id: String) -> bool:
	return DataManager.read_string(
		DataManager.get_item(item_id), "target", "") == GameState.TARGET_ALL_ALLIES


func _get_use_action(item_id: String) -> String:
	return DataManager.read_optional_string(DataManager.get_item(item_id), "use_action")


func _get_item_name(item_id: String) -> String:
	return DataManager.read_string(DataManager.get_item(item_id), "name", item_id)


func _get_item_description(item_id: String) -> String:
	return DataManager.read_string(DataManager.get_item(item_id), "description", "")


func _get_character_name(character_id: String) -> String:
	if character_id.is_empty():
		return ""
	return DataManager.read_string(
		DataManager.get_character(character_id), "name", character_id)


func _get_texts() -> Dictionary:
	return DataManager.get_entry("menu_text", "inventory")


func _get_text(key: String) -> String:
	return DataManager.read_string(_get_texts(), key, "")
