class_name StoryStageSpawner
extends Node3D
## Memasang adegan cerita di peta yang sudah ada tanpa mengubah scene-nya: pemicu, tokoh, pemeran, dan
## benda dari `stages` di `story_stages.json`, dengan kunci `map_id`. Dipakai cerita sampingan Chapter 1 dan cerita Chapter 6, yang
## berlangsung di kota-kota chapter sebelumnya.
##
## `kind` tiap entri: `npc` (NPC.tscn, `recruitable` untuk calon rekrutan), `actor` (DialogueActor),
## `trigger` (StoryTrigger), `inspect` (Inspectable), dan `prop` (scene hiasan). Kunci lainnya sama
## dengan nama `@export` node itu. `prop_scene` pada `inspect` dan `prop` menampilkan bendanya.
## Semuanya mengikuti `required_flag` dan `blocked_by_flag`; `required_flag` pada `actor` hanya diperiksa saat
## peta dimuat (pemeran yang belum tentu hadir, mis. Garrick).
##
## `with_flag` dan `without_flag` (semua jenis) memilih entri menurut jalur cerita, mis.
## `ch6_chair_story`, dan juga hanya diperiksa saat peta dimuat.

const NPC_PREFIX: String = "npc_"
const TABLE: String = "story_stages"
const NPC_SCENE: PackedScene = preload("res://scenes/world/NPC.tscn")
const ACTOR_SCENE: PackedScene = preload("res://scenes/world/DialogueActor.tscn")
const INSPECTABLE_SCENE: PackedScene = preload("res://scenes/world/Inspectable.tscn")
const TRIGGER_HEIGHT: float = 2.0
## Kunci yang dibaca sendiri, jadi tidak disalin ke properti node.
const OWN_KEYS: Array[String] = [
	"kind", "name", "position", "size", "facing", "recruitable", "prop_scene", "prop_offset",
	"prop_scale", "prop_rotation", "with_flag", "without_flag"]


func _ready() -> void:
	var map: WorldMap = owner as WorldMap
	if map == null:
		return
	var stages: Dictionary = DataManager.get_entry(TABLE, "stages")
	if not stages.has(map.map_id):
		return
	for entry: Variant in DataManager.read_array(stages, map.map_id):
		if entry is Dictionary and is_on_route(entry):
			_spawn(entry)


## `false` bila entri ini milik jalur cerita yang tidak sedang dimainkan.
static func is_on_route(data: Dictionary) -> bool:
	if data.has("with_flag") and not GameState.get_flag(DataManager.read_string(data, "with_flag", "")):
		return false
	return not data.has("without_flag") or not GameState.get_flag(
		DataManager.read_string(data, "without_flag", ""))


func _spawn(data: Dictionary) -> void:
	if DataManager.read_string(data, "kind", "") == "actor" and data.has("required_flag"):
		if not GameState.get_flag(DataManager.read_string(data, "required_flag", "")):
			return
	var node: Node3D = _create_node(data)
	if node == null:
		return
	node.name = DataManager.read_string(data, "name", "Stage")
	node.position = DataManager.read_vector3(data, "position", Vector3.ZERO)
	for key: String in data:
		if not OWN_KEYS.has(key) and not (node is DialogueActor and key == "required_flag"):
			_copy_value(node, key, data[key])
	if data.has("facing"):
		node.set("facing", CharacterSprite3D.Facing[
			DataManager.read_string(data, "facing", "down").to_upper()])
	# Tokoh rekrutan (`char_*`) dan musuh tidak ada di `npcs.json`.
	if node is NPCInteractable and (node as NPCInteractable).npc_id.begins_with(NPC_PREFIX):
		(node as NPCInteractable).load_npc_lines()
	add_child(node, true)
	# DialogueActor membaca peta dari `owner`.
	node.owner = owner


func _create_node(data: Dictionary) -> Node3D:
	var kind: String = DataManager.read_string(data, "kind", "")
	match kind:
		"npc":
			var npc: Node3D = NPC_SCENE.instantiate()
			if data.has("recruitable") and DataManager.read_bool(data, "recruitable", false):
				npc.set_script(RecruitableNPC)
			# Tanpa `npc_id` ia berperan sebagai benda dengan beberapa dialog.
			_add_prop(npc, data)
			return npc
		"actor":
			return ACTOR_SCENE.instantiate()
		"trigger":
			return _create_trigger(data)
		"inspect":
			var inspectable: Node3D = INSPECTABLE_SCENE.instantiate()
			_add_prop(inspectable, data)
			return inspectable
		"prop":
			var barrier: FlagBarrier = FlagBarrier.new()
			_add_prop(barrier, data)
			return barrier
	push_warning("StoryStageSpawner: jenis '%s' tidak dikenal." % kind)
	return null


func _create_trigger(data: Dictionary) -> StoryTrigger:
	var trigger: StoryTrigger = StoryTrigger.new()
	trigger.collision_layer = 0
	trigger.monitorable = false
	var box: BoxShape3D = BoxShape3D.new()
	box.size = DataManager.read_vector3(data, "size", Vector3(3.0, TRIGGER_HEIGHT, 3.0))
	var shape: CollisionShape3D = CollisionShape3D.new()
	shape.shape = box
	shape.position.y = box.size.y * 0.5
	trigger.add_child(shape)
	return trigger


func _add_prop(parent: Node3D, data: Dictionary) -> void:
	if not data.has("prop_scene"):
		return
	var prop: Node3D = (load(DataManager.read_string(data, "prop_scene", "")) as PackedScene).instantiate()
	prop.position = DataManager.read_vector3(data, "prop_offset", Vector3.ZERO)
	prop.rotation_degrees.y = DataManager.read_float(data, "prop_rotation", 0.0) if data.has(
		"prop_rotation") else 0.0
	if data.has("prop_scale"):
		prop.scale = Vector3.ONE * DataManager.read_float(data, "prop_scale", 1.0)
	parent.add_child(prop)


## JSON hanya mengenal angka float dan array biasa, jadi nilainya disesuaikan dengan jenis propertinya.
func _copy_value(node: Node3D, key: String, value: Variant) -> void:
	var current: Variant = node.get(key)
	if current == null and not key in node:
		push_warning("StoryStageSpawner: '%s' tidak punya '%s'." % [node.name, key])
		return
	if current is Vector3:
		var numbers: Array = value
		node.set(key, Vector3(numbers[0], numbers[1], numbers[2]))
	elif current is Array:
		(current as Array).assign(value)
		node.set(key, current)
	else:
		node.set(key, value)
