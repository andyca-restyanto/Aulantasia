class_name WaystoneUI
extends CanvasLayer
## Daftar kota tujuan Batu Jalan di markas. Hanya dibuka lewat Nahla (aksi dialog `open_waystone_travel`,
## `EventBus.waystone_travel_requested`); permainan dijeda selama terbuka.
##
## Isinya dari WaystoneRules, teksnya `waystone` di `menu_text.json`.
##
## Lift Gimble (aksi `open_castle_lift`) memakai layar yang sama dengan daftar lantai dari
## `CastleRules.get_lift_stops()` dan teks `castle_lift`.

const BUTTON_SIZE: Vector2 = Vector2(420.0, 60.0)
const REGION_COLOR: Color = Color(0.98, 0.83, 0.5)
const REGION_FONT_SIZE: int = 30

const TRAVEL_TEXT: String = "waystone"
const LIFT_TEXT: String = "castle_lift"

var _was_paused: bool = false
## Kelompok teks `menu_text.json` untuk daftar yang sedang dibuka.
var _text_key: String = TRAVEL_TEXT

@onready var _title_label: Label = %TitleLabel
@onready var _hint_label: Label = %HintLabel
@onready var _close_button: Button = %CloseButton
@onready var _list: VBoxContainer = %List


func _ready() -> void:
	hide()
	_close_button.pressed.connect(close)
	EventBus.waystone_travel_requested.connect(open)
	EventBus.castle_lift_requested.connect(open.bind(LIFT_TEXT))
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


func open(text_key: String = TRAVEL_TEXT) -> void:
	if visible:
		return
	_text_key = text_key
	_title_label.text = _get_text("title")
	_close_button.text = _get_text("close")
	_was_paused = get_tree().paused
	get_tree().paused = true
	var first_button: Button = _refresh()
	_hint_label.text = _get_text("empty" if first_button == null else "hint")
	show()
	(_close_button if first_button == null else first_button).grab_focus()


func close() -> void:
	if not visible:
		return
	hide()
	get_tree().paused = _was_paused


## Menyusun ulang daftarnya; mengembalikan tombol pertama.
func _refresh() -> Button:
	for child: Node in _list.get_children():
		_list.remove_child(child)
		child.queue_free()
	if _text_key == LIFT_TEXT:
		return _add_lift_stops()
	var first_button: Button = null
	for region: Dictionary in WaystoneRules.get_open_regions():
		var label: Label = Label.new()
		label.text = region["name"]
		label.add_theme_color_override(&"font_color", REGION_COLOR)
		label.add_theme_font_size_override(&"font_size", REGION_FONT_SIZE)
		_list.add_child(label)
		var grid: HFlowContainer = HFlowContainer.new()
		_list.add_child(grid)
		for location_id: String in region["towns"]:
			var button: Button = _add_button(
				grid, WorldViewRules.get_location_name(location_id),
				_on_town_pressed.bind(location_id))
			if first_button == null:
				first_button = button
	return first_button


func _add_lift_stops() -> Button:
	var first_button: Button = null
	for stop: Dictionary in CastleRules.get_lift_stops():
		var button: Button = _add_button(
			_list, DataManager.read_string(stop, "name", ""), _on_stop_pressed.bind(stop))
		# Lantai tempat pemain berdiri tetap tertulis, tetapi tidak bisa dipilih.
		if DataManager.read_string(stop, "scene_path", "") == get_tree().current_scene.scene_file_path:
			button.disabled = true
			button.focus_mode = Control.FOCUS_NONE
			continue
		if first_button == null:
			first_button = button
	return first_button


func _add_button(parent: Node, text: String, on_pressed: Callable) -> Button:
	var button: Button = Button.new()
	button.text = text
	button.custom_minimum_size = BUTTON_SIZE
	button.pressed.connect(on_pressed)
	parent.add_child(button)
	return button


func _get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", _text_key), key, "")


func _on_town_pressed(location_id: String) -> void:
	close()
	WaystoneRules.travel_to(location_id)


func _on_stop_pressed(stop: Dictionary) -> void:
	close()
	EventBus.scene_change_requested.emit(
		DataManager.read_string(stop, "scene_path", ""),
		DataManager.read_optional_string(stop, "spawn_id"))
