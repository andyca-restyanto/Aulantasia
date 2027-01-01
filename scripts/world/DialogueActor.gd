class_name DialogueActor
extends Node3D
## Pemeran yang hanya tampil selama satu dialog: masuk pada `enter_node_id`,
## pergi pada `exit_node_id` (opsional) atau saat dialog selesai. CastDepartures mengantarnya ke pintu
## keluar, jadi ia tidak hilang di depan pemain.
##
## FieldCutscene bisa menggerakkannya langsung lewat `enter()`, `run_to()`, `sit()`, dan `collapse()`.

## Dipancarkan setiap kali pemeran sampai di tujuannya.
signal arrived

## Di atas kecepatan ini pemeran memakai animasi lari.
const RUN_SPEED: float = 4.0
## Kecepatan terendah saat mengerem, dibanding kecepatan penuhnya.
const MIN_BRAKE_RATIO: float = 0.35
const FALL_SECONDS: float = 0.28
const LIE_SECONDS: float = 0.5
const FADE_SECONDS: float = 0.35
## Jarak terdorong saat jatuh.
const KNOCKBACK: float = 0.45
const WAITING_BODY: PackedScene = preload("res://scenes/world/WaitingActorBody.tscn")

## ID di `characters.json`, `monsters.json`, atau `npcs.json`.
@export var npc_id: String = ""
@export var dialogue_id: String = ""
@export var enter_node_id: String = ""
## Sudah berdiri di tempatnya sebelum dialog dimulai, selama `trigger_condition` dialognya terpenuhi.
## Untuk tokoh yang menurut cerita sudah menunggu di sana dan pergi setelahnya; `enter_node_id` dikosongkan.
@export var starts_on_stage: bool = false
## Ucapannya bila diajak bicara selagi menunggu. Kosong = hanya padat, untuk adegan yang dimulai sendiri
## begitu pemain mendekat.
@export_multiline var waiting_line: String = ""
## Lebih dari 0 = pemeran ini dibuang bila pemain masuk peta lebih jauh dari ini. Untuk adegan yang bisa
## dimulai dari beberapa pintu masuk: pasang satu susunan pemeran di tiap pintu.
@export_range(0.0, 30.0, 0.5, "suffix:m") var entrance_radius: float = 0.0
## Kosong = tetap di tempat sampai dialog selesai.
@export var exit_node_id: String = ""
## Saat dialog selesai ia berjalan dulu ke `exit_offset`, bukan langsung hilang.
@export var leaves_after_dialogue: bool = false
## Titik awal masuk, relatif terhadap posisi node ini. Nol = langsung muncul.
@export var enter_offset: Vector3 = Vector3.ZERO
## Titik tujuan pergi, relatif terhadap posisi node ini. Nol = langsung menuju pintu keluar terdekat.
@export var exit_offset: Vector3 = Vector3.ZERO
@export_range(0.1, 20.0, 0.1) var move_speed: float = 3.5
## Mulai melambat pada jarak ini sebelum tujuan, dan berganti ke langkah jalan. 0 = berhenti seketika.
@export_range(0.0, 3.0, 0.05, "suffix:m") var brake_distance: float = 0.0
## Arah hadap setelah sampai.
@export var facing: CharacterSprite3D.Facing = CharacterSprite3D.Facing.DOWN
## Skala tampilan dan kecepatan; di bawah 1 untuk World Map.
@export_range(0.2, 1.0, 0.05) var miniature_scale: float = 1.0

## Mengganti data gambar `npc_id`. Atur sebelum node masuk scene tree.
var sprite_data: Dictionary = {}

var _destination: Vector3 = Vector3.ZERO
var _is_leaving: bool = false
var _is_seated: bool = false
var _speed: float = 0.0
## Arah langkahnya; `facing` baru dipakai lagi setelah sampai.
var _move_facing: CharacterSprite3D.Facing = CharacterSprite3D.Facing.DOWN
## Dialognya sedang berjalan (hanya dipakai bila `starts_on_stage`).
var _is_performing: bool = false
## Badan padatnya selagi menunggu; `null` bila tidak memakai `starts_on_stage`.
var _waiting_body: WaitingActorBody

@onready var _stage_position: Vector3 = position
@onready var _sprite: CharacterSprite3D = %Sprite


func _ready() -> void:
	hide()
	set_process(false)
	add_to_group(PartyStage.CAST_GROUP)
	_sprite.display_scale = miniature_scale
	_sprite.setup(DataManager.get_actor(npc_id) if sprite_data.is_empty() else sprite_data)
	if starts_on_stage:
		_waiting_body = WAITING_BODY.instantiate()
		_waiting_body.scale = Vector3.ONE * miniature_scale
		add_child(_waiting_body)
		EventBus.flag_changed.connect(_on_event_bus_flag_changed)
		_refresh_waiting()
	if entrance_radius > 0.0:
		EventBus.map_entered.connect(_on_event_bus_map_entered, CONNECT_ONE_SHOT)
	EventBus.dialogue_node_shown.connect(_on_event_bus_dialogue_node_shown)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)


func _process(delta: float) -> void:
	var direction: Vector3 = _destination - position
	var speed: float = _speed
	if brake_distance > 0.0:
		speed *= clampf(direction.length() / brake_distance, MIN_BRAKE_RATIO, 1.0)
	position = position.move_toward(_destination, speed * delta)
	if position.is_equal_approx(_destination):
		_stop()
		return
	var ground_direction: Vector2 = Vector2(direction.x, direction.z)
	# Gerakan tegak lurus (mis. melompat turun) tidak memakai animasi jalan.
	if ground_direction.is_zero_approx():
		_sprite.show_idle(facing)
	else:
		_move_facing = CharacterSprite3D.get_moving_facing(ground_direction, _move_facing)
		_sprite.advance_walk(_move_facing, delta, speed > RUN_SPEED)


## Tampil dan masuk dari `enter_offset` ke posisinya.
func enter() -> void:
	_is_leaving = false
	position = _stage_position + enter_offset
	_sprite.show_idle(facing)
	show()
	_move_to(_stage_position, move_speed * miniature_scale)


## Langsung tampil di titik dunia itu, mis. di balik pintu yang masih tertutup.
func appear_at(point: Vector3) -> void:
	set_process(false)
	_is_leaving = false
	global_position = point
	_sprite.show_idle(facing)
	show()


## Posisi berdirinya di dunia, seperti dipasang di scene.
func get_stage_position() -> Vector3:
	return get_parent_node_3d().to_global(_stage_position)


## Menoleh ke `new_facing`; selama bergerak baru tampak setelah berhenti.
func look(new_facing: CharacterSprite3D.Facing) -> void:
	if facing == new_facing or _is_seated:
		return
	facing = new_facing
	if not is_moving():
		_sprite.show_idle(facing)


## Sprite-nya, untuk adegan yang menganimasikan badannya sendiri.
func get_sprite() -> CharacterSprite3D:
	return _sprite


func is_moving() -> bool:
	return is_processing()


## Berlari ke titik di dunia; selesai saat sampai.
func run_to(destination: Vector3, speed: float) -> void:
	_is_leaving = false
	_move_to(get_parent_node_3d().to_local(destination), speed)
	await arrived


## Duduk di tempatnya menghadap kamera sampai dialog selesai. `seat_height` = tinggi pinggulnya.
func sit(seat_height: float) -> void:
	set_process(false)
	_is_seated = true
	facing = CharacterSprite3D.Facing.DOWN
	position.y = _stage_position.y + seat_height
	_sprite.show_seated(facing)


## Terpental ke `direction` (-1 kiri, 1 kanan), jatuh, lalu menghilang.
func collapse(direction: float) -> void:
	set_process(false)
	_sprite.show_idle(facing)
	# Billboard mengabaikan rotasi, sedangkan kamera field tidak pernah berputar.
	_sprite.use_plain_material()
	_sprite.billboard = BaseMaterial3D.BILLBOARD_DISABLED
	var tween: Tween = create_tween().set_parallel().set_trans(Tween.TRANS_QUAD)
	tween.tween_property(_sprite, "rotation:z", -direction * PI * 0.5, FALL_SECONDS)
	tween.tween_property(
		_sprite, "position", Vector3(direction * KNOCKBACK, 0.2, 0.0), FALL_SECONDS)
	tween.chain().tween_interval(LIE_SECONDS)
	tween.chain().tween_callback(
		_sprite.set_alpha_cut_mode.bind(SpriteBase3D.ALPHA_CUT_DISABLED))
	tween.chain().tween_property(_sprite, "modulate:a", 0.0, FADE_SECONDS)
	await tween.finished
	hide()


## Tampil di tempatnya selama dialognya masih bisa dimulai; hilang bila tidak.
func _refresh_waiting() -> void:
	if GameState.can_trigger_dialogue(dialogue_id):
		appear_at(get_stage_position())
	else:
		hide()
	_waiting_body.set_waiting(visible)


func _move_to(destination: Vector3, speed: float) -> void:
	_destination = destination
	_speed = speed
	var direction: Vector3 = destination - position
	_move_facing = CharacterSprite3D.get_facing(Vector2(direction.x, direction.z))
	set_process(true)


func _leave() -> void:
	_is_leaving = true
	_move_to(_stage_position + exit_offset, move_speed)


func _disappear(is_walking: bool) -> void:
	set_process(false)
	if is_visible_in_tree():
		EventBus.cast_departure_requested.emit(self, is_walking)
	hide()


func _stop() -> void:
	set_process(false)
	_sprite.show_idle(facing)
	if _is_leaving:
		_disappear(true)
	arrived.emit()


func _on_event_bus_dialogue_node_shown(shown_dialogue_id: String, node_id: String) -> void:
	if shown_dialogue_id != dialogue_id:
		return
	if starts_on_stage and not _is_performing:
		_is_performing = true
		_waiting_body.set_waiting(false)
		# Pengaman: tetap tampil walau dialog dimulai tanpa lewat pemicunya.
		appear_at(get_stage_position())
	if node_id == enter_node_id:
		enter()
	elif node_id == exit_node_id:
		_leave()


func _on_event_bus_dialogue_finished(finished_dialogue_id: String) -> void:
	if finished_dialogue_id != dialogue_id:
		# Selesai diajak bicara selagi menunggu: kembali menghadap arahnya semula.
		if finished_dialogue_id == npc_id and starts_on_stage and visible and not is_moving():
			_sprite.show_idle(facing)
		return
	_is_performing = false
	# Yang sudah pergi di tengah dialog menyelesaikan jalannya.
	if _is_leaving and is_moving():
		return
	# Dialognya ditunda pemain ("Nanti dulu"): ia tetap menunggu.
	if starts_on_stage and GameState.can_trigger_dialogue(dialogue_id):
		_refresh_waiting()
		return
	if leaves_after_dialogue and visible:
		_leave()
		return
	_disappear(false)


func _on_event_bus_map_entered(_map_id: String, _display_name: String) -> void:
	var map: WorldMap = owner as WorldMap
	if map == null or map.get_player_position().distance_to(get_stage_position()) <= entrance_radius:
		return
	# Dialog peta ini bisa dimulai di frame yang sama, sebelum node-nya benar-benar terhapus.
	dialogue_id = ""
	hide()
	remove_from_group(PartyStage.CAST_GROUP)
	queue_free()


func _on_event_bus_flag_changed(_flag_name: String, _value: bool) -> void:
	# Selama dialog dan saat berjalan pergi, tampilannya diatur dialog.
	if not _is_performing and not _is_leaving:
		_refresh_waiting()
