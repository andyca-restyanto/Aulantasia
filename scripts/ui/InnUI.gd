class_name InnUI
extends CanvasLayer
## Layar penginapan: konfirmasi menginap, transisi tidur, dan memilih slot simpan (SaveLoadMenu).
##
## Simpan diminta lewat `EventBus.save_requested`, baik dari penjaga penginapan, setelah menginap,
## maupun dari titik simpan di dungeon. Tombol Save Game di menu jeda hanya ada bila
## `allows_menu_save` menyala; di penginapan menyimpan selalu lewat penjaganya.
## Permainan dijeda selama layar ini terbuka.
## Teks dari `inn` di `menu_text.json`.

signal _answered(is_confirmed: bool)

## Dipakai `can_save_from_menu()`.
const GROUP: StringName = &"save_points"

@export var fade_seconds: float = 0.8
@export var sleep_seconds: float = 1.6
## Kunci judul daftar slot simpan di `inn` pada `menu_text.json`.
@export var save_title_key: String = "ledger"

## Nyalakan hanya di titik simpan luar penginapan (mata air), yang tidak punya penjaga.
@export var allows_menu_save: bool = false

@onready var _panel: Control = %Panel
@onready var _title_label: Label = %TitleLabel
@onready var _message_label: Label = %MessageLabel
@onready var _potch_label: Label = %PotchLabel
@onready var _confirm_button: Button = %ConfirmButton
@onready var _cancel_button: Button = %CancelButton
@onready var _sleep_overlay: Control = %SleepOverlay
@onready var _sleep_label: Label = %SleepLabel
@onready var _save_menu: SaveLoadMenu = %SaveLoadMenu


func _ready() -> void:
	hide()
	add_to_group(GROUP)
	_sleep_overlay.hide()
	_sleep_label.text = _get_text("sleeping")
	_confirm_button.pressed.connect(_answered.emit.bind(true))
	_cancel_button.pressed.connect(_answered.emit.bind(false))
	EventBus.save_requested.connect(_on_event_bus_save_requested)


## `true` bila peta sekarang boleh menyimpan lewat tombol di menu jeda.
static func can_save_from_menu(tree: SceneTree) -> bool:
	return tree.get_nodes_in_group(GROUP).any(
		func(inn: InnUI) -> bool: return inn.allows_menu_save)


func _exit_tree() -> void:
	if visible:
		get_tree().paused = false


func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	if (
			_panel.visible
			and (event.is_action_pressed(&"ui_cancel") or event.is_action_pressed(&"open_menu"))):
		_answered.emit(false)
	get_viewport().set_input_as_handled()


## Menawarkan menginap di `inn` (entri `inn` di `shops.json`). `true` jika pemain setuju.
func ask_stay(inn: Dictionary) -> bool:
	if get_tree().paused:
		return false
	var price: int = DataManager.read_int(inn, "price", 0)
	var can_afford: bool = GameState.potch >= price
	_title_label.text = DataManager.read_string(inn, "name", "")
	var message_key: String = "ask_stay" if can_afford else "not_enough"
	_message_label.text = _get_text("ask_stay_free" if price == 0 else message_key).format(
		{"price": price})
	_potch_label.text = _get_text("potch").format({"amount": GameState.potch})
	_potch_label.show()
	return await _ask("stay", "decline", can_afford)


## Menggelapkan layar, menjalankan `on_asleep`, lalu terang kembali.
func play_sleep(on_asleep: Callable) -> void:
	_open(_sleep_overlay)
	_sleep_overlay.modulate.a = 0.0
	_sleep_label.modulate.a = 0.0
	var tween: Tween = create_tween()
	tween.tween_property(_sleep_overlay, "modulate:a", 1.0, fade_seconds)
	tween.tween_callback(on_asleep)
	tween.tween_property(_sleep_label, "modulate:a", 1.0, fade_seconds * 0.5)
	tween.tween_interval(sleep_seconds)
	tween.tween_property(_sleep_overlay, "modulate:a", 0.0, fade_seconds)
	await tween.finished
	_close()


## Menampilkan panel dan menunggu jawaban. Tombol setuju disembunyikan bila kuncinya kosong.
func _ask(confirm_key: String, cancel_key: String, can_confirm: bool = true) -> bool:
	_open(_panel)
	_confirm_button.visible = not confirm_key.is_empty()
	_confirm_button.disabled = not can_confirm
	if _confirm_button.visible:
		_confirm_button.text = _get_text(confirm_key)
	_cancel_button.text = _get_text(cancel_key)
	var first_button: Button = (
		_confirm_button if _confirm_button.visible and can_confirm else _cancel_button)
	first_button.grab_focus()
	var is_confirmed: bool = await _answered
	_close()
	return is_confirmed


func _open(content: Control) -> void:
	_panel.visible = content == _panel
	_sleep_overlay.visible = content == _sleep_overlay
	get_tree().paused = true
	show()


func _close() -> void:
	hide()
	get_tree().paused = false


func _get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "inn"), key, "")


func _on_event_bus_save_requested() -> void:
	if get_tree().paused:
		push_warning("InnUI: permintaan simpan diabaikan karena game sedang dijeda.")
		return
	_title_label.text = _get_text(save_title_key)
	_potch_label.hide()
	_open(_save_menu)
	var slot_id: int = await _save_menu.choose_slot(SaveLoadMenu.Mode.SAVE, _title_label.text)
	_close()
	if slot_id == GameState.NO_SAVE_SLOT:
		return
	var is_saved: bool = GameState.save_game(slot_id)
	if is_saved:
		print_debug("InnUI: tersimpan di slot %d (%s)." % [slot_id, get_tree().current_scene.scene_file_path])
	else:
		push_warning("InnUI: gagal menyimpan ke slot %d." % slot_id)
	_message_label.text = _get_text("saved" if is_saved else "save_failed").format({"number": slot_id})
	await _ask("", "close")
