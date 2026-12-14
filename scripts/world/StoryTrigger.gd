class_name StoryTrigger
extends Area3D
## Memulai adegan cerita saat pemain masuk area, atau begitu map selesai dimuat.
##
## Kapan adegan boleh berjalan ditentukan `trigger_condition` di `dialogue.json`.

## Langkah fisika yang ditunggu setelah map dimuat sampai daftar overlap bisa dipercaya.
const SETTLE_FRAMES: int = 10

@export var dialogue_id: String = ""
## Bila diisi, pertarungan ini dijalankan dulu dan `dialogue_id` diputar setelah menang.
@export var encounter_id: String = ""
## Penghalang tambahan di luar `trigger_condition`, mis. untuk adegan opsional yang sudah lewat.
@export var blocked_by_flag: String = ""
@export var triggers_on_map_entered: bool = false

## `false` bila pemain kembali dari pertarungan atau memuat simpanan di dalam area ini,
## agar pemain yang kalah tidak langsung bertarung lagi sebelum keluar dan masuk kembali.
var _is_armed: bool = true
var _loaded_at_frame: int = 0


func _ready() -> void:
	_is_armed = not SceneFlow.is_restoring_position
	_loaded_at_frame = Engine.get_physics_frames()
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	if triggers_on_map_entered and _is_armed:
		EventBus.map_entered.connect(_on_event_bus_map_entered, CONNECT_ONE_SHOT)
	if not _is_armed:
		_arm_if_player_outside()


func _arm_if_player_outside() -> void:
	for frame: int in SETTLE_FRAMES:
		await get_tree().physics_frame
		# Map bisa ditinggalkan selagi menunggu.
		if not is_inside_tree():
			return
	_is_armed = not get_overlapping_bodies().any(
		func(body: Node3D) -> bool: return body is PlayerController3D)


func _trigger() -> void:
	if not blocked_by_flag.is_empty() and GameState.get_flag(blocked_by_flag):
		return
	if not GameState.can_trigger_dialogue(dialogue_id):
		return
	if encounter_id.is_empty():
		EventBus.dialogue_requested.emit(dialogue_id)
		return
	var request: BattleRequest = BattleRequest.new()
	request.encounter_id = encounter_id
	request.on_win_dialogue = dialogue_id
	EventBus.battle_requested.emit(request)


func _on_body_entered(body: Node3D) -> void:
	if not _is_armed or not body is PlayerController3D:
		return
	# Saat map baru dimuat, pemain sesaat tercatat di titik nol map sebelum dipindah ke pintu
	# masuknya. Pastikan ia memang masih di sini.
	while Engine.get_physics_frames() - _loaded_at_frame < SETTLE_FRAMES:
		await get_tree().physics_frame
		if not is_inside_tree() or not overlaps_body(body):
			return
	_trigger()


func _on_body_exited(body: Node3D) -> void:
	if body is PlayerController3D:
		_is_armed = true


func _on_event_bus_map_entered(_map_id: String, _display_name: String) -> void:
	# Menunggu semua node map siap menerima sinyal dialog.
	_trigger.call_deferred()
