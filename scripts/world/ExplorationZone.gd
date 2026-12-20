class_name ExplorationZone
extends RefCounted
## Satu zona di `zones` pada `exploration.json`: kotak di peta yang mengganti sudut kamera,
## menampilkan nama area, atau memunculkan ucapan singkat.

## Pemain baru dianggap keluar setelah sejauh ini dari tepi, supaya kamera tidak bolak-balik.
const EXIT_MARGIN: float = 0.8

var shot_id: String = ""
var title: String = ""
var subtitle: String = ""
## `flag`, `text`, dan `speaker` opsional (ID NPC; kosong = tokoh utama).
var callout: Dictionary = {}

var _area: Rect2 = Rect2()
var _condition: Dictionary = {}


func _init(data: Dictionary) -> void:
	var center: Vector3 = DataManager.read_vector3(data, "position", Vector3.ZERO)
	var size: Vector3 = DataManager.read_vector3(data, "size", Vector3.ONE)
	_area = Rect2(center.x - size.x * 0.5, center.z - size.z * 0.5, size.x, size.z)
	shot_id = DataManager.read_optional_string(data, "shot")
	title = DataManager.read_optional_string(data, "title")
	subtitle = DataManager.read_optional_string(data, "subtitle")
	if data.has("condition"):
		_condition = DataManager.read_dict(data, "condition")
	if data.has("callout"):
		callout = DataManager.read_dict(data, "callout")


func contains(point: Vector3, was_inside: bool) -> bool:
	var area: Rect2 = _area.grow(EXIT_MARGIN if was_inside else 0.0)
	return area.has_point(Vector2(point.x, point.z)) and GameState.is_condition_met(_condition)
