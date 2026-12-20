class_name CastleRoomSign
extends Label3D
## Papan nama ruangan kastil. Tulisannya `name` fasilitas atau area itu di `castle.json`.

## Kunci di `facilities` pada `castle.json`.
@export var facility_id: String = ""
## Kunci di `areas`; dipakai bila `facility_id` kosong, mis. di atas pintu menuju area itu.
@export var area_id: String = ""


func _ready() -> void:
	if facility_id.is_empty():
		text = CastleRules.get_area_name(area_id)
		return
	text = DataManager.read_string(CastleRules.get_facility(facility_id), "name", facility_id)
