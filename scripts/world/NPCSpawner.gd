class_name NPCSpawner
extends Node3D
## Menempatkan semua warga dari `npcs.json` yang `placements`-nya menyebut scene map ini.
## Warga dengan `condition` tetap dibuat, lalu muncul atau hilang sendiri mengikuti flag cerita.

const NPC_SCENE: PackedScene = preload("res://scenes/world/NPC.tscn")
const ID_PREFIX: String = "npc_"


func _ready() -> void:
	# `owner` = root map; `current_scene` belum tentu terpasang saat map baru dimuat.
	var scene_path: String = owner.scene_file_path
	for npc_id: String in DataManager.get_ids("npcs"):
		var npc_data: Dictionary = DataManager.get_entry("npcs", npc_id)
		for placement: Variant in DataManager.read_array(npc_data, "placements"):
			var data: Dictionary = placement if placement is Dictionary else {}
			if DataManager.read_string(data, "scene_path", "") == scene_path:
				_spawn(npc_id, data)


func _spawn(npc_id: String, placement: Dictionary) -> void:
	var npc: NPCInteractable = NPC_SCENE.instantiate()
	npc.name = npc_id.trim_prefix(ID_PREFIX).to_pascal_case()
	npc.setup_placement(npc_id, placement)
	add_child(npc, true)
