class_name DoorPortal3D
extends Interactable
## Pintu rumah di peta desa: pemain berdiri di depannya lalu menekan `interact` untuk masuk.
## Jalan keluarnya adalah MapExit di HouseInterior.

@export_file("*.tscn") var target_scene_path: String = ""
## Kunci di `spawns` map tujuan (`maps.json`); kosong = `player_spawn`.
@export var spawn_id: String = ""


func interact(_player_position: Vector3) -> void:
	EventBus.scene_change_requested.emit(target_scene_path, spawn_id)
