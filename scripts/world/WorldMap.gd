class_name WorldMap
extends Node3D
## Root scene world map: menempatkan pemimpin party (GameState) di titik spawn map lalu mengumumkannya via EventBus.

## ID entri di data/json/maps.json.
@export var map_id: String = "world_map"

@onready var _player: PlayerController3D = %Player
@onready var _camera_rig: FieldCameraRig = %CameraRig


func _ready() -> void:
	var map_data: Dictionary = DataManager.get_entry("maps", map_id)
	_player.global_position = DataManager.read_vector3(map_data, "player_spawn", _player.global_position)
	_player.setup(GameState.get_party_leader())
	_camera_rig.snap_to_target()
	EventBus.map_entered.emit(map_id, DataManager.read_string(map_data, "display_name", map_id))
