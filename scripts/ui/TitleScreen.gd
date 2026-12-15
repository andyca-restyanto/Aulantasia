class_name TitleScreen
extends Control
## Layar judul, scene pertama game: New Game, Load Game, Settings, dan keluar.
##
## Selain layar Game Over (GameOverUI), ini satu-satunya tempat memuat simpanan. Load Game
## membuka daftar slot (SaveLoadMenu); di bawah tombolnya tertulis simpanan yang terbaru.

@export_file("*.tscn") var new_game_scene_path: String = ""

@onready var _content: Control = %Content
@onready var _menu: Control = %Menu
@onready var _title_label: Label = %TitleLabel
@onready var _new_game_button: Button = %NewGameButton
@onready var _load_button: Button = %LoadButton
@onready var _save_info_label: Label = %SaveInfoLabel
@onready var _settings_button: Button = %SettingsButton
@onready var _quit_button: Button = %QuitButton
@onready var _control_settings: ControlSettingsUI = %ControlSettingsUI
@onready var _save_menu: SaveLoadMenu = %SaveLoadMenu


func _ready() -> void:
	_title_label.text = _get_text("game_title")
	_new_game_button.text = _get_text("new_game")
	_load_button.text = _get_text("load_game")
	_settings_button.text = _get_text("settings")
	_quit_button.text = _get_text("quit")
	_new_game_button.pressed.connect(_on_new_game_button_pressed)
	_load_button.pressed.connect(_on_load_button_pressed)
	_settings_button.pressed.connect(_on_settings_button_pressed)
	_quit_button.pressed.connect(_on_quit_button_pressed)
	_control_settings.closed.connect(_on_control_settings_closed)
	# Di browser keluar hanya mematikan kanvasnya; pemain cukup menutup tab.
	_quit_button.visible = not OS.has_feature("web")
	# Dari tombol teratas, atas berputar ke tombol terbawah, dan sebaliknya.
	var last_button: Button = _quit_button if _quit_button.visible else _settings_button
	_new_game_button.focus_neighbor_top = _new_game_button.get_path_to(last_button)
	last_button.focus_neighbor_bottom = last_button.get_path_to(_new_game_button)

	AudioManager.play_bgm(DataManager.read_string(
		DataManager.get_entry("audio", "settings"), "title_bgm", ""))
	_refresh_save()
	if _load_button.disabled:
		_new_game_button.grab_focus()
	else:
		_load_button.grab_focus()


## Tombol Load Game hanya aktif bila ada slot yang bisa dimuat.
func _refresh_save() -> void:
	var latest_slot: int = GameState.get_latest_slot()
	var can_load: bool = latest_slot != GameState.NO_SAVE_SLOT
	_load_button.disabled = not can_load
	_load_button.focus_mode = Control.FOCUS_ALL if can_load else Control.FOCUS_NONE
	if can_load:
		_save_info_label.text = _get_text("save_latest").format({
			"number": latest_slot,
			"place": SaveSlotCard.describe_place(GameState.get_slot_summary(latest_slot))})
		return
	var has_broken_save: bool = range(1, GameState.SAVE_SLOT_COUNT + 1).any(GameState.has_save)
	_save_info_label.text = _get_text("save_broken" if has_broken_save else "save_empty")


func _get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "title"), key, "")


## Scene segera diganti; cegah penekanan ganda.
func _lock_menu() -> void:
	for child: Node in _menu.get_children():
		if child is Button:
			(child as Button).disabled = true


func _on_new_game_button_pressed() -> void:
	_lock_menu()
	GameState.reset_new_game()
	EventBus.scene_change_requested.emit(new_game_scene_path, "")


func _on_load_button_pressed() -> void:
	_content.hide()
	var slot_id: int = await _save_menu.choose_slot(SaveLoadMenu.Mode.LOAD)
	_content.show()
	if slot_id != GameState.NO_SAVE_SLOT and GameState.load_game(slot_id):
		_lock_menu()
		return
	_refresh_save()
	(_new_game_button if _load_button.disabled else _load_button).grab_focus()


func _on_settings_button_pressed() -> void:
	_content.hide()
	_control_settings.open()


func _on_control_settings_closed() -> void:
	_content.show()
	_settings_button.grab_focus()


func _on_quit_button_pressed() -> void:
	get_tree().quit()
