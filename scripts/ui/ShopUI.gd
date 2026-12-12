class_name ShopUI
extends CanvasLayer
## Toko perlengkapan dan item: beli dan jual, dibuka lewat `EventBus.shop_requested`.
##
## Nama dan isi toko berasal dari `shop` milik NPC di `npcs.json`, harga dari
## `items_equip.json`, dan semua teks dari `menu_text.json`.

enum Mode { BUY, SELL }

const COMPACT_STYLE: StringName = &"CompactButton"
const SELECTED_STYLE: StringName = &"SelectedCardButton"
const FONT_SIZE: int = 24
const CHANGED_COLOR: Color = Color(0.6, 0.95, 0.65)
const LOCKED_COLOR: Color = Color(0.55, 0.55, 0.62)

## NPC pemilik toko bila scene ini dijalankan sendirian (F6).
@export var preview_npc_id: String = ""

var _shop: Dictionary = {}
var _mode: Mode = Mode.BUY
var _selected_id: String = ""
## ID item -> tombolnya di daftar.
var _item_buttons: Dictionary[String, Button] = {}

@onready var _title_label: Label = %TitleLabel
@onready var _buy_tab: Button = %BuyTab
@onready var _sell_tab: Button = %SellTab
@onready var _potch_label: Label = %PotchLabel
@onready var _close_button: Button = %CloseButton
@onready var _item_list: VBoxContainer = %ItemList
@onready var _empty_label: Label = %EmptyLabel
@onready var _detail: Control = %Detail
@onready var _name_label: Label = %NameLabel
@onready var _bonus_label: Label = %BonusLabel
@onready var _description_label: Label = %DescriptionLabel
@onready var _members_title_label: Label = %MembersTitleLabel
@onready var _member_list: VBoxContainer = %MemberList
@onready var _hint_label: Label = %HintLabel
@onready var _confirm_button: Button = %ConfirmButton


func _ready() -> void:
	hide()
	_buy_tab.text = _get_text("buy")
	_sell_tab.text = _get_text("sell")
	_close_button.text = _get_text("close")
	_empty_label.text = _get_text("nothing_to_sell")
	_members_title_label.text = _get_text("members_title")
	_buy_tab.pressed.connect(_set_mode.bind(Mode.BUY))
	_sell_tab.pressed.connect(_set_mode.bind(Mode.SELL))
	_close_button.pressed.connect(close)
	_confirm_button.pressed.connect(_on_confirm_button_pressed)
	EventBus.shop_requested.connect(_on_event_bus_shop_requested)
	if get_tree().current_scene == self and not preview_npc_id.is_empty():
		open(preview_npc_id)


func _exit_tree() -> void:
	if visible:
		get_tree().paused = false


func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	if event.is_action_pressed(&"ui_cancel"):
		# Dari tombol konfirmasi kembali dulu ke daftar.
		if _confirm_button.has_focus():
			_item_buttons[_selected_id].grab_focus()
		else:
			close()
	elif event.is_action_pressed(&"open_menu"):
		close()
	else:
		return
	get_viewport().set_input_as_handled()


## Mengembalikan `false` jika toko sudah terbuka, permainan dijeda menu lain,
## atau NPC itu tidak punya toko.
func open(npc_id: String) -> bool:
	if visible or get_tree().paused:
		return false
	var shop: Dictionary = DataManager.read_dict(DataManager.get_entry("npcs", npc_id), "shop")
	if shop.is_empty():
		return false
	_shop = shop
	_title_label.text = DataManager.read_string(shop, "name", "")
	get_tree().paused = true
	show()
	_set_mode(Mode.BUY)
	return true


func close() -> void:
	if not visible:
		return
	hide()
	get_tree().paused = false


# --- Daftar item ---

func _set_mode(mode: Mode) -> void:
	_mode = mode
	_buy_tab.theme_type_variation = SELECTED_STYLE if mode == Mode.BUY else COMPACT_STYLE
	_sell_tab.theme_type_variation = SELECTED_STYLE if mode == Mode.SELL else COMPACT_STYLE
	_build_list(0)


## Membangun ulang daftar, lalu memfokuskan item di urutan `focus_index` (atau yang terakhir).
func _build_list(focus_index: int) -> void:
	for button: Button in _item_buttons.values():
		# Bisa dipanggil dari sinyal tombol ini sendiri, jadi penghapusannya ditunda.
		_item_list.remove_child(button)
		button.queue_free()
	_item_buttons.clear()
	_selected_id = ""
	var item_ids: Array[String] = _get_item_ids()
	for item_id: String in item_ids:
		var button: Button = Button.new()
		button.theme_type_variation = COMPACT_STYLE
		button.alignment = HORIZONTAL_ALIGNMENT_LEFT
		button.add_theme_font_size_override("font_size", FONT_SIZE)
		button.focus_entered.connect(_show_item.bind(item_id))
		button.mouse_entered.connect(button.grab_focus)
		button.pressed.connect(_on_item_button_pressed)
		_item_list.add_child(button)
		_item_buttons[item_id] = button
	_refresh_labels()
	_empty_label.visible = item_ids.is_empty()
	_detail.visible = not item_ids.is_empty()
	if item_ids.is_empty():
		_sell_tab.grab_focus()
	else:
		_item_buttons[item_ids[mini(focus_index, item_ids.size() - 1)]].grab_focus()


func _get_item_ids() -> Array[String]:
	var item_ids: Array[String] = []
	if _mode == Mode.BUY:
		item_ids.assign(DataManager.read_array(_shop, "item_ids"))
		return item_ids
	for category: String in [GameState.CATEGORY_CONSUMABLE, GameState.CATEGORY_EQUIPMENT]:
		item_ids.append_array(GameState.get_owned_item_ids(category).filter(
			func(item_id: String) -> bool: return _get_price(item_id) > 0))
	return item_ids


func _refresh_labels() -> void:
	_potch_label.text = _get_text("potch").format({"amount": GameState.potch})
	for item_id: String in _item_buttons:
		_item_buttons[item_id].text = _get_text("item").format({
			"name": _get_item_name(item_id),
			"price": _get_price(item_id),
			"owned": GameState.get_item_count(item_id)})


func _get_price(item_id: String) -> int:
	return DataManager.read_int(
		DataManager.get_item(item_id), "buy_price" if _mode == Mode.BUY else "sell_price", 0)


# --- Rincian ---

func _show_item(item_id: String) -> void:
	_selected_id = item_id
	for other: String in _item_buttons:
		_item_buttons[other].theme_type_variation = (
			SELECTED_STYLE if other == item_id else COMPACT_STYLE)
	var item: Dictionary = DataManager.get_item(item_id)
	_name_label.text = _get_item_name(item_id)
	_bonus_label.text = GearText.describe_bonus(item)
	_bonus_label.visible = not _bonus_label.text.is_empty()
	_description_label.text = DataManager.read_string(item, "description", "")
	_show_members(item_id, item)
	_refresh_confirm()


func _refresh_confirm() -> void:
	var is_buying: bool = _mode == Mode.BUY
	var price: int = _get_price(_selected_id)
	_confirm_button.disabled = is_buying and GameState.potch < price
	_confirm_button.text = _get_text("confirm_buy" if is_buying else "confirm_sell").format(
		{"price": price})
	if _confirm_button.disabled:
		_hint_label.text = _get_text("hint_potch")
	else:
		_hint_label.text = _get_text("hint_buy" if is_buying else "hint_sell")


## Untuk perlengkapan: siapa yang bisa memakainya dan perubahan statistiknya.
func _show_members(item_id: String, item: Dictionary) -> void:
	for label: Node in _member_list.get_children():
		_member_list.remove_child(label)
		label.queue_free()
	var slot_name: String = DataManager.read_optional_string(item, "slot")
	_members_title_label.visible = not slot_name.is_empty()
	if slot_name.is_empty():
		return
	for character_id: String in GameState.active_party + GameState.reserve_party:
		var data: Dictionary = DataManager.get_character(character_id)
		var changes: String = _get_text("member_locked")
		var color: Color = LOCKED_COLOR
		if GearRules.can_equip(data, item, slot_name):
			var level: int = GameState.get_character_state(character_id).level
			var gear: Dictionary[String, String] = (
				GameState.get_character_state(character_id).equipped_gear)
			var new_gear: Dictionary[String, String] = gear.duplicate()
			new_gear[slot_name] = item_id
			changes = GearText.describe_changes(data, level, gear, new_gear)
			color = CHANGED_COLOR
			if changes.is_empty():
				changes = _get_text("member_same")
				color = Color.WHITE
		var label: Label = Label.new()
		label.text = _get_text("member").format({
			"name": DataManager.read_string(data, "name", character_id), "changes": changes})
		label.add_theme_font_size_override("font_size", FONT_SIZE)
		label.add_theme_color_override("font_color", color)
		_member_list.add_child(label)


func _get_item_name(item_id: String) -> String:
	return DataManager.read_string(DataManager.get_item(item_id), "name", item_id)


func _get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "shop"), key, "")


# --- Sinyal ---

func _on_item_button_pressed() -> void:
	if not _confirm_button.disabled:
		_confirm_button.grab_focus()


func _on_confirm_button_pressed() -> void:
	if _mode == Mode.BUY:
		_buy(_selected_id)
	else:
		_sell(_selected_id)


func _buy(item_id: String) -> void:
	if not GameState.buy_item(item_id):
		return
	_refresh_labels()
	_refresh_confirm()
	# Tombol yang mati tidak bisa memegang fokus.
	if _confirm_button.disabled:
		_item_buttons[item_id].grab_focus()
	var is_gear: bool = DataManager.get_item(item_id).has("slot")
	_hint_label.text = _get_text("hint_bought_gear" if is_gear else "hint_bought").format(
		{"name": _get_item_name(item_id)})


func _sell(item_id: String) -> void:
	if not GameState.sell_item(item_id):
		return
	if GameState.get_item_count(item_id) > 0:
		_refresh_labels()
	else:
		_build_list(_item_buttons.keys().find(item_id))
	_hint_label.text = _get_text("hint_sold").format({"name": _get_item_name(item_id)})


## Ditunda agar dialog yang meminta toko sempat ditutup lebih dulu.
func _on_event_bus_shop_requested(npc_id: String) -> void:
	open.call_deferred(npc_id)
