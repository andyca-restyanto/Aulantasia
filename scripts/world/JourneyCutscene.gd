class_name JourneyCutscene
extends Node3D
## Rombongan berjalan kaki menyusuri jalan sambil berbicara, terbagi dalam beberapa babak. Tiap anak
## `%Parts` adalah satu babak dengan penanda `Start` dan `End`. Babak pertama langsung berjalan, dan
## babak berikutnya dimulai setelah flag-nya di `part_flags` menyala (layar memudar sebentar). Di
## ujung tiap babak mereka berhenti dan menunggu dialognya.
##
## Seperti VoyageCutscene, aksi `change_scene` di akhir `dialogue_id` yang memindahkan scene;
## `target_scene_path` hanya dipakai bila dialognya tidak bisa diputar.

const SHADOW_SCENE: PackedScene = preload("res://scenes/world/BlobShadow.tscn")
## Melambat sebelum berhenti: kecepatan per unit jarak yang tersisa.
const BRAKING: float = 1.2
## Di bawah kecepatan ini rombongan dianggap sudah berdiri.
const STOP_SPEED: float = 0.12

@export var dialogue_id: String = ""
## Scene ini bukan map, jadi lagunya harus diminta sendiri.
@export var bgm_track: String = ""
## Flag yang memulai babak kedua dan seterusnya, berurutan.
@export var part_flags: PackedStringArray = PackedStringArray()
@export_file("*.tscn") var target_scene_path: String = ""
@export var spawn_id: String = ""
## NPC yang berjalan di depan rombongan; kosong = tidak ada.
@export var guide_npc_id: String = ""
@export_range(0.1, 5.0, 0.1, "suffix:m/s") var walk_speed: float = 1.5
@export_range(0.1, 3.0, 0.1, "suffix:s") var fade_seconds: float = 0.6
## Tempat tiap orang terhadap Raiden (X searah jalan, Y ke arah kamera): pemandu dulu, lalu anggota
## party menurut urutannya. Yang tidak kebagian tempat tidak ditampilkan.
@export var formation: PackedVector2Array = PackedVector2Array()

var _walkers: Array[CharacterSprite3D] = []
var _end_x: float = 0.0

@onready var _party: Node3D = %Party
@onready var _camera_rig: Node3D = %CameraRig
@onready var _parts: Node3D = %Parts
@onready var _snowfall: CPUParticles3D = %Snowfall
@onready var _bystanders: Node3D = %Bystanders
@onready var _fade: ColorRect = %Fade


func _ready() -> void:
	_fade.modulate.a = 0.0
	_gather_party()
	_place_bystanders()
	_start_part(0)
	EventBus.flag_changed.connect(_on_event_bus_flag_changed)
	if not bgm_track.is_empty():
		AudioManager.play_bgm(bgm_track)
	if GameState.can_trigger_dialogue(dialogue_id):
		# Menunggu DialogueBox siap menerima sinyal.
		EventBus.dialogue_requested.emit.call_deferred(dialogue_id)
	else:
		EventBus.scene_change_requested.emit.call_deferred(target_scene_path, spawn_id)


func _process(delta: float) -> void:
	var speed: float = minf(walk_speed, maxf(_end_x - _party.position.x, 0.0) * BRAKING)
	_party.position.x += speed * delta
	_camera_rig.position.x = _party.position.x
	for walker: CharacterSprite3D in _walkers:
		if speed > STOP_SPEED:
			walker.advance_walk(CharacterSprite3D.Facing.RIGHT, delta)
		else:
			walker.show_idle(CharacterSprite3D.Facing.RIGHT)


func _gather_party() -> void:
	_add_walker(GameState.get_protagonist_id(), Vector2.ZERO)
	var others: Array[String] = [guide_npc_id]
	# Cadangan dan yang menunggu di bar tetap ikut perjalanan.
	for character_id: String in (
			GameState.active_party + GameState.guest_party + GameState.reserve_party
			+ GameState.waiting_party):
		if character_id != GameState.get_protagonist_id():
			others.append(character_id)
	for index: int in mini(others.size(), formation.size()):
		if not others[index].is_empty():
			_add_walker(others[index], formation[index])


func _add_walker(character_id: String, place: Vector2) -> void:
	var sprite: CharacterSprite3D = _create_sprite(
		_party, character_id, Vector3(place.x, 0.0, place.y))
	# Langkahnya tidak serempak, supaya tidak tampak seperti berbaris.
	sprite.advance_walk(CharacterSprite3D.Facing.RIGHT, _walkers.size() * 0.37)
	_walkers.append(sprite)


## Anak-anak `%Bystanders` diberi nama menurut ID NPC yang berdiri di sana.
func _place_bystanders() -> void:
	for marker: Node in _bystanders.get_children():
		var sprite: CharacterSprite3D = _create_sprite(marker as Node3D, marker.name, Vector3.ZERO)
		sprite.show_idle(CharacterSprite3D.Facing.DOWN)


func _create_sprite(parent: Node3D, character_id: String, place: Vector3) -> CharacterSprite3D:
	var sprite: CharacterSprite3D = CharacterSprite3D.new()
	var shadow: BlobShadow = SHADOW_SCENE.instantiate()
	shadow.sprite = sprite
	parent.add_child(sprite)
	sprite.add_child(shadow)
	var table: String = "npcs" if DataManager.has_entry("npcs", character_id) else "characters"
	sprite.setup(DataManager.get_entry(table, character_id))
	shadow.position.y = -sprite.position.y
	sprite.position += place
	return sprite


func _start_part(index: int) -> void:
	var start: Marker3D = _parts.get_child(index).get_node(^"Start")
	var end: Marker3D = _parts.get_child(index).get_node(^"End")
	_party.position = start.position
	_camera_rig.position = start.position
	_end_x = end.position.x
	# Salju turun sejak meninggalkan babak pertama.
	_snowfall.emitting = index > 0


func _on_event_bus_flag_changed(flag_name: String, value: bool) -> void:
	var index: int = part_flags.find(flag_name)
	if index == -1 or not value:
		return
	var tween: Tween = create_tween()
	tween.tween_property(_fade, "modulate:a", 1.0, fade_seconds)
	tween.tween_callback(_start_part.bind(index + 1))
	tween.tween_property(_fade, "modulate:a", 0.0, fade_seconds)
