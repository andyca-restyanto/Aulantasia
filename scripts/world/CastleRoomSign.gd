class_name CastleRoomSign
extends Label3D
## Papan nama ruangan kastil. Tulisannya `name` fasilitas atau area itu di `castle.json`,
## atau nama ruangan tanpa fasilitas dari `rooms`.

## Kunci di `facilities` pada `castle.json`.
@export var facility_id: String = ""
## Kunci di `areas`; dipakai bila `facility_id` kosong, mis. di atas pintu menuju area itu.
@export var area_id: String = ""
## Kunci di `rooms`; dipakai bila keduanya kosong.
@export var room_id: String = ""


func _ready() -> void:
	if not facility_id.is_empty():
		text = DataManager.read_string(CastleRules.get_facility(facility_id), "name", facility_id)
	elif not area_id.is_empty():
		text = CastleRules.get_area_name(area_id)
	else:
		text = CastleRules.get_room_name(room_id)
