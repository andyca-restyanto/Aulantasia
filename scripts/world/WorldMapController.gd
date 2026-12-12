class_name WorldMapController
extends WorldMap
## World Map 2.5D: wilayah luas berskala miniatur yang menghubungkan semua kota.
##
## Pemain muncul di tempat terakhirnya di World Map (GameState) bila keluar dari lokasi yang tadi
## dimasukinya, atau di depan lokasi lain bila cerita membawanya ke sana lewat jalan lain.


func _ready() -> void:
	super()
	if not SceneFlow.has_field_position():
		GameState.remember_world_position(_get_arrival_location(), _player.global_position)


func _get_start_position(map_data: Dictionary) -> Vector3:
	if (
			not SceneFlow.has_field_position()
			and not GameState.world_location_id.is_empty()
			and _get_arrival_location() == GameState.world_location_id):
		return GameState.world_position
	return super(map_data)


## Lokasi yang baru ditinggalkan; kosong hanya bila World Map belum pernah dimasuki.
func _get_arrival_location() -> String:
	var spawn_id: String = SceneFlow.get_spawn_id()
	return GameState.world_location_id if spawn_id.is_empty() else spawn_id
