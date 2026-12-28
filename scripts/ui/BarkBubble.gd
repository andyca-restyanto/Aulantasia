class_name BarkBubble
extends CanvasLayer
## Balon ucapan singkat di atas kepala warga (AmbientCitizenNPC). Pemain tetap bisa bergerak;
## balonnya hilang sendiri, atau saat dialog cerita dimulai.

## Titik di atas kepala pembicara, dalam unit dunia.
const HEAD_HEIGHT: float = 1.15
const MAX_TEXT_WIDTH: float = 520.0
const SCREEN_MARGIN: float = 16.0
const TAIL_HEIGHT: float = 14.0
const TAIL_MARGIN: float = 20.0

var _head_height: float = HEAD_HEIGHT
var _speaker: Node3D
var _seconds_left: float = 0.0

## Ekor balon hanya dipakai di peta ber-preset sinematik (lihat ExplorationRules).
var _has_tail: bool = false

@onready var _tail: Polygon2D = %Tail
@onready var _panel: PanelContainer = %Panel
@onready var _label: Label = %TextLabel


func _ready() -> void:
	_head_height = HEAD_HEIGHT * PixelSpriteRules.get_character_scale(WorldMap.find_map_id(self))
	_has_tail = not ExplorationRules.get_preset_id(WorldMap.find_map_id(self)).is_empty()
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
		_speaker.global_position + Vector3.UP * _head_height)
	var limit: Vector2 = get_viewport().get_visible_rect().size - _panel.size
	var margin: Vector2 = Vector2(SCREEN_MARGIN, SCREEN_MARGIN)
	var tail_height: float = TAIL_HEIGHT if _has_tail else 0.0
	_panel.position = (
		head - Vector2(_panel.size.x * 0.5, _panel.size.y + tail_height)).clamp(
			margin, (limit - margin).max(margin))
	var bottom: float = _panel.position.y + _panel.size.y
	_tail.position = Vector2(head.x, bottom)
	# Disembunyikan bila balonnya tertahan tepi layar, karena ekornya tidak lagi menunjuk pembicara.
	_tail.visible = (
		_has_tail and absf(head.y - bottom - tail_height) < 1.0
		and head.x > _panel.position.x + TAIL_MARGIN
		and head.x < _panel.position.x + _panel.size.x - TAIL_MARGIN)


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
