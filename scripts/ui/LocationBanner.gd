class_name LocationBanner
extends CanvasLayer
## Menampilkan nama lokasi sesaat setelah map dimasuki (dipicu `EventBus.map_entered`).
##
## Peta yang punya `subtitle` di `exploration.json` memakai banner besar di tengah atas, begitu juga
## nama area di dalamnya (`EventBus.area_banner_requested`). Peta lain memakai tulisan di sudut.

const LINE_WIDTH: float = 640.0
const TITLE_DROP: float = 18.0

@export var hold_seconds: float = 2.5
@export var fade_seconds: float = 0.6

var _tween: Tween
var _cinematic_tween: Tween
## Nama area yang menunggu banner sebelumnya selesai: judul dan subjudul.
var _waiting: PackedStringArray = []

@onready var _label: Label = %Label
@onready var _cinematic: Control = %Cinematic
@onready var _title_label: Label = %TitleLabel
@onready var _line: TextureRect = %Line
@onready var _subtitle_label: Label = %SubtitleLabel
@onready var _cinematic_top: float = _cinematic.position.y


func _ready() -> void:
	_label.modulate.a = 0.0
	_cinematic.modulate.a = 0.0
	EventBus.map_entered.connect(_on_event_bus_map_entered)
	EventBus.area_banner_requested.connect(_on_event_bus_area_banner_requested)
	EventBus.dialogue_started.connect(_on_event_bus_dialogue_started)


func _show_corner(text: String) -> void:
	_label.text = text
	if _tween != null and _tween.is_valid():
		_tween.kill()
	_tween = create_tween()
	_tween.tween_property(_label, "modulate:a", 1.0, fade_seconds)
	_tween.tween_interval(hold_seconds)
	_tween.tween_property(_label, "modulate:a", 0.0, fade_seconds)


func _show_cinematic(title: String, subtitle: String) -> void:
	_title_label.text = title
	_subtitle_label.text = subtitle
	_subtitle_label.visible = not subtitle.is_empty()
	_cinematic.modulate.a = 0.0
	_cinematic.position.y = _cinematic_top - TITLE_DROP
	_line.custom_minimum_size.x = 0.0
	if _cinematic_tween != null:
		_cinematic_tween.kill()
	_cinematic_tween = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	_cinematic_tween.tween_property(_cinematic, "modulate:a", 1.0, fade_seconds)
	_cinematic_tween.parallel().tween_property(
		_cinematic, "position:y", _cinematic_top, fade_seconds)
	_cinematic_tween.parallel().tween_property(
		_line, "custom_minimum_size:x", LINE_WIDTH, fade_seconds * 2.0)
	_cinematic_tween.tween_interval(hold_seconds)
	_cinematic_tween.tween_property(_cinematic, "modulate:a", 0.0, fade_seconds)
	_cinematic_tween.tween_callback(_finish_cinematic)


func _finish_cinematic() -> void:
	_cinematic_tween = null
	if not _waiting.is_empty():
		var next: PackedStringArray = _waiting
		_waiting = []
		_show_cinematic(next[0], next[1])


func _on_event_bus_map_entered(map_id: String, display_name: String) -> void:
	var subtitle: String = DataManager.read_optional_string(
		ExplorationRules.get_map_data(map_id), "subtitle")
	if subtitle.is_empty():
		_show_corner(display_name)
	else:
		_show_cinematic(display_name, subtitle)


func _on_event_bus_area_banner_requested(title: String, subtitle: String) -> void:
	if _cinematic_tween == null:
		_show_cinematic(title, subtitle)
	else:
		_waiting = [title, subtitle]


## Banner di tengah tidak boleh menutupi pemeran adegan.
func _on_event_bus_dialogue_started(_dialogue_id: String) -> void:
	_waiting = []
	if _cinematic_tween == null:
		return
	_cinematic_tween.kill()
	_cinematic_tween = create_tween()
	_cinematic_tween.tween_property(_cinematic, "modulate:a", 0.0, fade_seconds * 0.5)
	_cinematic_tween.tween_callback(_finish_cinematic)
