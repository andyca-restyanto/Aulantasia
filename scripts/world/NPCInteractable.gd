class_name NPCInteractable
extends Interactable
## Karakter atau benda di field yang membuka dialog saat didekati.
##
## Warga dari `npcs.json` dibuat `NPCSpawner`: kemunculan dan ucapannya mengikuti flag cerita.
## Yang dipasang langsung di scene memakai `dialogue_ids`. Tanpa `npc_id`, node ini berperan
## sebagai benda (peti, api unggun) dengan mesh anaknya sendiri. Tanpa dialog, ia hanya hiasan.

## ID di `characters.json`, `monsters.json`, atau `npcs.json`.
@export var npc_id: String = ""
## Dialog pertama yang kondisinya terpenuhi akan diputar.
@export var dialogue_ids: Array[String] = []
@export var facing: CharacterSprite3D.Facing = CharacterSprite3D.Facing.DOWN
## Ukuran gambarnya; 0,7 di World Map, sama dengan pemainnya di sana.
@export_range(0.2, 1.0, 0.05) var miniature_scale: float = 1.0

## Titik tujuan saat ia pergi karena cerita, relatif terhadap posisi node ini; ditempuh lurus tanpa
## memeriksa jalannya (mis. menaiki titian kapal). Nol = CastDepartures mencari pintu keluar terdekat.
@export var leave_offset: Vector3 = Vector3.ZERO
## Baris dialog yang membuatnya pergi lebih awal, "dialogue_id/node_id"; kosong = hanya menurut flag.
@export var leave_node: String = ""

## `true` bila kegiatannya diatur CastleLife.
var has_routine: bool = false

## Pemain ada di dekatnya dan bisa mengajaknya bicara.
var _is_highlighted: bool = false
## Sudah pergi pada `leave_node`.
var _has_left: bool = false
## Syarat kemunculan dari `placements`; kosong = selalu.
var _placement_condition: Dictionary = {}
## Isi `dialogues` warga di `npcs.json`: entri pertama yang syaratnya terpenuhi dipakai.
var _npc_dialogues: Array = []

@onready var _sprite: CharacterSprite3D = %Sprite
@onready var _bubble: InteractionBubble = %Bubble


func _ready() -> void:
	super()
	add_to_group(PartyStage.CAST_GROUP)
	if not leave_node.is_empty():
		EventBus.dialogue_node_shown.connect(_on_event_bus_dialogue_node_shown)
	if npc_id.is_empty():
		_sprite.hide()
	else:
		_sprite.display_scale = miniature_scale
		_sprite.setup(get_sprite_data())
		_sprite.show_idle(facing)


## Entri yang menentukan gambarnya.
func get_sprite_data() -> Dictionary:
	return DataManager.get_actor(npc_id)


## Panggil sebelum node masuk scene tree. `placement` = salah satu `placements` di `npcs.json`;
## posisinya diatur NPCSpawner.
func setup_placement(new_npc_id: String, placement: Dictionary) -> void:
	npc_id = new_npc_id
	_placement_condition = DataManager.read_dict(placement, "condition")
	load_npc_lines()
	facing = _read_facing(placement)


## Memakai ucapan warga ini di `npcs.json` selama tidak ada `dialogue_ids` yang bisa diputar.
func load_npc_lines() -> void:
	_npc_dialogues = DataManager.read_array(DataManager.get_entry("npcs", npc_id), "dialogues")


func is_available() -> bool:
	# Spritenya disembunyikan CastDepartures selama ia masih berjalan ke sini.
	if not npc_id.is_empty() and not _sprite.visible:
		return false
	return super() and not (_get_next_dialogue().is_empty() and _get_next_line().is_empty())


func interact(player_position: Vector3) -> void:
	if not npc_id.is_empty():
		_face_player(player_position)
	var dialogue_id: String = _get_next_dialogue()
	if dialogue_id.is_empty():
		EventBus.npc_line_requested.emit(npc_id, _get_next_line())
	else:
		EventBus.dialogue_requested.emit(dialogue_id)


func get_sprite() -> CharacterSprite3D:
	return _sprite


## Menoleh sementara, mis. selama dialog cerita.
func look(new_facing: CharacterSprite3D.Facing) -> void:
	_sprite.show_idle(new_facing)


func restore_facing() -> void:
	if not npc_id.is_empty():
		_sprite.show_idle(facing)


## Menghadap ke satu arah seterusnya; arah ini juga yang dipulihkan setelah dialog.
func settle(new_facing: CharacterSprite3D.Facing) -> void:
	facing = new_facing
	_sprite.show_idle(new_facing)


## `true` selama ia menunggu diajak bicara, jadi tidak boleh pergi atau berpaling.
func is_engaged() -> bool:
	return _is_highlighted


## `false` untuk yang sudah punya geraknya sendiri (lihat CastleLife).
func can_have_routine() -> bool:
	return true


func set_highlighted(is_highlighted: bool) -> void:
	_is_highlighted = is_highlighted
	_bubble.set_active(is_highlighted and not npc_id.is_empty())


## Arah hadap dari `facing` ("down", "up_left", ...) di sebuah entri penempatan.
func _read_facing(placement: Dictionary) -> CharacterSprite3D.Facing:
	var facing_name: String = DataManager.read_string(placement, "facing", "down").to_upper()
	if CharacterSprite3D.Facing.has(facing_name):
		return CharacterSprite3D.Facing[facing_name]
	push_warning("NPCInteractable: arah '%s' milik '%s' tidak dikenal." % [facing_name, npc_id])
	return CharacterSprite3D.Facing.DOWN


func _face_player(player_position: Vector3) -> void:
	var direction: Vector3 = player_position - global_position
	_sprite.show_idle(CharacterSprite3D.get_facing(Vector2(direction.x, direction.z)))


## Yang menghilang karena cerita berjalan pergi dulu (CastDepartures).
func _refresh_presence() -> void:
	if is_node_ready() and is_visible_in_tree() and not npc_id.is_empty() and not _is_present():
		EventBus.cast_departure_requested.emit(self, false)
	super()


func _is_present() -> bool:
	return super() and not _has_left and GameState.is_condition_met(_placement_condition)


func _get_next_dialogue() -> String:
	for dialogue_id: String in dialogue_ids:
		if GameState.can_trigger_dialogue(dialogue_id):
			return dialogue_id
	return DataManager.read_optional_string(_get_npc_entry(), "dialogue_id")


## Ucapan satu baris warga; kosong bila ucapannya berupa dialog penuh.
func _get_next_line() -> String:
	return DataManager.read_optional_string(_get_npc_entry(), "text")


func _get_npc_entry() -> Dictionary:
	for entry: Variant in _npc_dialogues:
		var data: Dictionary = entry if entry is Dictionary else {}
		var dialogue_id: String = DataManager.read_optional_string(data, "dialogue_id")
		if (
				GameState.is_condition_met(DataManager.read_dict(data, "condition"))
				and (dialogue_id.is_empty() or GameState.can_trigger_dialogue(dialogue_id))):
			return data
	return {}


func _on_event_bus_dialogue_node_shown(dialogue_id: String, node_id: String) -> void:
	if "%s/%s" % [dialogue_id, node_id] == leave_node:
		_has_left = true
		_refresh_presence()
