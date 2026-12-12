class_name LocationBanner
extends CanvasLayer
## Menampilkan nama lokasi sesaat setelah map dimasuki (dipicu `EventBus.map_entered`).

@export var hold_seconds: float = 2.5
@export var fade_seconds: float = 0.6

var _tween: Tween

@onready var _label: Label = %Label


func _ready() -> void:
	_label.modulate.a = 0.0
	EventBus.map_entered.connect(_on_event_bus_map_entered)


func _on_event_bus_map_entered(_map_id: String, display_name: String) -> void:
	_label.text = display_name
	if _tween != null and _tween.is_valid():
		_tween.kill()
	_tween = create_tween()
	_tween.tween_property(_label, "modulate:a", 1.0, fade_seconds)
	_tween.tween_interval(hold_seconds)
	_tween.tween_property(_label, "modulate:a", 0.0, fade_seconds)
