class_name WorldMap
extends Node3D
## Root semua scene peta (lihat FieldBase.tscn): menempatkan pemimpin party (GameState) di titik spawn map, mengumumkannya
## via EventBus, dan mengganti karakter yang tampil saat pemimpin party berubah.

## ID entri di data/json/maps.json.
@export var map_id: String = "world_map"

@onready var _player: PlayerController3D = %Player
@onready var _camera_rig: FieldCameraRig = %CameraRig


func _ready() -> void:
	var map_data: Dictionary = DataManager.get_entry("maps", map_id)
	_player.global_position = _get_start_position(map_data)
	_player.setup(GameState.get_party_leader())
	_camera_rig.snap_to_target()
	EventBus.party_changed.connect(_on_event_bus_party_changed)
	EventBus.map_entered.emit(map_id, DataManager.read_string(map_data, "display_name", map_id))


## Bisa diganti kelas turunan (lihat WorldMapController).
func _get_start_position(map_data: Dictionary) -> Vector3:
	return SceneFlow.get_field_position(map_data, _player.global_position)


func _on_event_bus_party_changed(_party_slots: Array[String]) -> void:
	var leader_id: String = GameState.get_party_leader()
	if leader_id != GameState.EMPTY_SLOT and leader_id != _player.character_id:
		_player.setup(leader_id)
