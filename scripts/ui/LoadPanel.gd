class_name LoadPanel
extends HBoxContainer
## Tombol Muat beserta pesannya; dipakai PartyMenu, ChapterTransition, dan TitleScreen.
## Perlu ditekan dua kali karena progres yang belum disimpan akan hilang.
## Menyimpan hanya bisa di penginapan (lihat InnUI).

## Matikan bila belum ada progres yang bisa hilang (TitleScreen).
@export var needs_confirmation: bool = true

var _is_confirming: bool = false

@onready var _status_label: Label = %StatusLabel
@onready var _load_button: Button = %LoadButton


func _ready() -> void:
	_load_button.pressed.connect(_on_load_button_pressed)
	_load_button.focus_exited.connect(_cancel_confirmation)
	refresh()


## Mengembalikan panel ke keadaan awal dan memeriksa ulang apakah ada simpanan.
func refresh() -> void:
	_status_label.text = ""
	_cancel_confirmation()


## Mengembalikan `false` jika belum ada simpanan untuk dimuat.
func focus_load_button() -> bool:
	if _load_button.disabled:
		return false
	_load_button.grab_focus()
	return true


func _cancel_confirmation() -> void:
	if _is_confirming:
		_status_label.text = ""
	_is_confirming = false
	_load_button.text = _get_text("load")
	_load_button.disabled = not GameState.has_save()


func _get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "save"), key, "")


func _on_load_button_pressed() -> void:
	if needs_confirmation and not _is_confirming:
		_is_confirming = true
		_load_button.text = _get_text("confirm_load")
		_status_label.text = _get_text("load_warning")
		return
	if GameState.load_game():
		# Scene segera diganti; cegah penekanan ganda.
		_load_button.disabled = true
	else:
		refresh()
		_status_label.text = _get_text("load_failed")
