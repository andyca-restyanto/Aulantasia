class_name FacilityNPC
extends NPCInteractable
## Penjaga fasilitas desa (toko atau penginapan). Identitasnya dari `npc_id` fasilitas itu di
## `shops.json`, ucapannya dari `npcs.json`.

## ID desa di `shops.json`.
@export var town_id: String = ""
## Kunci fasilitas di desa itu: `item_shop`, `armor_shop`, `rune_shop`, atau `inn`.
@export var facility_id: String = ""

var _facility: Dictionary = {}


func _ready() -> void:
	_facility = DataManager.read_dict(DataManager.get_entry("shops", town_id), facility_id)
	npc_id = DataManager.read_string(_facility, "npc_id", "")
	_npc_dialogues = DataManager.read_array(DataManager.get_entry("npcs", npc_id), "dialogues")
	super()


func _is_present() -> bool:
	return super() and not npc_id.is_empty()
