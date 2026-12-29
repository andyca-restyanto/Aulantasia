class_name DialogueFacing
extends Node
## Membuat semua pemeran saling berhadapan selama dialog di peta ini: yang mendengarkan menoleh ke
## pembicara, dan pembicara menoleh ke lawan bicaranya (pembicara berikutnya, atau sebelumnya bila
## tidak ada). Yang sedang berjalan diikuti sampai berhenti. Warga (NPCInteractable) yang berbicara
## dengan rombongan selalu menghadap pemain, bukan rekan di sampingnya.
##
## Baris dengan `party_facing` (mis. "up") membuat pemain dan anggota party melihat ke arah itu,
## misalnya ke kota. Pemeran yang tidak punya baris di dialog itu tidak diubah arahnya.

## Di bawah jarak ini (dikalikan `miniature_scale` pemain) arahnya belum bermakna, mis. saat anggota party baru keluar dari posisi pemain.
const MIN_DISTANCE: float = 0.3

@export var player: PlayerController3D
## `false` = pemeran yang ditata di scene tetap menghadap arah aslinya; hanya pemain, NPC, dan anggota
## party yang dimunculkan PartyStage yang menoleh.
@export var turns_stage_actors: bool = true
## `true` = NPC dan pemeran yang bukan anggota party selalu menghadap titik tengah rombongan pemain
## (pemain, party, dan Guest yang tampil), juga saat sesama NPC berbicara, supaya tidak memunggungi
## rombongan. Arahnya dikunci sampai dialog selesai. Anggota party tetap menoleh ke pembicara.
@export var npcs_face_party: bool = false

## Selama diisi, semua pemeran melihat ke sini, mis. hewan yang tidak berbicara. Kosong lagi di baris
## berikutnya.
var focus: Node3D

## Pemeran yang berbicara di dialog ini: ID -> PlayerController3D, DialogueActor, atau NPCInteractable.
var _cast: Dictionary[String, Node3D] = {}
var _nodes: Array = []
var _speaker_id: String = ""
var _listener_id: String = ""
## Kosong = semua menoleh ke pembicara.
var _party_facing: String = ""


func _ready() -> void:
	set_process(false)
	EventBus.dialogue_node_shown.connect(_on_event_bus_dialogue_node_shown)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)


func _process(_delta: float) -> void:
	var party: Array[String] = (
		GameState.active_party + GameState.reserve_party + GameState.guest_party)
	var party_center: Vector3 = _get_party_center(party)
	for id: String in _cast:
		var member: Node3D = _cast[id]
		if not is_instance_valid(member) or not member.visible:
			continue
		if focus == null and not _party_facing.is_empty():
			if party.has(id):
				_turn(member, CharacterSprite3D.Facing[_party_facing])
			continue
		var target_position: Vector3
		if focus != null:
			target_position = focus.global_position
		elif npcs_face_party and not _is_party_member(id, party):
			target_position = party_center
		else:
			var target: Node3D = _cast.get(_listener_id if id == _speaker_id else _speaker_id)
			if member is NPCInteractable and _is_beside_player(target, party):
				# Warga menghadap Raiden, bukan rekan yang berdiri di sampingnya.
				target = player
			if target == null or not target.visible:
				continue
			target_position = target.global_position
		var direction: Vector3 = target_position - member.global_position
		if direction.length() > MIN_DISTANCE * player.miniature_scale:
			_turn(member, CharacterSprite3D.get_facing(Vector2(direction.x, direction.z)))


## `true` bila lawan bicaranya rekan yang dimunculkan PartyStage di sekitar pemain, atau belum ada.
func _is_beside_player(target: Node3D, party: Array[String]) -> bool:
	if target == null:
		return true
	return (
		target is DialogueActor and target.get_parent() is PartyStage
		and party.has((target as DialogueActor).npc_id))


func _is_party_member(id: String, party: Array[String]) -> bool:
	return id == player.character_id or party.has(id)


## Rata-rata posisi pemain dan anggota party yang tampil di dialog ini (termasuk yang dimunculkan
## PartyStage), bukan hanya pemain, supaya NPC menghadap rombongan, bukan satu orang di ujungnya.
func _get_party_center(party: Array[String]) -> Vector3:
	var total: Vector3 = player.global_position
	var count: int = 1
	for id: String in _cast:
		var member: Node3D = _cast[id]
		if member == player or not party.has(id):
			continue
		if is_instance_valid(member) and member.visible:
			total += member.global_position
			count += 1
	return total / count


func _turn(member: Node3D, facing: CharacterSprite3D.Facing) -> void:
	if member == player:
		if player.facing != facing and not player.is_running_to_point():
			player.look(facing)
	elif member is DialogueActor:
		if not turns_stage_actors and not member.get_parent() is PartyStage:
			return
		(member as DialogueActor).look(facing)
	elif member is NPCInteractable:
		(member as NPCInteractable).look(facing)


func _gather_cast(dialogue_id: String) -> void:
	_cast.clear()
	var speakers: Array[String] = []
	for node: Variant in _nodes:
		if node is Dictionary:
			speakers.append(DataManager.read_optional_string(node, "speaker_id"))
	if speakers.has(player.character_id):
		_cast[player.character_id] = player
	for member: Node in get_tree().get_nodes_in_group(PartyStage.CAST_GROUP):
		var actor: DialogueActor = member as DialogueActor
		var npc: NPCInteractable = member as NPCInteractable
		if actor != null and actor.dialogue_id == dialogue_id and speakers.has(actor.npc_id):
			_cast[actor.npc_id] = actor
		elif npc != null and npc.visible and speakers.has(npc.npc_id):
			_cast[npc.npc_id] = npc


func _find_node(node_id: String) -> Dictionary:
	for node: Variant in _nodes:
		if node is Dictionary and (node as Dictionary).get("node_id") == node_id:
			return node
	return {}


## Pembicara berikutnya bila ia ada di peta; selain itu pembicara sebelumnya.
func _get_listener(node: Dictionary, previous_id: String) -> String:
	var next: Dictionary = _find_node(DataManager.read_optional_string(node, "next_node"))
	var next_id: String = DataManager.read_optional_string(next, "speaker_id")
	if next_id != _speaker_id and _cast.has(next_id):
		return next_id
	return previous_id


func _on_event_bus_dialogue_node_shown(dialogue_id: String, node_id: String) -> void:
	# Ucapan satu baris warga tidak ada di `dialogue.json`.
	if not DataManager.has_entry("dialogue", dialogue_id):
		return
	if not is_processing():
		_nodes = DataManager.read_array(DataManager.get_dialogue(dialogue_id), "nodes")
		_gather_cast(dialogue_id)
		set_process(true)
	focus = null
	var node: Dictionary = _find_node(node_id)
	_party_facing = DataManager.read_optional_string(node, "party_facing").to_upper()
	if not _party_facing.is_empty() and not CharacterSprite3D.Facing.has(_party_facing):
		push_warning("DialogueFacing: arah '%s' tidak dikenal." % _party_facing)
		_party_facing = ""
	var speaker_id: String = DataManager.read_optional_string(node, "speaker_id")
	# Selama narator berbicara, arah hadapnya tetap.
	if _cast.has(speaker_id):
		var previous_id: String = _listener_id if speaker_id == _speaker_id else _speaker_id
		_speaker_id = speaker_id
		_listener_id = _get_listener(node, previous_id)


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	set_process(false)
	for member: Node3D in _cast.values():
		if is_instance_valid(member) and member is NPCInteractable:
			(member as NPCInteractable).restore_facing()
	_cast.clear()
	focus = null
	_speaker_id = ""
	_listener_id = ""
	_party_facing = ""
