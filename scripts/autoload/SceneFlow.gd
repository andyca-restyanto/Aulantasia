extends Node
## Perpindahan scene yang diminta cerita: ganti map, masuk dan keluar pertarungan, dan akhir chapter.
##
## Permintaan datang lewat EventBus. Bila dialog sedang berjalan, perpindahan ditunda sampai
## dialog itu ditutup. Setelah bertarung, pemain kembali ke scene dan posisi semula.

const BATTLE_SCENE: PackedScene = preload("res://scenes/battle/BattleArena.tscn")
const WAR_BATTLE_SCENE: PackedScene = preload("res://scenes/battle/WarBattleArena.tscn")
## Lama pesan menang/kalah terlihat sebelum kembali ke field.
const BATTLE_RESULT_SECONDS: float = 3.5

## Lama layar gelap memudar setelah pindah scene.
const FADE_SECONDS: float = 0.5
## Di atas semua UI lain.
const FADE_LAYER: int = 100

## `true` selama scene dimuat ulang setelah pertarungan atau dari simpanan.
var is_restoring_position: bool = false

## Perpindahan yang menunggu dialog selesai.
var _pending: Callable
var _is_in_dialogue: bool = false
## Pertarungan yang sedang berjalan; `null` di luar pertarungan.
var _battle: BattleRequest
## War Battle yang sedang berjalan; `null` di luar itu.
var _war_battle: WarBattleRequest
var _return_scene_path: String = ""
## Gerakan pemain di map lama setelah pindah diminta tidak boleh terbawa ke map baru.
var _is_changing_map: bool = false
var _has_field_position: bool = false
var _field_position: Vector3 = Vector3.ZERO
## Titik masuk map sekarang; kunci `spawns` di `maps.json`.
var _spawn_id: String = ""
var _fade: ColorRect
var _fade_tween: Tween
## Lama memudar yang diminta untuk perpindahan berikutnya; 0 = layar langsung berganti.
var _requested_fade_seconds: float = 0.0


func _ready() -> void:
	# Tetap berjalan saat game dijeda selama layar memudar ke hitam.
	process_mode = Node.PROCESS_MODE_ALWAYS
	_create_fade()
	get_tree().scene_changed.connect(_on_scene_changed)
	EventBus.scene_change_requested.connect(_on_event_bus_scene_change_requested)
	EventBus.scene_fade_requested.connect(_on_event_bus_scene_fade_requested)
	EventBus.battle_requested.connect(_on_event_bus_battle_requested)
	EventBus.dialogue_started.connect(_on_event_bus_dialogue_started)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)
	EventBus.battle_finished.connect(_on_event_bus_battle_finished)
	EventBus.war_battle_requested.connect(_on_event_bus_war_battle_requested)
	EventBus.war_battle_retry_requested.connect(_on_event_bus_war_battle_retry_requested)
	EventBus.war_battle_finished.connect(_on_event_bus_war_battle_finished)
	EventBus.player_moved.connect(_on_event_bus_player_moved)


## Posisi pemain saat map dimuat: posisi terakhirnya bila kembali dari pertarungan,
## atau titik masuk yang diminta pintu keluar map sebelumnya.
func get_field_position(map_data: Dictionary, fallback: Vector3) -> Vector3:
	if _has_field_position:
		return _field_position
	if not _spawn_id.is_empty():
		return DataManager.read_vector3(
			DataManager.read_dict(map_data, "spawns"), _spawn_id, fallback)
	return DataManager.read_vector3(map_data, "player_spawn", fallback)


## `true` sejak pindah map atau pertarungan diminta sampai scene barunya siap.
func is_changing_scene() -> bool:
	return (
		_is_changing_map or _battle != null or _war_battle != null or _pending.is_valid())


## `true` bila pemain sudah punya posisi di map ini, mis. saat kembali dari pertarungan.
func has_field_position() -> bool:
	return _has_field_position


## Titik masuk map yang diminta pintu keluar map sebelumnya; kosong bila tidak disebut.
func get_spawn_id() -> String:
	return _spawn_id


## Scene dan posisi pemain sekarang, dalam bentuk yang bisa disimpan sebagai JSON.
func get_location() -> Dictionary:
	var location: Dictionary = {
		"scene_path": get_tree().current_scene.scene_file_path,
		"spawn_id": _spawn_id,
	}
	var map: WorldMap = get_tree().current_scene as WorldMap
	if map != null:
		location["map_id"] = map.map_id
	if _has_field_position:
		location["position"] = [_field_position.x, _field_position.y, _field_position.z]
	return location


func is_location_valid(location: Dictionary) -> bool:
	return ResourceLoader.exists(
		DataManager.read_string(location, "scene_path", ""), "PackedScene")


## Pindah ke lokasi dari `get_location()`.
func restore_location(location: Dictionary) -> void:
	_change_scene.call_deferred(
		DataManager.read_string(location, "scene_path", ""),
		DataManager.read_optional_string(location, "spawn_id"))
	_restore_position.call_deferred(location)


## Kembali ke field seperti sebelum pertarungan yang kalah; dipakai GameOverUI bila belum ada
## simpanan. HP dan spell charge party masih seperti sebelum bertarung (lihat TurnManager).
func return_after_defeat() -> void:
	_return_to_field("")


func _restore_position(location: Dictionary) -> void:
	if location.has("position"):
		_field_position = DataManager.read_vector3(location, "position", Vector3.ZERO)
		_has_field_position = true
	is_restoring_position = true
	await get_tree().scene_changed
	is_restoring_position = false


func _run_after_dialogue(transition: Callable) -> void:
	if not _is_in_dialogue:
		# Permintaan bisa datang dari callback fisika (area pemicu), saat scene tidak boleh dilepas.
		transition.call_deferred()
		return
	if _pending.is_valid():
		push_warning("SceneFlow: satu dialog hanya boleh meminta satu perpindahan scene; yang terakhir dipakai.")
	_pending = transition


func _change_scene(scene_path: String, spawn_id: String) -> void:
	if not ResourceLoader.exists(scene_path, "PackedScene"):
		push_warning("SceneFlow: scene '%s' belum ada, tetap di scene sekarang." % scene_path)
		_requested_fade_seconds = 0.0
		return
	_is_changing_map = true
	_has_field_position = false
	_spawn_id = spawn_id
	if _requested_fade_seconds > 0.0:
		await _fade_out(_requested_fade_seconds)
	var error: Error = get_tree().change_scene_to_file(scene_path)
	if error != OK:
		# `scene_changed` tidak akan datang, jadi kunci pindah map dan layar hitamnya dilepas di sini.
		push_error("SceneFlow: gagal membuka '%s' (%s)." % [scene_path, error_string(error)])
		_is_changing_map = false
		_requested_fade_seconds = 0.0
		_fade.modulate.a = 0.0


func _start_battle(request: BattleRequest) -> void:
	# Pemain sudah keluar map pada frame yang sama; pertarungannya gugur.
	if _is_changing_map:
		return
	if _battle != null:
		push_warning("SceneFlow: pertarungan '%s' masih berjalan." % _battle.encounter_id)
		return
	if not DataManager.has_entry("encounters", request.encounter_id):
		push_error("SceneFlow: encounter '%s' tidak ada di encounters.json." % request.encounter_id)
		return
	_battle = request
	_remember_return_scene()
	var arena: BattleArena = BATTLE_SCENE.instantiate()
	arena.setup(request)
	get_tree().change_scene_to_node(arena)


func _start_war_battle(request: WarBattleRequest) -> void:
	if _is_changing_map:
		return
	if not DataManager.has_entry("war_battles", request.war_battle_id):
		push_error("SceneFlow: War Battle '%s' tidak ada di war_battles.json." % request.war_battle_id)
		return
	_war_battle = request
	_remember_return_scene()
	_open_war_arena(false)


func _open_war_arena(is_retry: bool) -> void:
	var data: Dictionary = DataManager.get_entry("war_battles", _war_battle.war_battle_id)
	var scene_path: String = DataManager.read_optional_string(data, "scene_path")
	var scene: PackedScene = WAR_BATTLE_SCENE if scene_path.is_empty() else load(scene_path)
	var arena: WarBattleArena = scene.instantiate()
	arena.setup(_war_battle.war_battle_id, is_retry)
	get_tree().change_scene_to_node(arena)


func _remember_return_scene() -> void:
	var current_scene: Node = get_tree().current_scene
	_return_scene_path = "" if current_scene == null else current_scene.scene_file_path
	if _return_scene_path.is_empty():
		_return_scene_path = ProjectSettings.get_setting("application/run/main_scene", "")
	# `player_moved` hanya dipancarkan saat pemain berjalan sendiri, jadi setelah digerakkan adegan
	# (mis. RallyTrigger) posisi yang tercatat masih yang lama.
	var map: WorldMap = current_scene as WorldMap
	if map != null:
		_field_position = map.get_player_position()
		_has_field_position = true


## `win_dialogue` diputar setelah field dimuat; kosong = tidak ada.
func _return_to_field(win_dialogue: String) -> void:
	is_restoring_position = true
	get_tree().change_scene_to_file(_return_scene_path)
	await get_tree().scene_changed
	is_restoring_position = false
	var map: WorldMap = get_tree().current_scene as WorldMap
	if map != null:
		await map.leave_exit_area()
	if win_dialogue.is_empty():
		return
	if not EventBus.dialogue_requested.has_connections():
		push_warning("SceneFlow: '%s' tidak punya DialogueBox untuk dialog '%s'." % [
			_return_scene_path, win_dialogue])
	EventBus.dialogue_requested.emit(win_dialogue)


## Game dijeda supaya pemain tidak bisa bergerak atau membuka menu selama layar menggelap.
func _fade_out(seconds: float) -> void:
	if _fade_tween != null:
		_fade_tween.kill()
	get_tree().paused = true
	_fade_tween = create_tween()
	_fade_tween.tween_property(_fade, "modulate:a", 1.0, seconds)
	await _fade_tween.finished
	get_tree().paused = false


func _create_fade() -> void:
	var layer: CanvasLayer = CanvasLayer.new()
	layer.layer = FADE_LAYER
	add_child(layer)
	_fade = ColorRect.new()
	_fade.color = Color.BLACK
	_fade.modulate.a = 0.0
	_fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_fade.set_anchors_preset(Control.PRESET_FULL_RECT)
	layer.add_child(_fade)


func _on_scene_changed() -> void:
	_is_changing_map = false
	if _fade_tween != null:
		_fade_tween.kill()
	_fade.modulate.a = 1.0
	_fade_tween = create_tween()
	_fade_tween.tween_property(
		_fade, "modulate:a", 0.0,
		_requested_fade_seconds if _requested_fade_seconds > 0.0 else FADE_SECONDS)
	_requested_fade_seconds = 0.0


func _on_event_bus_scene_change_requested(scene_path: String, spawn_id: String) -> void:
	_run_after_dialogue(_change_scene.bind(scene_path, spawn_id))


func _on_event_bus_scene_fade_requested(seconds: float) -> void:
	_requested_fade_seconds = seconds


func _on_event_bus_battle_requested(request: BattleRequest) -> void:
	_run_after_dialogue(_start_battle.bind(request))


func _on_event_bus_dialogue_started(_dialogue_id: String) -> void:
	_is_in_dialogue = true


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	_is_in_dialogue = false
	if _pending.is_valid():
		var transition: Callable = _pending
		_pending = Callable()
		transition.call()


## Kalah membuka layar Game Over di arena; menang, kabur, dan kalah latihan kembali ke field.
func _on_event_bus_battle_finished(is_victory: bool) -> void:
	# `null` bila BattleArena dijalankan sendirian (F6).
	if _battle == null:
		return
	await get_tree().create_timer(BATTLE_RESULT_SECONDS).timeout
	var finished_battle: BattleRequest = _battle
	_battle = null
	# Latihan: menang atau kalah, HP dan charge dipulihkan sebelum kembali ke peta.
	var encounter: Dictionary = DataManager.get_encounter(finished_battle.encounter_id)
	if encounter.has("heals_after") and DataManager.read_bool(encounter, "heals_after", false):
		GameState.heal_all_party()
	var arena: BattleArena = get_tree().current_scene as BattleArena
	if not is_victory and arena != null and arena.is_game_over():
		EventBus.game_over_requested.emit()
		return
	_return_to_field(finished_battle.on_win_dialogue if is_victory else "")


func _on_event_bus_war_battle_requested(request: WarBattleRequest) -> void:
	_run_after_dialogue(_start_war_battle.bind(request))


func _on_event_bus_war_battle_retry_requested() -> void:
	# `null` bila WarBattleArena dijalankan sendirian (F6).
	if _war_battle == null:
		get_tree().reload_current_scene()
		return
	_open_war_arena(true)


func _on_event_bus_war_battle_finished(is_victory: bool) -> void:
	if _war_battle == null:
		return
	var finished_battle: WarBattleRequest = _war_battle
	_war_battle = null
	if is_victory:
		if not finished_battle.return_spawn_id.is_empty():
			_spawn_id = finished_battle.return_spawn_id
			_has_field_position = false
		_return_to_field(finished_battle.on_win_dialogue)
		return
	_change_scene(ProjectSettings.get_setting("application/run/main_scene", ""), "")


func _on_event_bus_player_moved(world_position: Vector3) -> void:
	if _is_changing_map:
		return
	_has_field_position = true
	_field_position = world_position
