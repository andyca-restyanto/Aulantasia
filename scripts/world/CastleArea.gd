class_name CastleArea
extends Node3D
## Satu bagian kastil yang terbuka menurut level kastil (`castle.json`).
##
## Anak `Open` berisi ruangan yang sudah direnovasi, anak `Closed` reruntuhan yang menutupnya. Yang
## tidak berlaku disembunyikan beserta badan padat dan pintunya.

## Kunci di `areas` pada `castle.json`.
@export var area_id: String = ""
## 0 = areanya sendiri; 1 dan seterusnya = perluasannya yang ke berapa.
@export_range(0, 4) var expansion: int = 0

@onready var _open: Node3D = $Open
@onready var _closed: Node3D = $Closed


func _ready() -> void:
	EventBus.flag_changed.connect(_on_event_bus_flag_changed)
	_refresh()


func is_open() -> bool:
	return CastleRules.is_area_open(area_id, expansion)


func _refresh() -> void:
	_set_present(_open, is_open())
	_set_present(_closed, not is_open())


func _set_present(part: Node3D, is_present: bool) -> void:
	part.visible = is_present
	part.process_mode = PROCESS_MODE_INHERIT if is_present else PROCESS_MODE_DISABLED
	for shape: Node in part.find_children("*", "CollisionShape3D", true, false):
		shape.set_deferred(&"disabled", not is_present or _is_hidden_inside(shape, part))


## Benda di dalam `part` yang sedang disembunyikan syaratnya sendiri (mis. FlagBarrier) tidak boleh ikut
## padat.
func _is_hidden_inside(shape: Node, part: Node3D) -> bool:
	var node: Node = shape.get_parent()
	while node != part:
		var body: Node3D = node as Node3D
		if body != null and not body.visible:
			return true
		node = node.get_parent()
	return false


func _on_event_bus_flag_changed(_flag_name: String, _value: bool) -> void:
	_refresh()
