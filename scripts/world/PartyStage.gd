class_name PartyStage
extends Node3D
## Memunculkan anggota party (aktif dan cadangan) dan Guest hanya selama dialog yang melibatkan mereka. Saat
## menjelajah, yang tampil di peta hanya tokoh utama.
##
## Begitu dialog dimulai, setiap anggota yang punya baris di dialog itu melangkah keluar dari posisi
## pemain ke tempat kosong di sekitarnya, lalu dihapus saat dialog selesai. Yang sudah tampil sebagai
## DialogueActor dialog itu atau sebagai NPC di peta dilewati supaya tidak kembar.

const ACTOR_SCENE: PackedScene = preload("res://scenes/world/DialogueActor.tscn")
## Semua DialogueActor dan NPCInteractable; keduanya punya `npc_id`.
const CAST_GROUP: StringName = &"cast"
## Lapisan fisika dinding dan benda padat.
const SOLID_MASK: int = 1
const BODY_RADIUS: float = 0.28
## Untuk memeriksa jalannya. Harus lebih kecil dari badan pemain (0.25): benda yang sudah tersentuh di
## titik awal diabaikan fisika, jadi rekan pemain yang menempel ke meja bisa melangkah menembusnya.
const PATH_RADIUS: float = 0.2
const BODY_HEIGHT: float = 0.5
## Beda tinggi tanah yang masih boleh ditempati, mis. di tangga. Lebih dari ini berarti di bawah atau di atas teras.
const MAX_GROUND_STEP: float = 0.3
## Beda yang lebih kecil dari ini dianggap rata.
const FLAT_GROUND_STEP: float = 0.05
## Penghuni kastil yang lebih jauh dari ini dipanggil mendekat bila ikut berbicara.
const TALKING_DISTANCE: float = 6.0
## Pembicara yang lebih jauh dari ini dari pemain kemungkinan di luar layar (hanya untuk log debug).
const MISSING_CAST_DISTANCE: float = 9.0

@export var player: PlayerController3D
## Tempat berdiri di sekitar pemain, dari yang diutamakan. Dikalikan `miniature_scale` pemain.
@export var spots: Array[Vector3] = [
	Vector3(-0.95, 0.0, 0.2), Vector3(0.95, 0.0, 0.2),
	Vector3(-1.85, 0.0, 0.4), Vector3(1.85, 0.0, 0.4),
	Vector3(-0.5, 0.0, 0.95), Vector3(0.5, 0.0, 0.95),
	Vector3(-1.4, 0.0, 1.15), Vector3(1.4, 0.0, 1.15),
	Vector3(-0.6, 0.0, -0.8), Vector3(0.6, 0.0, -0.8),
	Vector3(-1.0, 0.0, -0.35), Vector3(1.0, 0.0, -0.35),
	Vector3(-1.9, 0.0, -0.3), Vector3(1.9, 0.0, -0.3),
]
## Jarak minimal ke pemeran dan NPC lain.
@export_range(0.1, 2.0, 0.05) var clearance: float = 0.7

var _actors: Array[DialogueActor] = []


func _ready() -> void:
	EventBus.dialogue_started.connect(_on_event_bus_dialogue_started)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)


## Anggota party, Guest, dan spesialis markas yang berbicara di dialog itu, urut kemunculannya.
## Cadangan ikut dihitung karena syarat `in_party` juga terpenuhi olehnya.
func _get_speaking_members(dialogue_id: String) -> Array[String]:
	var party: Array[String] = (
		GameState.active_party + GameState.reserve_party + GameState.guest_party
		+ GameState.hq_specialists)
	var speakers: Array[String] = []
	for node: Variant in DataManager.read_array(DataManager.get_dialogue(dialogue_id), "nodes"):
		if not node is Dictionary:
			continue
		var speaker_id: String = DataManager.read_optional_string(node, "speaker_id")
		if (
				party.has(speaker_id) and not speakers.has(speaker_id)
				and speaker_id != player.character_id):
			speakers.append(speaker_id)
	return speakers


func _stage_party(dialogue_id: String) -> void:
	var members: Array[String] = _get_speaking_members(dialogue_id)
	var taken: Array[Vector3] = []
	for member: Node in get_tree().get_nodes_in_group(CAST_GROUP):
		var actor: DialogueActor = member as DialogueActor
		var npc: NPCInteractable = member as NPCInteractable
		if actor != null and actor.dialogue_id == dialogue_id:
			members.erase(actor.npc_id)
			taken.append(actor.global_position)
		elif npc != null and npc.visible:
			if npc is CastleResidentNPC and members.has(npc.npc_id) and _is_far(npc):
				# Posnya di ujung lain kastil: ia datang ke dekat pemain, jadi posnya kosong dulu.
				(npc as CastleResidentNPC).step_aside()
				continue
			members.erase(npc.npc_id)
			taken.append(npc.global_position)
	var origin: Vector3 = player.global_position
	for spot: Vector3 in spots:
		if members.is_empty():
			return
		var place: Vector3 = _stand_on_ground(origin + spot * player.miniature_scale)
		if absf(place.y - origin.y) > MAX_GROUND_STEP * player.miniature_scale:
			continue
		if _is_free(origin, place, taken):
			taken.append(place)
			_add_actor(members.pop_front(), dialogue_id, origin, place)


func _is_far(npc: Node3D) -> bool:
	return npc.global_position.distance_to(player.global_position) > TALKING_DISTANCE


## Titik itu setinggi tanah di bawahnya; tetap seperti semula bila tanahnya rata dengan pemain.
func _stand_on_ground(place: Vector3) -> Vector3:
	var lift: Vector3 = Vector3.UP * BODY_HEIGHT * 2.0 * player.miniature_scale
	var query: PhysicsRayQueryParameters3D = PhysicsRayQueryParameters3D.create(
		place + lift, place - lift * 2.0, SOLID_MASK, [player.get_rid()])
	var hit: Dictionary = get_world_3d().direct_space_state.intersect_ray(query)
	if hit.is_empty():
		return place
	var ground: Vector3 = hit["position"]
	if absf(ground.y - place.y) > FLAT_GROUND_STEP * player.miniature_scale:
		place.y = ground.y
	return place


func _is_free(origin: Vector3, place: Vector3, taken: Array[Vector3]) -> bool:
	var scale_factor: float = player.miniature_scale
	for other: Vector3 in taken:
		if other.distance_to(place) < clearance * scale_factor:
			return false
	var space: PhysicsDirectSpaceState3D = get_world_3d().direct_space_state
	var lift: Vector3 = Vector3.UP * BODY_HEIGHT * scale_factor
	var body: SphereShape3D = SphereShape3D.new()
	body.radius = PATH_RADIUS * scale_factor
	var query: PhysicsShapeQueryParameters3D = PhysicsShapeQueryParameters3D.new()
	query.shape = body
	query.transform.origin = origin + lift
	# Seluruh jalan dari pemain ke sana harus kosong, bukan hanya ujungnya.
	query.motion = place - origin
	query.collision_mask = SOLID_MASK
	query.exclude = [player.get_rid()]
	if not is_equal_approx(space.cast_motion(query)[1], 1.0):
		return false
	body.radius = BODY_RADIUS * scale_factor
	query.transform.origin = place + lift
	query.motion = Vector3.ZERO
	return space.intersect_shape(query, 1).is_empty()


func _add_actor(
		character_id: String, dialogue_id: String, origin: Vector3, place: Vector3) -> void:
	var actor: DialogueActor = ACTOR_SCENE.instantiate()
	actor.npc_id = character_id
	actor.dialogue_id = dialogue_id
	actor.enter_offset = origin - place
	actor.facing = player.facing
	actor.miniature_scale = player.miniature_scale
	actor.position = to_local(place)
	add_child(actor)
	_actors.append(actor)
	actor.enter()


## Build debug: menulis pembicara dialog yang tidak tampil di peta, atau berdiri terlalu jauh dari pemain
## sehingga di luar layar. Baris ber-`condition` dilewati karena belum tentu tampil.
func _report_missing_cast(dialogue_id: String) -> void:
	var present: Dictionary[String, float] = {}
	for member: Node in get_tree().get_nodes_in_group(CAST_GROUP):
		var actor: DialogueActor = member as DialogueActor
		var npc: NPCInteractable = member as NPCInteractable
		var cast_id: String = ""
		if actor != null and actor.dialogue_id == dialogue_id:
			# Yang masuk belakangan dihitung di tempat berdirinya.
			cast_id = actor.npc_id
			present[cast_id] = actor.get_stage_position().distance_to(player.global_position)
			if actor.starts_on_stage or actor.visible:
				_report_unseen(dialogue_id, cast_id, actor, actor.get_sprite())
		elif npc != null and npc.visible and npc.is_inside_tree():
			cast_id = npc.npc_id
			var distance: float = npc.global_position.distance_to(player.global_position)
			present[cast_id] = minf(present.get(cast_id, INF), distance)
	for node: Variant in DataManager.read_array(DataManager.get_dialogue(dialogue_id), "nodes"):
		if not node is Dictionary or (node as Dictionary).has("condition"):
			continue
		var speaker_id: String = DataManager.read_optional_string(node, "speaker_id")
		if speaker_id.is_empty() or speaker_id == player.character_id or not _is_known_actor(speaker_id):
			continue
		if not present.has(speaker_id):
			push_warning("[DialogueCast] %s: pembicara '%s' tidak tampil di peta." % [dialogue_id, speaker_id])
		elif present[speaker_id] > MISSING_CAST_DISTANCE:
			push_warning("[DialogueCast] %s: pembicara '%s' berdiri %.1f unit dari pemain (di luar layar)." % [
				dialogue_id, speaker_id, present[speaker_id]])
		present[speaker_id] = 0.0


## Build debug: menulis pemeran yang ada di peta tetapi tidak akan terlihat (tersembunyi, tembus pandang,
## atau tanpa gambar).
func _report_unseen(
		dialogue_id: String, cast_id: String, member: Node3D, sprite: CharacterSprite3D) -> void:
	var problem: String = ""
	if not member.is_visible_in_tree() or not sprite.visible:
		problem = "tersembunyi"
	elif sprite.modulate.a < 1.0:
		problem = "tembus pandang (alpha %.2f)" % sprite.modulate.a
	elif sprite.texture == null:
		problem = "tidak punya gambar"
	if not problem.is_empty():
		push_warning("[DialogueCast] %s: pemeran '%s' %s saat dialog dimulai." % [
			dialogue_id, cast_id, problem])


func _is_known_actor(actor_id: String) -> bool:
	for table_name: String in ["characters", "monsters", "npcs"]:
		if DataManager.has_entry(table_name, actor_id):
			return true
	return false


func _on_event_bus_dialogue_started(dialogue_id: String) -> void:
	# Ucapan satu baris warga tidak ada di `dialogue.json`. Pemain yang tersembunyi sedang dipakai
	# adegan lain, misalnya masih tidur.
	if DataManager.has_entry("dialogue", dialogue_id) and player.visible:
		_stage_party(dialogue_id)
		if OS.is_debug_build():
			_report_missing_cast(dialogue_id)


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	for actor: DialogueActor in _actors:
		if actor.visible:
			EventBus.cast_departure_requested.emit(actor, false)
		actor.queue_free()
	_actors.clear()
