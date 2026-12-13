class_name FieldCutscene
extends Node3D
## Dasar adegan singkat di peta, dijalankan aksi dialog `play_cutscene` dengan `cutscene_id` yang sama.
## Pakai `pause_dialogue: true` pada aksinya supaya dialog menunggu sampai adegannya selesai.
##
## Kelas turunan cukup mengisi `_play()`.

## `type` aksi dialog yang dijalankan node ini.
const ACTION_TYPE: String = "play_cutscene"
const GROUP: StringName = &"field_cutscenes"

@export var cutscene_id: String = ""


func _ready() -> void:
	add_to_group(GROUP)
	EventBus.cutscene_requested.connect(_on_event_bus_cutscene_requested)


## `false` bila peta sekarang tidak punya adegan itu, sehingga dialog tidak perlu menunggunya.
static func is_available(tree: SceneTree, id: String) -> bool:
	return tree.get_nodes_in_group(GROUP).any(
		func(cutscene: FieldCutscene) -> bool: return cutscene.cutscene_id == id)


## Adegannya; boleh memakai `await`.
func _play() -> void:
	pass


func _wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout


func _on_event_bus_cutscene_requested(requested_id: String) -> void:
	if requested_id != cutscene_id:
		return
	await _play()
	EventBus.cutscene_action_completed.emit(ACTION_TYPE)
