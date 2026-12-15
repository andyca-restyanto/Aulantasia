class_name GameOverUI
extends CanvasLayer
## Layar Game Over di BattleArena, muncul setelah seluruh party aktif KO
## (`EventBus.game_over_requested` dari SceneFlow).
##
## "Ulang dari Save Point Terakhir" memuat slot permainan ini (`GameState.active_slot`), tetapi
## level, EXP, dan level senjata yang sudah diraih tetap dibawa (`GameState.retry_from_save()`). Bila belum ada simpanan yang bisa
## dimuat, tombol itu diganti kembali ke saat sebelum pertarungan agar pemain tidak buntu.
## "Load Game" memuat slot lain apa adanya, karena isinya bisa perjalanan yang berbeda.

@export_range(0.0, 5.0, 0.1, "suffix:s") var fade_seconds: float = 0.8

@onready var _root: Control = %Root
@onready var _title_label: Label = %TitleLabel
@onready var _message_label: Label = %MessageLabel
@onready var _retry_button: Button = %RetryButton
@onready var _field_button: Button = %FieldButton
@onready var _load_button: Button = %LoadButton
@onready var _title_button: Button = %TitleButton
@onready var _center: Control = %Center
@onready var _save_menu: SaveLoadMenu = %SaveLoadMenu


func _ready() -> void:
	hide()
	_title_label.text = _get_text("title")
	_retry_button.text = _get_text("retry")
	_field_button.text = _get_text("return_to_field")
	_load_button.text = _get_text("load_game")
	_title_button.text = _get_text("return_to_title")
	_retry_button.pressed.connect(_on_retry_button_pressed)
	_field_button.pressed.connect(_on_field_button_pressed)
	_load_button.pressed.connect(_on_load_button_pressed)
	_title_button.pressed.connect(_on_title_button_pressed)
	EventBus.game_over_requested.connect(_on_event_bus_game_over_requested)


func _open() -> void:
	_refresh(_can_retry())
	show()
	_root.modulate.a = 0.0
	var tween: Tween = create_tween()
	tween.tween_property(_root, "modulate:a", 1.0, fade_seconds)
	await tween.finished
	# Baru aktif setelah tampil penuh, agar Enter beruntun dari pertarungan tidak langsung memilih.
	_set_buttons_disabled(false)
	(_retry_button if _retry_button.visible else _field_button).grab_focus()


func _can_retry() -> bool:
	return GameState.get_slot_summary(GameState.active_slot) != null


func _refresh(has_save: bool) -> void:
	_message_label.text = _get_text("message" if has_save else "message_no_save")
	_retry_button.visible = has_save
	_field_button.visible = not has_save
	_load_button.visible = GameState.get_latest_slot() != GameState.NO_SAVE_SLOT
	_set_buttons_disabled(true)


func _set_buttons_disabled(is_disabled: bool) -> void:
	for button: Button in [_retry_button, _field_button, _load_button, _title_button]:
		button.disabled = is_disabled


func _get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "game_over"), key, "")


func _on_retry_button_pressed() -> void:
	_set_buttons_disabled(true)
	if GameState.retry_from_save():
		return
	# Simpanannya rusak atau terhapus sejak layar ini dibuka.
	_refresh(false)
	_set_buttons_disabled(false)
	_field_button.grab_focus()


func _on_field_button_pressed() -> void:
	_set_buttons_disabled(true)
	SceneFlow.return_after_defeat()


## Memilih slot permainan ini sama dengan mengulang: level yang sudah diraih tetap dibawa.
func _on_load_button_pressed() -> void:
	_center.hide()
	var slot_id: int = await _save_menu.choose_slot(SaveLoadMenu.Mode.LOAD)
	_center.show()
	if slot_id != GameState.NO_SAVE_SLOT:
		_set_buttons_disabled(true)
		var is_loaded: bool = (
			GameState.retry_from_save() if slot_id == GameState.active_slot
			else GameState.load_game(slot_id))
		if is_loaded:
			return
		_refresh(_can_retry())
		_set_buttons_disabled(false)
	(_load_button if _load_button.visible else _title_button).grab_focus()


func _on_title_button_pressed() -> void:
	_set_buttons_disabled(true)
	EventBus.scene_change_requested.emit(
		ProjectSettings.get_setting("application/run/main_scene", ""), "")


func _on_event_bus_game_over_requested() -> void:
	_open()
