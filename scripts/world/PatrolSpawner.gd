class_name PatrolSpawner
extends Node3D
## Membuat pasukan patroli Zepharion untuk peta ini dari `towns` di `patrols.json`, dengan kunci
## `map_id` peta (atau `map_id` di dalam datanya). Patroli muncul dan hilang sendiri mengikuti flag cerita. Yang sudah dikalahkan muncul
## lagi di kota ber-`respawn_area` (lihat PatrolRules).

const PATROL_SCENE: PackedScene = preload("res://scenes/world/ZepharionPatrol.tscn")

@export var player: PlayerController3D


func _ready() -> void:
	var map: WorldMap = owner as WorldMap
	var towns: Dictionary = PatrolRules.get_towns()
	if map == null:
		return
	var settings: Dictionary = DataManager.get_entry(PatrolRules.TABLE, "settings")
	for town_id: String in towns:
		var town: Dictionary = DataManager.read_dict(towns, town_id)
		if PatrolRules.get_map_id(town_id, town) != map.map_id:
			continue
		for data: Dictionary in DataManager.read_array(town, "patrols"):
			var patrol: ZepharionPatrol = PATROL_SCENE.instantiate()
			patrol.setup(data, settings, DataManager.read_dict(town, "condition"), player)
			add_child(patrol, true)
