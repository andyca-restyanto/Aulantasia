class_name MapExit
extends Area3D
## Pintu keluar menuju map lain. Selama `required_flag` belum menyala, pemain hanya
## mendapat pemberitahuan kenapa belum bisa lewat.
##
## Tujuannya bisa dialihkan tanpa mengubah scene lewat `exit_redirects` di `maps.json`: kuncinya
## `spawn_id` pintu ini, isinya `scene_path` dan `spawn_id` baru. `condition` (opsional) membatasi
## pengalihannya pada masa cerita tertentu.

@export_file("*.tscn") var target_scene_path: String = ""
## Kunci di `spawns` map tujuan (`maps.json`); kosong = `player_spawn`.
@export var spawn_id: String = ""
@export var required_flag: String = ""
## Kunci teks di tabel `notices` pada `field_text.json`.
@export var locked_notice_key: String = ""
## Pintu tertutup lagi setelah flag ini menyala; kosong = tidak pernah.
@export var blocked_by_flag: String = ""
## Seperti `locked_notice_key`, untuk `blocked_by_flag`.
@export var blocked_notice_key: String = ""


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node3D) -> void:
	if not body is PlayerController3D:
		return
	if not blocked_by_flag.is_empty() and GameState.get_flag(blocked_by_flag):
		if not blocked_notice_key.is_empty():
			EventBus.field_notice_requested.emit(blocked_notice_key, {})
	elif required_flag.is_empty() or GameState.get_flag(required_flag):
		_request_exit()
	elif not locked_notice_key.is_empty():
		EventBus.field_notice_requested.emit(locked_notice_key, {})


func _request_exit() -> void:
	var map: WorldMap = get_tree().current_scene as WorldMap
	var map_data: Dictionary = {} if map == null else DataManager.get_entry("maps", map.map_id)
	if map_data.has("exit_redirects"):
		var redirects: Dictionary = DataManager.read_dict(map_data, "exit_redirects")
		if redirects.has(spawn_id):
			var redirect: Dictionary = DataManager.read_dict(redirects, spawn_id)
			if (
					not redirect.has("condition")
					or GameState.is_condition_met(DataManager.read_dict(redirect, "condition"))):
				EventBus.scene_change_requested.emit(
					DataManager.read_string(redirect, "scene_path", target_scene_path),
					DataManager.read_optional_string(redirect, "spawn_id"))
				return
	EventBus.scene_change_requested.emit(target_scene_path, spawn_id)
