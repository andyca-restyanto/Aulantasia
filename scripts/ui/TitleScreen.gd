class_name TitleScreen
extends Control
## Layar judul, scene pertama game: New Game, Load Game, Settings, dan keluar.
##
## Selain layar Game Over (GameOverUI), ini satu-satunya tempat memuat simpanan. Ringkasannya dari `GameState.get_save_summary()`.

@export_file("*.tscn") var new_game_scene_path: String = ""

@onready var _content: Control = %Content
@onready var _menu: Control = %Menu
@onready var _subtitle_label: Label = %SubtitleLabel
@onready var _title_label: Label = %TitleLabel
@onready var _new_game_button: Button = %NewGameButton
@onready var _load_button: Button = %LoadButton
@onready var _save_info_label: Label = %SaveInfoLabel
@onready var _settings_button: Button = %SettingsButton
@onready var _quit_button: Button = %QuitButton
@onready var _control_settings: ControlSettingsUI = %ControlSettingsUI


func _ready() -> void:
	_subtitle_label.text = _get_text("subtitle")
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


## Tombol Load Game hanya aktif bila simpanannya ada dan bisa dibaca.
func _refresh_save() -> void:
	var summary: GameState.SaveSummary = GameState.get_save_summary()
	_load_button.disabled = summary == null
	_load_button.focus_mode = Control.FOCUS_NONE if summary == null else Control.FOCUS_ALL
	if summary == null:
		_save_info_label.text = _get_text("save_broken" if GameState.has_save() else "save_empty")
		return
	var parts: PackedStringArray = [_get_text("save_chapter").format({"number": summary.chapter})]
	if DataManager.has_entry("maps", summary.map_id):
		parts.append(DataManager.read_string(
			DataManager.get_entry("maps", summary.map_id), "display_name", summary.map_id))
	if summary.play_seconds >= 0.0:
		var minutes: int = floori(summary.play_seconds / 60.0)
		parts.append(_get_text("save_time").format(
			{"hours": floori(minutes / 60.0), "minutes": "%02d" % (minutes % 60)}))
	parts.append(_get_text("save_echoes").format({"count": summary.echo_count}))
	_save_info_label.text = _get_text("save_separator").join(parts)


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
	if GameState.load_game():
		_lock_menu()
	else:
		_refresh_save()
		_new_game_button.grab_focus()


func _on_settings_button_pressed() -> void:
	_content.hide()
	_control_settings.open()


func _on_control_settings_closed() -> void:
	_content.show()
	_settings_button.grab_focus()


func _on_quit_button_pressed() -> void:
	get_tree().quit()
