class_name AmbientCitizenSpawner
extends Node3D
## Membuat warga tanpa nama (AmbientCitizenNPC) untuk peta ini dari `towns` di `ambient_npcs.json`,
## dengan kunci `map_id` peta. Peta yang tidak terdaftar tidak punya warga tambahan.

const CITIZEN_SCENE: PackedScene = preload("res://scenes/world/AmbientCitizenNPC.tscn")
const TABLE: String = "ambient_npcs"


func _ready() -> void:
	var map: WorldMap = owner as WorldMap
	var towns: Dictionary = DataManager.get_entry(TABLE, "towns")
	if map == null or not towns.has(map.map_id):
		return
	var settings: Dictionary = DataManager.get_entry(TABLE, "settings")
	for citizen: Dictionary in DataManager.read_array(towns, map.map_id):
		var npc: AmbientCitizenNPC = CITIZEN_SCENE.instantiate()
		npc.setup_citizen(citizen, settings)
		add_child(npc, true)
