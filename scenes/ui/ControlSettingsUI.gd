class_name ControlSettingsUI
extends CanvasLayer
## Menu Settings: volume suara, kualitas gambar, dan pengaturan tombol, dibuka dari TitleScreen dan PartyMenu.
##
## Pilih satu slot lalu tekan tombol barunya; perubahan langsung berlaku dan disimpan oleh
## ControlSettings. Slot keyboard hanya merekam keyboard, slot gamepad hanya merekam gamepad.
## Perekaman batal bila waktunya habis atau mouse diklik, jadi Esc pun bisa dipasang.

signal closed

## Di bawah nilai ini stick yang baru direkam dianggap sudah dilepas.
const AXIS_RELEASE: float = 0.3
const LABEL_FONT_SIZE: int = 26
const COLUMN_SEPARATION: int = 24
const FOCUS_COLOR: Color = Color(0.98, 0.83, 0.5)
const VOLUME_STEP: float = 0.05
const VOLUME_VALUE_WIDTH: float = 100.0

@export_range(1.0, 20.0, 0.5, "suffix:s") var listen_seconds: float = 5.0

var _slots: Array[ControlSlotButton] = []
## Nama bus -> penggeser volumenya.
var _volume_sliders: Dictionary[String, HSlider] = {}
var _quality_button: Button
## `null` bila renderernya tidak punya Depth of Field.
var _blur_button: Button
## Slot yang sedang menunggu tombol baru; `null` bila tidak ada.
var _listening_slot: ControlSlotButton
var _seconds_left: float = 0.0
## Input yang baru direkam dan masih ditahan; diabaikan sampai dilepas agar tidak ikut
## menggerakkan menu.
var _held_event: InputEvent

@onready var _title_label: Label = %TitleLabel
@onready var _reset_button: Button = %ResetButton
@onready var _close_button: Button = %CloseButton
@onready var _action_header: Label = %ActionHeader
@onready var _keyboard_header: Label = %KeyboardHeader
@onready var _gamepad_header: Label = %GamepadHeader
@onready var _volume_list: VBoxContainer = %VolumeList
@onready var _action_list: VBoxContainer = %ActionList
@onready var _status_label: Label = %StatusLabel
@onready var _hint_label: Label = %HintLabel


func _ready() -> void:
	hide()
	set_process(false)
	_title_label.text = _get_text("title")
	_reset_button.text = _get_text("reset")
	_close_button.text = _get_text("close")
	_action_header.text = _get_text("action")
	_keyboard_header.text = _get_text("keyboard")
	_gamepad_header.text = _get_text("gamepad")
	_hint_label.text = _get_text("hint")
	for bus_name: String in AudioManager.get_volume_ids():
		_add_volume_row(bus_name)
	_add_graphics_rows()
	for action_id: String in ControlSettings.get_action_ids():
		_add_row(action_id)
	_refresh()
	_reset_button.pressed.connect(_on_reset_button_pressed)
	_close_button.pressed.connect(close)
	EventBus.controls_changed.connect(_refresh)
	if get_tree().current_scene == self:
		open()


func _process(delta: float) -> void:
	_seconds_left -= delta
	if _seconds_left <= 0.0:
		_stop_listening(_get_text("cancelled"))
	else:
		_show_countdown()


## Berjalan sebelum GUI, jadi tombol yang direkam tidak ikut menekan tombol menu.
func _input(event: InputEvent) -> void:
	if not visible or event is InputEventMouseMotion:
		return
	if _is_still_held(event):
		get_viewport().set_input_as_handled()
		return
	if _listening_slot == null:
		return
	get_viewport().set_input_as_handled()
	if event is InputEventMouseButton:
		if event.is_pressed():
			_stop_listening(_get_text("cancelled"))
		return
	var token: String = ControlSettings.get_pressed_token(event, _listening_slot.device)
	if not token.is_empty():
		_held_event = event
		_bind(token)


func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	if event.is_action_pressed(&"ui_cancel") or event.is_action_pressed(&"open_menu"):
		get_viewport().set_input_as_handled()
		close()


func open() -> void:
	_status_label.text = ""
	_held_event = null
	show()
	if _volume_sliders.is_empty():
		_slots[0].grab_focus()
	else:
		_volume_sliders.values()[0].grab_focus()


func close() -> void:
	if not visible:
		return
	_stop_listening("")
	hide()
	closed.emit()


func _add_volume_row(bus_name: String) -> void:
	var row: HBoxContainer = HBoxContainer.new()
	row.add_theme_constant_override("separation", COLUMN_SEPARATION)
	var label: Label = Label.new()
	label.text = AudioManager.get_volume_label(bus_name)
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	label.add_theme_font_size_override("font_size", LABEL_FONT_SIZE)
	row.add_child(label)

	var slider: HSlider = HSlider.new()
	slider.max_value = 1.0
	slider.step = VOLUME_STEP
	slider.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	slider.size_flags_vertical = Control.SIZE_FILL
	row.add_child(slider)

	var value_label: Label = Label.new()
	value_label.custom_minimum_size.x = VOLUME_VALUE_WIDTH
	value_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	value_label.add_theme_font_size_override("font_size", LABEL_FONT_SIZE)
	row.add_child(value_label)
	_volume_list.add_child(row)
	_volume_sliders[bus_name] = slider

	slider.value = AudioManager.get_volume(bus_name)
	_show_volume(slider.value, value_label)
	slider.value_changed.connect(_show_volume.bind(value_label))
	# Penggeser tidak punya bingkai fokus seperti tombol, jadi seluruh barisnya yang diwarnai.
	slider.focus_entered.connect(func() -> void: row.modulate = FOCUS_COLOR)
	slider.focus_exited.connect(func() -> void: row.modulate = Color.WHITE)
	slider.value_changed.connect(
		func(volume: float) -> void: AudioManager.set_volume(bus_name, volume))


func _add_graphics_rows() -> void:
	_quality_button = _add_choice_row(GraphicsSettings.get_text("quality"))
	_quality_button.pressed.connect(_on_quality_button_pressed)
	if GraphicsSettings.supports_depth_of_field():
		_blur_button = _add_choice_row(GraphicsSettings.get_text("depth_of_field"))
		_blur_button.pressed.connect(_on_blur_button_pressed)
	EventBus.graphics_changed.connect(_refresh_graphics)
	_refresh_graphics()


## Baris dengan satu tombol; tiap ditekan berganti ke pilihan berikutnya.
func _add_choice_row(text: String) -> Button:
	var row: HBoxContainer = HBoxContainer.new()
	row.add_theme_constant_override("separation", COLUMN_SEPARATION)
	var label: Label = Label.new()
	label.text = text
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	label.add_theme_font_size_override("font_size", LABEL_FONT_SIZE)
	row.add_child(label)
	var button: Button = Button.new()
	button.theme_type_variation = &"CompactButton"
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(button)
	_volume_list.add_child(row)
	return button


func _refresh_graphics() -> void:
	_quality_button.text = GraphicsSettings.get_quality_label(GraphicsSettings.quality)
	if _blur_button != null:
		_blur_button.text = GraphicsSettings.get_text(
			"on" if GraphicsSettings.has_depth_of_field else "off")


func _show_volume(volume: float, value_label: Label) -> void:
	value_label.text = "%d%%" % roundi(volume * 100.0)


func _add_row(action_id: String) -> void:
	var row: HBoxContainer = HBoxContainer.new()
	row.add_theme_constant_override("separation", COLUMN_SEPARATION)
	var label: Label = Label.new()
	label.text = ControlSettings.get_action_label(action_id)
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	label.add_theme_font_size_override("font_size", LABEL_FONT_SIZE)
	row.add_child(label)
	for device: String in ControlSettings.DEVICES:
		var slot: ControlSlotButton = ControlSlotButton.new(action_id, device)
		slot.pressed.connect(_start_listening.bind(slot))
		row.add_child(slot)
		_slots.append(slot)
	_action_list.add_child(row)


func _refresh() -> void:
	for slot: ControlSlotButton in _slots:
		slot.refresh()


# --- Merekam ---

func _start_listening(slot: ControlSlotButton) -> void:
	_listening_slot = slot
	_seconds_left = listen_seconds
	_status_label.text = _get_text("listening_" + slot.device).format(
		{"action": ControlSettings.get_action_label(slot.action_id)})
	_show_countdown()
	set_process(true)


func _show_countdown() -> void:
	_listening_slot.show_listening(
		_get_text("press_button").format({"seconds": ceili(_seconds_left)}))


func _stop_listening(message: String) -> void:
	set_process(false)
	_status_label.text = message
	if _listening_slot != null:
		_listening_slot.refresh()
		_listening_slot = null


func _bind(token: String) -> void:
	var slot: ControlSlotButton = _listening_slot
	_stop_listening("")
	var affected_id: String = ControlSettings.rebind(slot.action_id, slot.device, token)
	var values: Dictionary = {
		"action": ControlSettings.get_action_label(slot.action_id),
		"input": ControlSettings.get_input_name(token),
	}
	if affected_id.is_empty():
		_status_label.text = _get_text("bound").format(values)
		return
	values["other"] = ControlSettings.get_action_label(affected_id)
	values["other_input"] = ControlSettings.get_input_name(
		ControlSettings.get_tokens(affected_id, slot.device)[0])
	_status_label.text = _get_text("bound_conflict").format(values)


## `true` selama `event` berasal dari input yang baru direkam dan belum dilepas.
func _is_still_held(event: InputEvent) -> bool:
	if _held_event == null or not _is_held_input(event):
		return false
	var motion: InputEventJoypadMotion = event as InputEventJoypadMotion
	if motion != null:
		if absf(motion.axis_value) < AXIS_RELEASE:
			_held_event = null
		return true
	if event.is_echo():
		return true
	# Penekanan baru berarti pelepasannya terlewat, mis. karena jendela game kehilangan fokus.
	_held_event = null
	return not event.is_pressed()


func _is_held_input(event: InputEvent) -> bool:
	if event is InputEventKey and _held_event is InputEventKey:
		return (
			(event as InputEventKey).physical_keycode
			== (_held_event as InputEventKey).physical_keycode)
	if event is InputEventJoypadButton and _held_event is InputEventJoypadButton:
		return (
			(event as InputEventJoypadButton).button_index
			== (_held_event as InputEventJoypadButton).button_index)
	if event is InputEventJoypadMotion and _held_event is InputEventJoypadMotion:
		return (
			(event as InputEventJoypadMotion).axis
			== (_held_event as InputEventJoypadMotion).axis)
	return false


func _get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "controls"), key, "")


func _on_reset_button_pressed() -> void:
	ControlSettings.reset_to_default()
	AudioManager.reset_volumes()
	GraphicsSettings.reset_to_default()
	for bus_name: String in _volume_sliders:
		_volume_sliders[bus_name].value = AudioManager.get_volume(bus_name)
	_status_label.text = _get_text("reset_done")


func _on_quality_button_pressed() -> void:
	var ids: Array[String] = GraphicsSettings.get_quality_ids()
	GraphicsSettings.set_quality(ids[(ids.find(GraphicsSettings.quality) + 1) % ids.size()])


func _on_blur_button_pressed() -> void:
	GraphicsSettings.set_depth_of_field(not GraphicsSettings.has_depth_of_field)
