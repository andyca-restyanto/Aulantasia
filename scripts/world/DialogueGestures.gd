class_name DialogueGestures
extends Node
## Menghidupkan pemeran selama kotak dialog terbuka: semuanya bernapas dan berkedip, pembicara
## memberi gestur menurut `emotion` barisnya, dan pendengar sesekali mengangguk. Setelah dialog
## selesai semuanya kembali ke sikap diam biasa. Angkanya `gestures` di `field_text.json`.
##
## Ada di semua peta lewat `FieldBase.tscn`. Di peta tanpa DialogueFacing ia juga memasang versi yang
## tidak mengubah arah pemeran yang ditata di scene.

@export var player: PlayerController3D

var _settings: Dictionary = {}
var _nodes: Array = []
var _speaker_id: String = ""
var _talk_left: float = 0.0
var _listen_left: float = 0.0
## Yang sedang dihidupkan: ID -> sprite. Isinya bisa sudah dihapus, jadi periksa dulu.
var _cast: Dictionary = {}


func _ready() -> void:
	set_process(false)
	_settings = DataManager.get_entry("field_text", "gestures")
	EventBus.dialogue_started.connect(_on_event_bus_dialogue_started)
	EventBus.dialogue_node_shown.connect(_on_event_bus_dialogue_node_shown)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)
	if get_parent().find_children("*", "DialogueFacing", true, false).is_empty():
		var facing: DialogueFacing = DialogueFacing.new()
		facing.player = player
		facing.turns_stage_actors = false
		add_child(facing)


func _process(delta: float) -> void:
	_talk_left -= delta
	if _talk_left <= 0.0:
		_talk_left = _pick_seconds("talk_pause")
		_play(_speaker_id, str(DataManager.read_array(_settings, "talk_moves").pick_random()))
	_listen_left -= delta
	if _listen_left <= 0.0:
		_listen_left = _pick_seconds("listen_pause")
		var listeners: Array = _cast.keys()
		listeners.erase(_speaker_id)
		if not listeners.is_empty():
			_play(str(listeners.pick_random()), DataManager.read_string(_settings, "listen_move", ""))


## Pemeran bisa baru muncul di tengah dialog, jadi daftarnya diperbarui di tiap baris.
func _gather_cast(dialogue_id: String) -> void:
	var speakers: Array[String] = [dialogue_id]
	for node: Variant in _nodes:
		if node is Dictionary:
			speakers.append(DataManager.read_optional_string(node, "speaker_id"))
	_add(player.character_id, player.get_sprite())
	for member: Node in get_tree().get_nodes_in_group(PartyStage.CAST_GROUP):
		var actor: DialogueActor = member as DialogueActor
		var npc: NPCInteractable = member as NPCInteractable
		if actor != null and actor.dialogue_id == dialogue_id:
			_add(actor.npc_id, actor.get_sprite())
		elif npc != null and speakers.has(npc.npc_id):
			_add(npc.npc_id, npc.get_sprite())


func _add(id: String, sprite: CharacterSprite3D) -> void:
	if id.is_empty() or not sprite.is_visible_in_tree():
		return
	_cast[id] = sprite
	sprite.begin_conversation(_settings)


func _play(id: String, move_id: String) -> void:
	var sprite: Variant = _cast.get(id)
	var moves: Dictionary = DataManager.read_dict(_settings, "moves")
	if is_instance_valid(sprite) and moves.has(move_id):
		(sprite as CharacterSprite3D).play_gesture(DataManager.read_dict(moves, move_id))


func _pick_seconds(key: String) -> float:
	var limits: Array = DataManager.read_array(_settings, key)
	return randf_range(float(limits[0]), float(limits[1])) if limits.size() == 2 else 3.0


func _on_event_bus_dialogue_started(dialogue_id: String) -> void:
	# Ucapan satu baris warga tidak ada di `dialogue.json`; ID dialognya = ID warga itu.
	_nodes = []
	if DataManager.has_entry("dialogue", dialogue_id):
		_nodes = DataManager.read_array(DataManager.get_dialogue(dialogue_id), "nodes")
	_listen_left = _pick_seconds("listen_pause")
	set_process(true)


func _on_event_bus_dialogue_node_shown(dialogue_id: String, node_id: String) -> void:
	_speaker_id = dialogue_id
	var emotion: String = ""
	for node: Variant in _nodes:
		if node is Dictionary and (node as Dictionary).get("node_id") == node_id:
			_speaker_id = DataManager.read_optional_string(node, "speaker_id")
			emotion = DataManager.read_optional_string(node, "emotion")
	_gather_cast(dialogue_id)
	_talk_left = _pick_seconds("talk_pause")
	var emotions: Dictionary = DataManager.read_dict(_settings, "emotions")
	_play(_speaker_id, str(emotions.get(emotion, emotions.get("neutral", ""))))


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	set_process(false)
	for sprite: Variant in _cast.values():
		if is_instance_valid(sprite):
			(sprite as CharacterSprite3D).end_conversation()
	_cast.clear()
	_nodes = []
	_speaker_id = ""
