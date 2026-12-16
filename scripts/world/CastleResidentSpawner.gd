class_name CastleResidentSpawner
extends Node3D
## Menempatkan rekrutan di fasilitas kastil sesuai spesialisasinya. Fasilitas dan `position`-nya dari
## `castle.json`; penghuninya semua karakter yang `castle_facility`-nya sama. Yang belum direkrut
## tetap dibuat, lalu muncul sendiri begitu syaratnya terpenuhi (CastleResidentNPC).

const NPC_SCENE: PackedScene = preload("res://scenes/world/NPC.tscn")
const RESIDENT_SCRIPT: GDScript = preload("res://scripts/world/CastleResidentNPC.gd")
## Jarak antarpenghuni yang berbagi satu fasilitas.
const SPACING: Vector3 = Vector3(1.1, 0.0, 0.0)

## Lantai yang diisi; -1 = ruang bawah tanah.
@export var floor_number: int = 1


func _ready() -> void:
	for facility_id: String in CastleRules.get_facilities_on_floor(floor_number):
		var facility: Dictionary = CastleRules.get_facility(facility_id)
		if not facility.has("position"):
			continue
		var place: Vector3 = DataManager.read_vector3(facility, "position", Vector3.ZERO)
		for character_id: String in DataManager.get_ids("characters"):
			var data: Dictionary = DataManager.get_character(character_id)
			if (
					character_id == GameState.get_protagonist_id()
					or DataManager.read_optional_string(data, "castle_facility") != facility_id):
				continue
			_spawn(character_id, facility_id, place)
			place += SPACING


func _spawn(character_id: String, facility_id: String, place: Vector3) -> void:
	var npc: NPCInteractable = NPC_SCENE.instantiate()
	npc.set_script(RESIDENT_SCRIPT)
	var resident: CastleResidentNPC = npc as Node as CastleResidentNPC
	resident.name = character_id.to_pascal_case()
	resident.setup_resident(character_id, facility_id)
	resident.position = place
	add_child(resident)
