class_name SaveLoadPanel
extends HBoxContainer
## Tombol Simpan dan Muat beserta pesannya; dipakai PartyMenu dan ChapterTransition.
## Memuat perlu ditekan dua kali karena progres yang belum disimpan akan hilang.

var _is_confirming_load: bool = false

@onready var _status_label: Label = %StatusLabel
@onready var _save_button: Button = %SaveButton
@onready var _load_button: Button = %LoadButton


func _ready() -> void:
	_save_button.text = _get_text("save")
	_save_button.pressed.connect(_on_save_button_pressed)
	_load_button.pressed.connect(_on_load_button_pressed)
	_load_button.focus_exited.connect(_cancel_confirmation)
	refresh()


## Mengembalikan panel ke keadaan awal dan memeriksa ulang apakah ada simpanan.
func refresh() -> void:
	_status_label.text = ""
	_save_button.disabled = false
	_cancel_confirmation()


func focus_save_button() -> void:
	_save_button.grab_focus()


func _cancel_confirmation() -> void:
	if _is_confirming_load:
		_status_label.text = ""
	_is_confirming_load = false
	_load_button.text = _get_text("load")
	_load_button.disabled = not GameState.has_save()


func _get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "save"), key, "")


func _on_save_button_pressed() -> void:
	var is_saved: bool = GameState.save_game()
	refresh()
	_status_label.text = _get_text("saved" if is_saved else "save_failed")


func _on_load_button_pressed() -> void:
	if not _is_confirming_load:
		_is_confirming_load = true
		_load_button.text = _get_text("confirm_load")
		_status_label.text = _get_text("load_warning")
		return
	if GameState.load_game():
		# Scene segera diganti; cegah penekanan ganda.
		_save_button.disabled = true
		_load_button.disabled = true
	else:
		refresh()
		_status_label.text = _get_text("load_failed")
