class_name RecruitBanner
extends CanvasLayer
## Banner di layar atas setiap kali karakter bergabung sebagai Aliansi atau Guest. Beberapa
## karakter yang bergabung sekaligus ditampilkan bergantian. Teksnya `recruit_alliance` dan
## `recruit_guest` di `notices` (`field_text.json`); tokoh kunci yang langsung mengisi slot Guest
## memakai `recruit_story_guest`.

const SLIDE_SECONDS: float = 0.35
const ALLIANCE_COLOR: Color = Color(0.98, 0.83, 0.5)
const GUEST_COLOR: Color = Color(0.6, 0.85, 1.0)

@export_range(0.5, 10.0, 0.1, "suffix:s") var show_seconds: float = 3.0

## Pasangan [ID karakter, tipe rekrutmen] yang belum ditampilkan.
var _waiting: Array[PackedStringArray] = []
var _is_showing: bool = false
var _shown_y: float = 0.0

@onready var _panel: Control = %Panel
@onready var _label: Label = %Label


func _ready() -> void:
	_panel.hide()
	_shown_y = _panel.position.y
	EventBus.character_recruited.connect(_on_event_bus_character_recruited)


func _show_next() -> void:
	_is_showing = not _waiting.is_empty()
	if not _is_showing:
		_panel.hide()
		return
	var entry: PackedStringArray = _waiting.pop_front()
	var is_guest: bool = entry[1] == GameState.RECRUIT_GUEST
	var text_key: String = "recruit_guest" if is_guest else "recruit_alliance"
	if GameState.is_story_guest(entry[0]):
		is_guest = true
		text_key = "recruit_story_guest"
	_label.text = DataManager.read_string(
		DataManager.get_entry("field_text", "notices"),
		text_key, "").format({
			"name": DataManager.read_string(
				DataManager.get_character(entry[0]), "name", entry[0])})
	_label.add_theme_color_override(&"font_color", GUEST_COLOR if is_guest else ALLIANCE_COLOR)
	_panel.reset_size()
	var hidden_y: float = -_panel.size.y
	_panel.position.y = hidden_y
	_panel.show()

	var tween: Tween = create_tween().set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(_panel, "position:y", _shown_y, SLIDE_SECONDS).set_ease(Tween.EASE_OUT)
	tween.tween_interval(show_seconds)
	tween.tween_property(_panel, "position:y", hidden_y, SLIDE_SECONDS).set_ease(Tween.EASE_IN)
	tween.tween_callback(_show_next)


func _on_event_bus_character_recruited(character_id: String, recruit_type: String) -> void:
	_waiting.append(PackedStringArray([character_id, recruit_type]))
	if not _is_showing:
		# Ditunda sampai flag dari aksi dialog yang sama ikut menyala: flag itu menentukan apakah
		# tokoh kunci ini langsung mengisi slot Guest.
		_is_showing = true
		_show_next.call_deferred()
