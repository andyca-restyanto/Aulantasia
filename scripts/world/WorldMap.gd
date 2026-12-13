class_name WorldMap
extends Node3D
## Root semua scene peta (lihat FieldBase.tscn): menempatkan tokoh utama di titik spawn map dan
## mengumumkannya via EventBus. Anggota party lain tidak tampil saat menjelajah (lihat PartyStage).

## ID entri di data/json/maps.json.
@export var map_id: String = "world_map"

@onready var _player: PlayerController3D = %Player
@onready var _camera_rig: FieldCameraRig = %CameraRig


func _ready() -> void:
	var map_data: Dictionary = DataManager.get_entry("maps", map_id)
	_player.global_position = _get_start_position(map_data)
	_player.setup(GameState.get_protagonist_id())
	_camera_rig.snap_to_target()
	EventBus.map_entered.emit(map_id, DataManager.read_string(map_data, "display_name", map_id))


## Bisa diganti kelas turunan (lihat WorldMapController).
func _get_start_position(map_data: Dictionary) -> Vector3:
	return SceneFlow.get_field_position(map_data, _player.global_position)
