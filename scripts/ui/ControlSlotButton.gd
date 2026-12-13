class_name ControlSlotButton
extends Button
## Satu slot di ControlSettingsUI: input sebuah aksi di keyboard atau gamepad.

const MINIMUM_SIZE: Vector2 = Vector2(560, 64)
const FONT_SIZE: int = 22
const GROUP_SEPARATION: int = 24
const BADGE_SEPARATION: int = 8
const COMPACT_STYLE: StringName = &"CompactButton"
const SELECTED_STYLE: StringName = &"SelectedCardButton"

var action_id: String = ""
## `ControlSettings.KEYBOARD` atau `ControlSettings.GAMEPAD`.
var device: String = ""

var _content: HBoxContainer


func _init(new_action_id: String = "", new_device: String = "") -> void:
	action_id = new_action_id
	device = new_device
	custom_minimum_size = MINIMUM_SIZE
	_content = _create_row(GROUP_SEPARATION)
	_content.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(_content)


## Menampilkan input yang terpasang sekarang.
func refresh() -> void:
	text = ""
	theme_type_variation = COMPACT_STYLE
	for child: Node in _content.get_children():
		_content.remove_child(child)
		child.queue_free()
	for token: String in ControlSettings.get_tokens(action_id, device):
		_content.add_child(_create_input(token))
	_content.show()


## Mengganti isinya dengan ajakan menekan tombol selama input direkam.
func show_listening(message: String) -> void:
	_content.hide()
	text = message
	theme_type_variation = SELECTED_STYLE


func _create_input(token: String) -> HBoxContainer:
	var group: HBoxContainer = _create_row(BADGE_SEPARATION)
	var input_name: String = ControlSettings.get_input_name(token)
	var badges: Array = ControlSettings.get_input_badges(token)
	if badges.is_empty():
		group.add_child(InputBadge.create({"text": input_name}))
		return group
	for badge: Dictionary in badges:
		group.add_child(InputBadge.create(badge))
	var label: Label = Label.new()
	label.text = input_name
	label.add_theme_font_size_override("font_size", FONT_SIZE)
	group.add_child(label)
	return group


func _create_row(separation: int) -> HBoxContainer:
	var row: HBoxContainer = HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_theme_constant_override("separation", separation)
	return row
