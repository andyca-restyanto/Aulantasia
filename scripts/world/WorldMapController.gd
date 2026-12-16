class_name WorldMapController
extends WorldMap
## World Map 2.5D: wilayah luas berskala miniatur yang menghubungkan semua kota. Dipakai peta Utara
## dan Barat (`world_map`) serta peta Central (`central_map`); ID lokasinya tidak boleh kembar.
##
## Pemain muncul di tempat terakhirnya di World Map (GameState) bila keluar dari lokasi yang tadi
## dimasukinya, atau di depan lokasi lain bila cerita membawanya ke sana lewat jalan lain.

## Posisi tersimpan yang lebih jauh dari titik masuk lokasinya dianggap usang, mis. dari simpanan
## sebelum tata letak peta berubah.
const MAXIMUM_RETURN_DISTANCE: float = 8.0


func _ready() -> void:
	super()
	if not SceneFlow.has_field_position():
		GameState.remember_world_position(_get_arrival_location(), _player.global_position)


func _get_start_position(map_data: Dictionary) -> Vector3:
	var entrance: Vector3 = super(map_data)
	if (
			not SceneFlow.has_field_position()
			and not GameState.world_location_id.is_empty()
			and _get_arrival_location() == GameState.world_location_id
			and _is_near_location(map_data, GameState.world_position)):
		return GameState.world_position
	return entrance


func _is_near_location(map_data: Dictionary, position_in_world: Vector3) -> bool:
	var spawns: Dictionary = DataManager.read_dict(map_data, "spawns")
	if not spawns.has(GameState.world_location_id):
		return false
	return position_in_world.distance_to(DataManager.read_vector3(
		spawns, GameState.world_location_id, Vector3.ZERO)) <= MAXIMUM_RETURN_DISTANCE


## Lokasi yang baru ditinggalkan; kosong hanya bila World Map belum pernah dimasuki.
func _get_arrival_location() -> String:
	var spawn_id: String = SceneFlow.get_spawn_id()
	return GameState.world_location_id if spawn_id.is_empty() else spawn_id
