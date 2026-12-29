class_name ShopUI
extends CanvasLayer
## Toko desa, dibuka lewat `EventBus.shop_requested`, dengan tiga mode menurut fasilitasnya:
## - `item_shop`: beli dan jual consumable
## - `armor_shop`: beli dan jual perlengkapan, dengan perbandingan statistik tiap anggota
## - `rune_shop`: beli Rune, serta memasang dan melepasnya lewat RunePanel
##
## Saat membeli, jumlahnya dipilih di baris jumlah (tombol -/+, atau kiri/kanan selagi tombol Beli
## terpilih). Batasnya dari `ShopRules` (Potch, batas sekali beli, batas simpan).
##
## Nama dan isi toko dari `shops.json`, harga dari `items_equip.json` dan `runes.json`, dan
## semua teks dari `menu_text.json`.

enum Mode { BUY, SELL, EQUIP_RUNE }

const RUNE_SHOP: String = "rune_shop"
const COMPACT_STYLE: StringName = &"CompactButton"
const SELECTED_STYLE: StringName = &"SelectedCardButton"
const FONT_SIZE: int = 24
## Baris anggota lebih kecil supaya delapan orang (party dan cadangan) muat tanpa digulir.
const MEMBER_FONT_SIZE: int = 21
const MEMBER_NAME_WIDTH: float = 190.0
const MEMBER_WORN_WIDTH: float = 240.0
const BETTER_COLOR: Color = Color(0.6, 0.95, 0.65)
const WORSE_COLOR: Color = Color(1.0, 0.55, 0.45)
const LOCKED_COLOR: Color = Color(0.55, 0.55, 0.62)

## Toko yang dibuka bila scene ini dijalankan sendirian (F6).
@export var preview_town_id: String = ""
@export var preview_facility_id: String = ""

## Kategori inventori yang diperjualbelikan di tiap toko. Toko Rune punya stoknya sendiri.
var _sell_categories: Dictionary[String, String] = {
	"item_shop": GameState.CATEGORY_CONSUMABLE,
	"armor_shop": GameState.CATEGORY_EQUIPMENT,
}
var _facility_id: String = ""
var _stock: Array[String] = []
var _mode: Mode = Mode.BUY
var _selected_id: String = ""
## Jumlah yang akan dibeli untuk `_selected_id`; kembali ke 1 tiap ganti barang.
var _quantity: int = 1
## ID item -> tombolnya di daftar.
var _item_buttons: Dictionary[String, Button] = {}

@onready var _title_label: Label = %TitleLabel
@onready var _buy_tab: Button = %BuyTab
@onready var _sell_tab: Button = %SellTab
@onready var _potch_label: Label = %PotchLabel
@onready var _close_button: Button = %CloseButton
@onready var _body: Control = %Body
@onready var _rune_panel: RunePanel = %RunePanel
@onready var _item_list: VBoxContainer = %ItemList
@onready var _empty_label: Label = %EmptyLabel
@onready var _detail: Control = %Detail
@onready var _name_label: Label = %NameLabel
@onready var _bonus_label: Label = %BonusLabel
@onready var _description_label: Label = %DescriptionLabel
@onready var _members_title_label: Label = %MembersTitleLabel
@onready var _member_list: VBoxContainer = %MemberList
@onready var _hint_label: Label = %HintLabel
@onready var _quantity_row: HBoxContainer = %QuantityRow
@onready var _quantity_title: Label = %QuantityTitle
@onready var _minus_button: Button = %MinusButton
@onready var _quantity_label: Label = %QuantityLabel
@onready var _plus_button: Button = %PlusButton
@onready var _confirm_button: Button = %ConfirmButton


func _ready() -> void:
	hide()
	_buy_tab.text = _get_text("buy")
	_close_button.text = _get_text("close")
	_empty_label.text = _get_text("nothing_to_sell")
	_buy_tab.pressed.connect(_set_mode.bind(Mode.BUY))
	_sell_tab.pressed.connect(_on_sell_tab_pressed)
	_close_button.pressed.connect(close)
	_confirm_button.pressed.connect(_on_confirm_button_pressed)
	_confirm_button.gui_input.connect(_on_confirm_button_gui_input)
	_minus_button.pressed.connect(_change_quantity.bind(-1))
	_plus_button.pressed.connect(_change_quantity.bind(1))
	EventBus.shop_requested.connect(_on_event_bus_shop_requested)
	if get_tree().current_scene == self:
		open(preview_town_id, preview_facility_id)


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
		elif _mode != Mode.EQUIP_RUNE or not _rune_panel.go_back():
			close()
	elif event.is_action_pressed(&"open_menu"):
		close()
	else:
		return
	get_viewport().set_input_as_handled()


## Mengembalikan `false` jika toko sudah terbuka, permainan dijeda menu lain,
## atau tokonya tidak ada di `shops.json`.
func open(town_id: String, facility_id: String) -> bool:
	if visible or get_tree().paused:
		return false
	var shop: Dictionary = DataManager.read_dict(
		DataManager.get_entry("shops", town_id), facility_id)
	if shop.is_empty():
		return false
	_facility_id = facility_id
	_stock = _get_stock(town_id, shop)
	_title_label.text = DataManager.read_string(shop, "name", "")
	_sell_tab.text = _get_text("equip_rune" if _is_rune_shop() else "sell")
	get_tree().paused = true
	show()
	_set_mode(Mode.BUY)
	return true


func close() -> void:
	if not visible:
		return
	hide()
	get_tree().paused = false


## Dagangan toko ini. Barang yang bukan jenisnya (mis. perlengkapan di toko item) dilewati.
func _get_stock(town_id: String, shop: Dictionary) -> Array[String]:
	var stock: Array[String] = []
	var goods: Array = DataManager.read_array(
		shop, "rune_ids" if _is_rune_shop() else "item_ids").duplicate()
	# Barang bawaan rekrutan yang mengambil alih toko ini (`successor`, mis. Dagna di toko Rune markas).
	if shop.has("successor_ids") and GameState.is_recruited(
			DataManager.read_optional_string(shop, "successor")):
		goods.append_array(DataManager.read_array(shop, "successor_ids"))
	# Dagangan yang baru ada setelah syarat ceritanya terpenuhi (`later_stock`).
	for entry: Variant in shop.get("later_stock", []):
		var extra: Dictionary = entry if entry is Dictionary else {}
		if GameState.is_condition_met(DataManager.read_dict(extra, "condition")):
			goods.append_array(DataManager.read_array(
				extra, "rune_ids" if _is_rune_shop() else "item_ids"))
	for goods_id: String in goods:
		if _is_sold_here(goods_id):
			stock.append(goods_id)
		else:
			push_warning("ShopUI: '%s' bukan dagangan %s %s." % [goods_id, town_id, _facility_id])
	return stock


func _is_sold_here(goods_id: String) -> bool:
	if _is_rune_shop():
		return DataManager.has_entry("runes", goods_id) and not RuneRules.is_shop_excluded(goods_id)
	return (
		DataManager.has_entry(DataManager.ITEM_TABLE, goods_id)
		and DataManager.read_string(DataManager.get_item(goods_id), "category", "")
		== _sell_categories[_facility_id])


func _is_rune_shop() -> bool:
	return _facility_id == RUNE_SHOP


# --- Daftar item ---

func _set_mode(mode: Mode) -> void:
	_mode = mode
	_buy_tab.theme_type_variation = SELECTED_STYLE if mode == Mode.BUY else COMPACT_STYLE
	_sell_tab.theme_type_variation = COMPACT_STYLE if mode == Mode.BUY else SELECTED_STYLE
	_body.visible = mode != Mode.EQUIP_RUNE
	_rune_panel.visible = mode == Mode.EQUIP_RUNE
	if mode == Mode.EQUIP_RUNE:
		_rune_panel.open()
	else:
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
	if _mode == Mode.BUY:
		return _stock
	return GameState.get_owned_item_ids(_sell_categories[_facility_id]).filter(
		func(item_id: String) -> bool: return _get_price(item_id) > 0)


func _refresh_labels() -> void:
	_potch_label.text = _get_text("potch").format({"amount": GameState.potch})
	for item_id: String in _item_buttons:
		_item_buttons[item_id].text = _get_text("item").format({
			"name": _get_item_name(item_id),
			"price": _get_price(item_id),
			"owned": _get_owned_count(item_id)})


func _get_price(item_id: String) -> int:
	return DataManager.read_int(
		_get_goods(item_id), "buy_price" if _mode == Mode.BUY else "sell_price", 0)


## Entri item, atau entri Rune di toko Rune.
func _get_goods(item_id: String) -> Dictionary:
	return DataManager.get_rune(item_id) if _is_rune_shop() else DataManager.get_item(item_id)


func _get_owned_count(item_id: String) -> int:
	return (
		GameState.get_stashed_rune_count(item_id) if _is_rune_shop()
		else GameState.get_item_count(item_id))


# --- Rincian ---

func _show_item(item_id: String) -> void:
	if item_id != _selected_id:
		_quantity = 1
	_selected_id = item_id
	for other: String in _item_buttons:
		_item_buttons[other].theme_type_variation = (
			SELECTED_STYLE if other == item_id else COMPACT_STYLE)
	var item: Dictionary = _get_goods(item_id)
	_name_label.text = _get_item_name(item_id)
	_bonus_label.text = (
		RuneText.describe_element(item) if _is_rune_shop() else GearText.describe_bonus(item))
	_bonus_label.visible = not _bonus_label.text.is_empty()
	_description_label.text = DataManager.read_string(item, "description", "")
	_clear_details()
	if _is_rune_shop():
		_show_spells(item)
	elif item.has("slot"):
		_show_members(item_id, item)
	_refresh_confirm()


func _refresh_confirm() -> void:
	var is_buying: bool = _mode == Mode.BUY
	var price: int = _get_price(_selected_id)
	_quantity_row.visible = is_buying
	if not is_buying:
		_confirm_button.disabled = false
		_confirm_button.text = _get_text("confirm_sell").format({"price": price})
		_hint_label.text = _get_text("hint_sell")
		return
	var owned: int = _get_owned_count(_selected_id)
	var limit: int = ShopRules.get_buy_limit(price, owned, GameState.potch)
	_quantity = clampi(_quantity, 1, maxi(limit, 1))
	# Hanya angkanya; total harganya ada di tombol Beli.
	_quantity_title.text = _get_text("quantity")
	_quantity_label.text = str(_quantity)
	_minus_button.disabled = _quantity <= 1
	_plus_button.disabled = _quantity >= limit
	var reason: String = ShopRules.get_block_reason(price, owned, GameState.potch, _quantity)
	_confirm_button.disabled = not reason.is_empty()
	_confirm_button.text = _get_text("confirm_buy").format(
		{"amount": _quantity, "price": price * _quantity})
	# Tanpa petunjuk tombol saat membeli; hanya peringatan (Potch kurang, tas penuh) yang tampil.
	_hint_label.text = (
		"" if reason.is_empty()
		else _get_text(reason).format({"max": ShopRules.get_max_owned()}))


## Mengubah jumlah beli sebanyak `step`, tetap di antara 1 dan batas `ShopRules`.
func _change_quantity(step: int) -> void:
	if _mode != Mode.BUY or _selected_id.is_empty():
		return
	var limit: int = ShopRules.get_buy_limit(
		_get_price(_selected_id), _get_owned_count(_selected_id), GameState.potch)
	var new_quantity: int = clampi(_quantity + step, 1, maxi(limit, 1))
	if new_quantity == _quantity:
		return
	_quantity = new_quantity
	_refresh_confirm()


func _clear_details() -> void:
	_members_title_label.hide()
	for label: Node in _member_list.get_children():
		_member_list.remove_child(label)
		label.queue_free()


func _add_detail(text: String, color: Color) -> void:
	_add_label(_member_list, text, color, FONT_SIZE)


## Satu baris anggota: nama, perubahan statistik, lalu perlengkapan yang dipakainya sekarang.
func _add_member(member_name: String, changes: String, worn: String, color: Color) -> void:
	var row: HBoxContainer = HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	_member_list.add_child(row)
	_add_label(row, member_name, color, MEMBER_FONT_SIZE).custom_minimum_size.x = MEMBER_NAME_WIDTH
	_add_label(row, changes, color, MEMBER_FONT_SIZE).size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_add_label(row, worn, LOCKED_COLOR, MEMBER_FONT_SIZE).custom_minimum_size.x = MEMBER_WORN_WIDTH


func _add_label(parent: Container, text: String, color: Color, font_size: int) -> Label:
	var label: Label = Label.new()
	label.text = text
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	parent.add_child(label)
	return label


func _show_spells(rune: Dictionary) -> void:
	var spells: PackedStringArray = RuneText.describe_spells(rune)
	_members_title_label.text = _get_text("spells_title")
	_members_title_label.visible = not spells.is_empty()
	for line: String in spells:
		_add_detail(line, Color.WHITE)


## Siapa yang bisa memakai perlengkapan ini, yang dipakainya sekarang, dan perubahan statistiknya.
func _show_members(item_id: String, item: Dictionary) -> void:
	var slot_name: String = DataManager.read_string(item, "slot", "")
	_members_title_label.text = _get_text("members_title")
	_members_title_label.show()
	for character_id: String in GameState.active_party + GameState.reserve_party:
		var data: Dictionary = DataManager.get_character(character_id)
		var changes: String = _get_text("member_locked")
		var worn: String = ""
		var color: Color = LOCKED_COLOR
		if GearRules.can_equip(data, item, slot_name):
			var level: int = GameState.get_character_state(character_id).level
			var gear: Dictionary[String, String] = (
				GameState.get_character_state(character_id).equipped_gear)
			var new_gear: Dictionary[String, String] = gear.duplicate()
			new_gear[slot_name] = item_id
			changes = GearText.describe_changes(data, level, gear, new_gear)
			color = _get_change_color(data, level, gear, new_gear)
			if changes.is_empty():
				changes = _get_text("member_same")
			if not gear[slot_name].is_empty():
				worn = _get_text("member_worn").format({"item": _get_item_name(gear[slot_name])})
		_add_member(DataManager.read_string(data, "name", character_id), changes, worn, color)


## Hijau bila jumlah statistiknya naik, merah bila turun.
func _get_change_color(
		data: Dictionary, level: int, old_gear: Dictionary[String, String],
		new_gear: Dictionary[String, String]) -> Color:
	var difference: int = 0
	for value: int in GearRules.get_total_stats(data, level, new_gear).values():
		difference += value
	for value: int in GearRules.get_total_stats(data, level, old_gear).values():
		difference -= value
	if difference == 0:
		return Color.WHITE
	return BETTER_COLOR if difference > 0 else WORSE_COLOR


func _get_item_name(item_id: String) -> String:
	return DataManager.read_string(_get_goods(item_id), "name", item_id)


func _get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "shop"), key, "")


# --- Sinyal ---

func _on_sell_tab_pressed() -> void:
	_set_mode(Mode.EQUIP_RUNE if _is_rune_shop() else Mode.SELL)


func _on_item_button_pressed() -> void:
	if not _confirm_button.disabled:
		_confirm_button.grab_focus()


## Kiri/kanan selagi tombol Beli terpilih mengubah jumlah, bukan memindah fokus.
func _on_confirm_button_gui_input(event: InputEvent) -> void:
	if _mode != Mode.BUY:
		return
	if event.is_action_pressed(&"ui_left", true):
		_change_quantity(-1)
	elif event.is_action_pressed(&"ui_right", true):
		_change_quantity(1)
	else:
		return
	_confirm_button.accept_event()


func _on_confirm_button_pressed() -> void:
	if _mode == Mode.BUY:
		_buy(_selected_id)
	else:
		_sell(_selected_id)


func _buy(item_id: String) -> void:
	var amount: int = _quantity
	var is_bought: bool = (
		GameState.buy_rune(item_id, amount) if _is_rune_shop()
		else GameState.buy_item(item_id, amount))
	if not is_bought:
		_refresh_confirm()
		return
	_quantity = 1
	_refresh_labels()
	_refresh_confirm()
	# Tombol yang mati tidak bisa memegang fokus.
	if _confirm_button.disabled:
		_item_buttons[item_id].grab_focus()
	var hint_key: String = "hint_bought"
	if _is_rune_shop():
		hint_key = "hint_bought_rune"
	elif _get_goods(item_id).has("slot"):
		hint_key = "hint_bought_gear"
	_hint_label.text = _get_text(hint_key).format(
		{"name": _get_item_name(item_id), "amount": amount})


func _sell(item_id: String) -> void:
	if not GameState.sell_item(item_id):
		return
	if GameState.get_item_count(item_id) > 0:
		_refresh_labels()
	else:
		_build_list(_item_buttons.keys().find(item_id))
	_hint_label.text = _get_text("hint_sold").format({"name": _get_item_name(item_id)})


## Ditunda agar dialog yang meminta toko sempat ditutup lebih dulu.
func _on_event_bus_shop_requested(town_id: String, facility_id: String) -> void:
	open.call_deferred(town_id, facility_id)
