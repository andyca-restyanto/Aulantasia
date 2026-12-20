class_name CastleRoamerSpawner
extends Node3D
## Menempatkan rekrutan tanpa ruangan di koridor atau taman. Undiannya (`GameState.castle_spots`)
## bertahan sampai pemain bermalam, jadi mereka tidak berpindah setiap kali pemain masuk lagi.

const NPC_SCENE: PackedScene = preload("res://scenes/world/NPC.tscn")
const ROAMER_SCRIPT: GDScript = preload("res://scripts/world/CastleRoamerNPC.gd")

## Lantai yang diisi; 0 = halaman kastil.
@export var floor_number: int = 1
## Kunci di `areas` pada `castle.json`. Bila diisi, hanya titik di area itu yang dipakai dan
## `floor_number` diabaikan.
@export var area_id: String = ""


func _ready() -> void:
	if not CastleRules.is_owned():
		return
	CastleRules.assign_spots()
	for character_id: String in GameState.castle_spots:
		var spot: Dictionary = CastleRules.get_spot(GameState.castle_spots[character_id])
		if CastleRules.is_area_in(
				DataManager.read_string(spot, "area", ""), floor_number, area_id):
			_spawn(character_id, spot)


func _spawn(character_id: String, spot: Dictionary) -> void:
	var npc: NPCInteractable = NPC_SCENE.instantiate()
	npc.set_script(ROAMER_SCRIPT)
	var roamer: CastleRoamerNPC = npc as Node as CastleRoamerNPC
	roamer.name = "Roamer" + character_id.to_pascal_case()
	roamer.setup_roamer(character_id, spot)
	roamer.position = DataManager.read_vector3(spot, "position", Vector3.ZERO)
	add_child(roamer)
