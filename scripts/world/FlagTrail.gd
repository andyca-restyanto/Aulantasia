class_name FlagTrail
extends Node
## Memunculkan jalan setapak tersembunyi di World Map setelah flag cerita menyala.
##
## Bentuk jalannya digambar di kanal alfa `world_ground.png` (255 = tidak ada jalan). Petak `Terrain`
## yang tidak disebut di sini tidak pernah menampilkannya.

const VISIBILITY_PARAMETER: StringName = &"trail_visibility"

@export var terrain: GeometryInstance3D
@export var required_flag: String = ""


func _ready() -> void:
	EventBus.flag_changed.connect(_on_event_bus_flag_changed)
	_refresh()


func _refresh() -> void:
	terrain.set_instance_shader_parameter(
		VISIBILITY_PARAMETER, 1.0 if GameState.get_flag(required_flag) else 0.0)


func _on_event_bus_flag_changed(flag_name: String, _value: bool) -> void:
	if flag_name == required_flag:
		_refresh()
