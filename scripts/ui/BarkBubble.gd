class_name BarkBubble
extends CanvasLayer
## Balon ucapan singkat di atas kepala warga (AmbientCitizenNPC). Pemain tetap bisa bergerak;
## balonnya hilang sendiri, atau saat dialog cerita dimulai.

## Titik di atas kepala pembicara, dalam unit dunia.
const HEAD_HEIGHT: float = 1.15
const MAX_TEXT_WIDTH: float = 520.0
const SCREEN_MARGIN: float = 16.0

var _speaker: Node3D
var _seconds_left: float = 0.0

@onready var _panel: PanelContainer = %Panel
@onready var _label: Label = %TextLabel


func _ready() -> void:
	_close()
	EventBus.bark_requested.connect(_on_event_bus_bark_requested)
	EventBus.dialogue_started.connect(_on_event_bus_dialogue_started)


func _process(delta: float) -> void:
	_seconds_left -= delta
	if _seconds_left <= 0.0 or not is_instance_valid(_speaker) or not _speaker.is_visible_in_tree():
		_close()
	else:
		_follow_speaker()


func _follow_speaker() -> void:
	var camera: Camera3D = get_viewport().get_camera_3d()
	if camera == null:
		return
	var head: Vector2 = camera.unproject_position(
		_speaker.global_position + Vector3.UP * HEAD_HEIGHT)
	var limit: Vector2 = get_viewport().get_visible_rect().size - _panel.size
	var margin: Vector2 = Vector2(SCREEN_MARGIN, SCREEN_MARGIN)
	_panel.position = (head - Vector2(_panel.size.x * 0.5, _panel.size.y)).clamp(
		margin, (limit - margin).max(margin))


## Memenggal baris sendiri: ukuran Label dengan autowrap baru benar beberapa frame kemudian.
func _wrap(text: String) -> String:
	var font: Font = _label.get_theme_font("font")
	var font_size: int = _label.get_theme_font_size("font_size")
	var lines: PackedStringArray = []
	var line: String = ""
	for word: String in text.split(" ", false):
		var longer: String = word if line.is_empty() else line + " " + word
		var width: float = font.get_string_size(
			longer, HORIZONTAL_ALIGNMENT_LEFT, -1.0, font_size).x
		if width > MAX_TEXT_WIDTH and not line.is_empty():
			lines.append(line)
			line = word
		else:
			line = longer
	lines.append(line)
	return "\n".join(lines)


func _close() -> void:
	hide()
	set_process(false)
	_speaker = null


func _on_event_bus_bark_requested(speaker: Node3D, text: String, seconds: float) -> void:
	_speaker = speaker
	_seconds_left = seconds
	_label.text = _wrap(text)
	show()
	set_process(true)
	_panel.reset_size()
	_follow_speaker()


func _on_event_bus_dialogue_started(_dialogue_id: String) -> void:
	_close()
