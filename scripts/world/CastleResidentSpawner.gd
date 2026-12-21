class_name CastleResidentSpawner
extends Node3D
## Menempatkan rekrutan di fasilitas kastil sesuai spesialisasinya. Fasilitas dan `position`-nya dari
## `castle.json`; penghuninya semua karakter yang `castle_facility`-nya sama. Yang belum direkrut
## tetap dibuat, lalu muncul sendiri begitu syaratnya terpenuhi (CastleResidentNPC).

const NPC_SCENE: PackedScene = preload("res://scenes/world/NPC.tscn")
const RESIDENT_SCRIPT: GDScript = preload("res://scripts/world/CastleResidentNPC.gd")
## Jarak antarpenghuni yang berbagi satu fasilitas.
const SPACING: Vector3 = Vector3(1.1, 0.0, 0.0)

## Lantai yang diisi; -1 = ruang bawah tanah, 0 = halaman dan dermaga.
@export var floor_number: int = 1
## Kunci di `areas` pada `castle.json`. Bila diisi, hanya fasilitas di area itu yang dipakai dan
## `floor_number` diabaikan; wajib untuk scene yang berbagi lantai dengan scene lain.
@export var area_id: String = ""


func _ready() -> void:
	for facility_id: String in CastleRules.get_facilities_on_floor(floor_number, area_id):
		var facility: Dictionary = CastleRules.get_facility(facility_id)
		# `positions` (per karakter) menempatkan penghuni tambahan di titik yang sudah diuji bebas
		# tabrakan; yang tidak tercantum dijajarkan dari `position` dengan jarak SPACING.
		var positions: Dictionary = (
			DataManager.read_dict(facility, "positions") if facility.has("positions") else {})
		var has_position: bool = facility.has("position")
		if not has_position and positions.is_empty():
			continue
		var place: Vector3 = (
			DataManager.read_vector3(facility, "position", Vector3.ZERO) if has_position
			else Vector3.ZERO)
		for character_id: String in DataManager.get_ids("characters"):
			if (
					character_id == GameState.get_protagonist_id()
					or CastleRules.get_post(character_id) != facility_id):
				continue
			if positions.has(character_id):
				_spawn(character_id, facility_id,
					DataManager.read_vector3(positions, character_id, place))
				continue
			if not has_position:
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
