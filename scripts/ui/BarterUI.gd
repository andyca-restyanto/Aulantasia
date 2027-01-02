class_name BarterUI
extends CanvasLayer
## Lapak tukar Rikkit di markas (aksi dialog `open_barter`, `EventBus.barter_requested`): daftar kiri berisi
## bagian set di tas pemain, daftar kanan bagian yang bisa diminta, dan di antaranya tanda tukar beserta
## kedua pilihan dan tombol Tukar. Permainan dijeda selama terbuka.
##
## Aturannya di GameState (`get_barter_inventory()`, `get_barter_offers()`, `get_barter_wishes()`,
## `barter_gear()`), teksnya `barter` di `menu_text.json`.

const BUTTON_HEIGHT: float = 84.0
const SELECTED_VARIATION: StringName = &"SelectedCardButton"

var _was_paused: bool = false
## Bagian yang diberikan dan yang diminta; kosong selama belum dipilih.
var _given_id: String = ""
var _wanted_id: String = ""

@onready var _title_label: Label = %TitleLabel
@onready var _close_button: Button = %CloseButton
@onready var _given_title: Label = %GivenTitle
@onready var _wanted_title: Label = %WantedTitle
@onready var _given_list: VBoxContainer = %GivenList
@onready var _wanted_list: VBoxContainer = %WantedList
@onready var _given_label: Label = %GivenLabel
@onready var _sign_label: Label = %SignLabel
@onready var _arrow_label: Label = %ArrowLabel
@onready var _wanted_label: Label = %WantedLabel
@onready var _trade_button: Button = %TradeButton
@onready var _hint_label: Label = %HintLabel


func _ready() -> void:
	hide()
	_close_button.pressed.connect(close)
	_trade_button.pressed.connect(_on_trade_button_pressed)
	EventBus.barter_requested.connect(open)
	if get_tree().current_scene == self:
		open()


func _exit_tree() -> void:
	if visible:
		get_tree().paused = _was_paused


func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	get_viewport().set_input_as_handled()
	if event.is_action_pressed(&"ui_cancel") or event.is_action_pressed(&"open_menu"):
		close()


func open() -> void:
	if visible:
		return
	_given_id = ""
	_wanted_id = ""
	_title_label.text = _get_text("title")
	_close_button.text = _get_text("close")
	_given_title.text = _get_text("given_title")
	_wanted_title.text = _get_text("wanted_title")
	_sign_label.text = _get_text("sign")
	_arrow_label.text = _get_text("arrow")
	_trade_button.text = _get_text("trade")
	_was_paused = get_tree().paused
	get_tree().paused = true
	show()
	_refresh()
	_hint_label.text = _get_text("empty" if GameState.get_barter_offers().is_empty() else "hint")
	_focus_first(_given_list)


func close() -> void:
	if not visible:
		return
	hide()
	get_tree().paused = _was_paused


## Menyusun ulang kedua daftar dan pilihan di tengah.
func _refresh() -> void:
	var offers: Array[String] = GameState.get_barter_offers()
	if not offers.has(_given_id):
		_given_id = ""
	if _wanted_id == _given_id:
		_wanted_id = ""
	_clear(_given_list)
	for item_id: String in GameState.get_barter_inventory():
		var can_give: bool = offers.has(item_id)
		_add_button(
			_given_list, item_id, "item" if can_give else "item_single", item_id == _given_id,
			_on_given_pressed.bind(item_id)).disabled = not can_give
	_clear(_wanted_list)
	for item_id: String in GameState.get_barter_wishes(_given_id):
		_add_button(
			_wanted_list, item_id, "item", item_id == _wanted_id,
			_on_wanted_pressed.bind(item_id)).disabled = offers.is_empty()
	_given_label.text = _get_choice_text(_given_id)
	_wanted_label.text = _get_choice_text(_wanted_id)
	_trade_button.disabled = _given_id.is_empty() or _wanted_id.is_empty()
	for button: Button in _get_buttons():
		button.focus_mode = Control.FOCUS_NONE if button.disabled else Control.FOCUS_ALL


func _clear(list: VBoxContainer) -> void:
	for child: Node in list.get_children():
		list.remove_child(child)
		child.queue_free()


func _get_buttons() -> Array[Button]:
	var buttons: Array[Button] = [_trade_button]
	for child: Node in _given_list.get_children() + _wanted_list.get_children():
		buttons.append(child as Button)
	return buttons


func _add_button(
		list: VBoxContainer, item_id: String, text_key: String, is_selected: bool,
		on_pressed: Callable) -> Button:
	var button: Button = Button.new()
	button.name = item_id
	button.text = _get_text(text_key).format({
		"name": _get_item_name(item_id),
		"count": GameState.get_owned_piece_count(item_id),
		"bonus": GearText.describe_bonus(DataManager.get_item(item_id))})
	button.custom_minimum_size.y = BUTTON_HEIGHT
	button.alignment = HORIZONTAL_ALIGNMENT_LEFT
	button.add_theme_font_size_override(&"font_size", 24)
	if is_selected:
		button.theme_type_variation = SELECTED_VARIATION
	button.pressed.connect(on_pressed)
	list.add_child(button)
	return button


## Sorotan ke pilihan yang aktif di daftar itu, atau tombol pertamanya; bila kosong ke tombol Kembali.
func _focus_first(list: VBoxContainer, item_id: String = "") -> void:
	var target: Button = _close_button
	for child: Node in list.get_children():
		var button: Button = child as Button
		if button.disabled:
			continue
		if target == _close_button or String(button.name) == item_id:
			target = button
	target.grab_focus()


func _get_choice_text(item_id: String) -> String:
	return _get_text("no_choice") if item_id.is_empty() else _get_item_name(item_id)


func _get_item_name(item_id: String) -> String:
	return DataManager.read_string(DataManager.get_item(item_id), "name", item_id)


func _get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "barter"), key, "")


func _on_given_pressed(item_id: String) -> void:
	_given_id = item_id
	_refresh()
	_hint_label.text = _get_text("choose_wish").format({"given": _get_item_name(item_id)})
	_focus_next()


func _on_wanted_pressed(item_id: String) -> void:
	_wanted_id = item_id
	_refresh()
	_hint_label.text = _get_text("hint" if _given_id.is_empty() else "confirm")
	_focus_next()


## Sorotan pindah ke langkah yang belum selesai: daftar kiri, daftar kanan, lalu tombol Tukar.
func _focus_next() -> void:
	if _given_id.is_empty():
		_focus_first(_given_list)
	elif _wanted_id.is_empty():
		_focus_first(_wanted_list)
	else:
		_trade_button.grab_focus()


func _on_trade_button_pressed() -> void:
	var given_name: String = _get_item_name(_given_id)
	var wanted_name: String = _get_item_name(_wanted_id)
	if not GameState.barter_gear(_given_id, _wanted_id):
		return
	_given_id = ""
	_wanted_id = ""
	_refresh()
	_hint_label.text = _get_text("done").format({"given": given_name, "wanted": wanted_name})
	_focus_first(_given_list)
