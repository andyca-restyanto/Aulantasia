class_name ConfirmPanel
extends Control
## Dialog konfirmasi di atas menu lain. Panggil dengan `await ask(...)`; fokus awalnya di tombol
## batal agar penekanan beruntun tidak langsung menyetujui.

signal _answered(is_confirmed: bool)

@onready var _message_label: Label = %MessageLabel
@onready var _confirm_button: Button = %ConfirmButton
@onready var _cancel_button: Button = %CancelButton


func _ready() -> void:
	hide()
	_confirm_button.pressed.connect(_answered.emit.bind(true))
	_cancel_button.pressed.connect(_answered.emit.bind(false))


## Berjalan sebelum menu induknya, jadi Batal hanya menutup dialog ini.
func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	get_viewport().set_input_as_handled()
	if event.is_action_pressed(&"ui_cancel") or event.is_action_pressed(&"open_menu"):
		_answered.emit(false)


func ask(message: String, confirm_text: String, cancel_text: String) -> bool:
	_message_label.text = message
	_confirm_button.text = confirm_text
	_cancel_button.text = cancel_text
	show()
	_cancel_button.grab_focus()
	var is_confirmed: bool = await _answered
	hide()
	return is_confirmed
