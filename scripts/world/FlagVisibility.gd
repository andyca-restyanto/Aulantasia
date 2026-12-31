class_name FlagVisibility
extends Node3D
## Menampilkan isinya hanya selama syarat flag cerita terpenuhi (mis. desa utuh lalu terbakar).
##
## Badan padat di dalamnya ikut mati selama tersembunyi, supaya pemain tidak tertahan benda tak terlihat.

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
		var body: StaticBody3D = shape.get_parent() as StaticBody3D
		if body != null:
			shape.set_deferred(&"disabled", not body.is_visible_in_tree())


func _on_event_bus_flag_changed(_flag_name: String, _value: bool) -> void:
	_refresh()
