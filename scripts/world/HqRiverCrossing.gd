class_name HqRiverCrossing
extends RiverCrossing
## Pelayaran di jaringan sungai Aethel-Crown, dikemudikan Toby. Dermaga tujuannya adalah `spawn_id`
## yang diminta, dan scene serta arah kapalnya dari `docks` di `rivers.json`.


func _ready() -> void:
	var dock_id: String = SceneFlow.get_spawn_id()
	var docks: Dictionary = DataManager.get_entry("rivers", "docks")
	if docks.has(dock_id):
		var dock: Dictionary = DataManager.read_dict(docks, dock_id)
		target_scene_path = DataManager.read_string(dock, "scene_path", target_scene_path)
		# RiverCrossing melaju ke kiri hanya bila tujuannya `downstream_spawn_id`.
		downstream_spawn_id = dock_id if DataManager.read_bool(dock, "heads_left", false) else ""
	super()
