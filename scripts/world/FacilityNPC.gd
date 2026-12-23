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


## Rekrutan yang mengambil alih layanan ini di markas (`successor` di `shops.json`: Marlow untuk
## penginapan, Corvina untuk toko perlengkapan). Kosong selama ia belum direkrut.
func get_successor_id() -> String:
	var character_id: String = DataManager.read_optional_string(_facility, "successor")
	return character_id if GameState.is_recruited(character_id) else ""


func _is_present() -> bool:
	return super() and not npc_id.is_empty() and _is_allowed()


## Di markas, petarung tidak boleh menjaga toko atau penginapan (CastleRules).
func _is_allowed() -> bool:
	if town_id != CastleRules.TOWN_ID or CastleRules.can_run_service(npc_id):
		return true
	push_warning("FacilityNPC: petarung '%s' tidak boleh menjaga '%s' di markas." % [
		npc_id, facility_id])
	return false
