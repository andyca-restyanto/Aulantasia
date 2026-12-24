class_name DialogueFraming
extends Node
## Memundurkan kamera selama dialog bila pemerannya tidak muat di jarak biasa, paling jauh
## `FieldCameraRig.STAGING_DISTANCE`. Dialog dengan adegan bergerak selalu memakai jarak itu, karena
## titik masuk dan geseran kameranya ditata untuk pandangan selebar itu. Percakapan biasa tidak berubah.

const CUTSCENE_ACTION: String = "play_cutscene"
const BLEND_SECONDS: float = 0.7
const STEP: float = 0.25
## Ruang kosong di sekitar badan pemeran, dalam unit.
const BODY_MARGIN: float = 0.6
const BODY_HEIGHT: float = 1.1
## Bagian setengah layar di bawah titik tengah yang tidak tertutup kotak dialog.
const FREE_BELOW: float = 0.5
## NPC yang lebih jauh dari ini tidak ikut dibingkai: ia memang tidak terlihat dari sini.
const CAST_REACH: float = 9.0

@export var player: Node3D
@export var camera_rig: FieldCameraRig


func _ready() -> void:
	EventBus.dialogue_started.connect(_on_event_bus_dialogue_started)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)


## Jarak terdekat antara jarak biasa dan `STAGING_DISTANCE` yang memuat semua pemeran.
func _find_distance(dialogue_id: String) -> float:
	var nodes: Array = DataManager.read_array(DataManager.get_dialogue(dialogue_id), "nodes")
	if _has_cutscene(nodes):
		return FieldCameraRig.STAGING_DISTANCE
	var places: Array[Vector3] = _get_cast_places(dialogue_id, nodes)
	var distance: float = camera_rig.distance
	while distance < FieldCameraRig.STAGING_DISTANCE:
		if places.all(_is_visible_from.bind(distance)):
			return distance
		distance += STEP
	return FieldCameraRig.STAGING_DISTANCE


func _has_cutscene(nodes: Array) -> bool:
	for node: Variant in nodes:
		for key: String in ["actions", "enter_actions"]:
			for action: Variant in (node as Dictionary).get(key, []):
				if (action as Dictionary).get("type") == CUTSCENE_ACTION:
					return true
	return false


## Tempat berdiri DialogueActor dialog itu dan NPC yang berbicara di dalamnya, dari titik fokus kamera.
func _get_cast_places(dialogue_id: String, nodes: Array) -> Array[Vector3]:
	var speakers: Array = nodes.map(
		func(node: Dictionary) -> String: return DataManager.read_optional_string(node, "speaker_id"))
	var places: Array[Vector3] = []
	var focus: Vector3 = player.global_position + camera_rig.target_offset
	for member: Node in get_tree().get_nodes_in_group(PartyStage.CAST_GROUP):
		var actor: DialogueActor = member as DialogueActor
		var npc: NPCInteractable = member as NPCInteractable
		var place: Vector3 = Vector3.INF
		if actor != null and actor.dialogue_id == dialogue_id:
			place = actor.get_stage_position()
		elif npc != null and npc.visible and speakers.has(npc.npc_id):
			place = npc.global_position
		if place != Vector3.INF and place.distance_to(player.global_position) <= CAST_REACH:
			places.append(place - focus)
	return places


func _is_visible_from(place: Vector3, distance: float) -> bool:
	var pitch: float = deg_to_rad(camera_rig.tilt_degrees)
	var view: Vector2 = get_viewport().get_visible_rect().size
	var up: Vector3 = Vector3(0.0, cos(pitch), -sin(pitch))
	var depth: float = distance + place.dot(Vector3(0.0, -sin(pitch), -cos(pitch)))
	var half_height: float = depth * tan(deg_to_rad(camera_rig.fov_degrees * 0.5))
	return (
		absf(place.x) + BODY_MARGIN <= half_height * view.x / view.y
		and place.dot(up) + BODY_HEIGHT <= half_height
		and place.dot(up) >= -half_height * FREE_BELOW)


func _on_event_bus_dialogue_started(dialogue_id: String) -> void:
	# Ucapan satu baris warga tidak ada di `dialogue.json`.
	if camera_rig.is_zone_active or not DataManager.has_entry("dialogue", dialogue_id):
		return
	if camera_rig.distance < FieldCameraRig.STAGING_DISTANCE:
		camera_rig.blend_stage(_find_distance(dialogue_id) / camera_rig.distance, BLEND_SECONDS)


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	camera_rig.blend_stage(1.0, BLEND_SECONDS)
