class_name FlagBarrier
extends StaticBody3D
## Penghalang yang hanya ada selama syarat flag cerita terpenuhi (mis. gerbang tertutup atau dinding
## kabut). Berbeda dengan FlagVisibility, badan padatnya ikut muncul dan hilang.

@export var required_flag: String = ""
@export var blocked_by_flag: String = ""


func _ready() -> void:
	EventBus.flag_changed.connect(_on_event_bus_flag_changed)
	_refresh()


func _refresh() -> void:
	visible = (
		(required_flag.is_empty() or GameState.get_flag(required_flag))
		and (blocked_by_flag.is_empty() or not GameState.get_flag(blocked_by_flag)))
	for shape: Node in find_children("*", "CollisionShape3D", true, false):
		shape.set_deferred(&"disabled", not visible)


func _on_event_bus_flag_changed(_flag_name: String, _value: bool) -> void:
	_refresh()
