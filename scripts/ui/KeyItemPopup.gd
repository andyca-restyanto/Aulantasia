class_name KeyItemPopup
extends CanvasLayer
## Popup "Mendapatkan Key Item" yang tampil di atas dialog dan pertarungan. Beberapa item yang
## didapat sekaligus ditampilkan bergantian. Teksnya `key_item_obtained` di `field_text.json`.

const FADE_SECONDS: float = 0.2
const START_SCALE: Vector2 = Vector2(0.8, 0.8)

@export_range(0.5, 10.0, 0.1, "suffix:s") var show_seconds: float = 2.5

var _waiting_item_ids: Array[String] = []
var _is_showing: bool = false

@onready var _panel: Control = %Panel
@onready var _label: Label = %Label


func _ready() -> void:
	_panel.hide()
	EventBus.key_item_obtained.connect(_on_event_bus_key_item_obtained)


func _show_next() -> void:
	_is_showing = not _waiting_item_ids.is_empty()
	if not _is_showing:
		_panel.hide()
		return
	var item_id: String = _waiting_item_ids.pop_front()
	_label.text = DataManager.read_string(
		DataManager.get_entry("field_text", "notices"), "key_item_obtained", "").format({
			"name": DataManager.read_string(DataManager.get_item(item_id), "name", item_id)})
	_panel.reset_size()
	_panel.pivot_offset = _panel.size * 0.5
	_panel.scale = START_SCALE
	_panel.modulate.a = 0.0
	_panel.show()

	var tween: Tween = create_tween()
	tween.tween_property(_panel, "modulate:a", 1.0, FADE_SECONDS)
	tween.parallel().tween_property(
		_panel, "scale", Vector2.ONE, FADE_SECONDS).set_trans(Tween.TRANS_BACK)
	tween.tween_interval(show_seconds)
	tween.tween_property(_panel, "modulate:a", 0.0, FADE_SECONDS)
	tween.tween_callback(_show_next)


func _on_event_bus_key_item_obtained(item_id: String) -> void:
	_waiting_item_ids.append(item_id)
	if not _is_showing:
		_show_next()
