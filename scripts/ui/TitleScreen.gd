class_name TitleScreen
extends Control
## Layar judul: permainan baru, muat simpanan, pengaturan tombol, dan keluar.

@export_file("*.tscn") var new_game_scene_path: String = ""

@onready var _content: Control = %Content
@onready var _title_label: Label = %TitleLabel
@onready var _new_game_button: Button = %NewGameButton
@onready var _load_panel: LoadPanel = %LoadPanel
@onready var _controls_button: Button = %ControlsButton
@onready var _quit_button: Button = %QuitButton
@onready var _control_settings: ControlSettingsUI = %ControlSettingsUI


func _ready() -> void:
	_title_label.text = ProjectSettings.get_setting("application/config/name", "")
	_new_game_button.text = _get_text("new_game")
	_controls_button.text = _get_text("controls")
	_quit_button.text = _get_text("quit")
	_new_game_button.pressed.connect(_on_new_game_button_pressed)
	_controls_button.pressed.connect(_on_controls_button_pressed)
	_quit_button.pressed.connect(_on_quit_button_pressed)
	_control_settings.closed.connect(_on_control_settings_closed)
	if not _load_panel.focus_load_button():
		_new_game_button.grab_focus()


func _get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "title"), key, "")


func _on_new_game_button_pressed() -> void:
	_new_game_button.disabled = true
	GameState.start_new_game()
	EventBus.scene_change_requested.emit(new_game_scene_path, "")


func _on_controls_button_pressed() -> void:
	_content.hide()
	_control_settings.open()


func _on_control_settings_closed() -> void:
	_content.show()
	_controls_button.grab_focus()


func _on_quit_button_pressed() -> void:
	get_tree().quit()
