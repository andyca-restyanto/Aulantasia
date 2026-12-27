class_name EscapeCutscene
extends FieldCutscene
## Seorang tokoh kabur selagi rombongan mengejarnya. Tiap babak satu node dengan `cutscene_id` sendiri:
## `STEAM` memutar katup di `valve` sampai pipanya menyemburkan uap, lalu lari keluar ruangan;
## `DOOR` membuka pintu batu, masuk, lalu membantingnya.
##
## Jalurnya Marker3D anak node `route`. Pasang di `actions` barisnya, bukan `enter_actions`, supaya
## kotak dialog tidak menutupi jalurnya.

enum Act {
	## Memutar katup, uap menyembur, lalu lari keluar.
	STEAM,
	## Lari masuk ke pintu batu yang lalu ditutup dari dalam.
	DOOR,
}

const ACTOR_SCENE: PackedScene = preload("res://scenes/world/DialogueActor.tscn")
## Jarak saksi yang tersentak mundur dari semburan uap.
const FLINCH_REACH: float = 5.0
const FLINCH_DISTANCE: float = 0.14
const FLINCH_SECONDS: float = 0.12
const FADE_SECONDS: float = 0.3

@export var act: Act = Act.STEAM
@export var dialogue_id: String = ""
## Yang kabur: NPCInteractable (digantikan pemeran, karena badannya padat) atau DialogueActor.
@export var runner: Node3D
@export var route: Node3D
@export_range(0.5, 10.0, 0.1, "suffix:m/s") var run_speed: float = 4.6
@export var camera_rig: FieldCameraRig
## Geseran kamera sampai dialognya selesai.
@export var camera_shift: Vector3 = Vector3.ZERO
## Pengali jarak kamera selama adegannya; di bawah 1 mendekat.
@export_range(0.4, 1.0, 0.01) var camera_zoom: float = 1.0
@export_range(0.1, 3.0, 0.1, "suffix:s") var camera_seconds: float = 0.8
## Debu sekali sembur (`StepDust.tscn`).
@export var dust_scene: PackedScene

@export_group("Pengejar")
## Anggota party yang mengejar; dilewati bila ia tidak tampil di dialog ini.
@export var chaser_id: String = ""
## Tempat ia berhenti, di dunia.
@export var chaser_stop: Vector3 = Vector3.ZERO
@export_range(0.0, 5.0, 0.05, "suffix:s") var chaser_delay: float = 0.9

@export_group("Uap")
## Roda katup; berputar di sumbu Z.
@export var valve: Node3D
## Tempat berdirinya saat memutar katup.
@export var valve_spot: Vector3 = Vector3.ZERO
## Semua partikel uapnya, `emitting` mati di scene.
@export var steam: Array[GPUParticles3D] = []

@export_group("Pintu")
## Daun pintu dan palang besinya; diputar bersama pada sisi kirinya.
@export var door_parts: Array[Node3D] = []
## Kegelapan di balik pintu, hanya tampak selama pintunya terbuka.
@export var door_shade: Node3D
@export var door_half_width: float = 0.75
@export_range(-180.0, 180.0, 1.0, "suffix:°") var open_degrees: float = -100.0

var _hinge: Node3D


func _play() -> void:
	var fugitive: DialogueActor = _get_fugitive()
	_watch(fugitive)
	_shift_camera()
	match act:
		Act.STEAM:
			await _burst_steam(fugitive)
			_chase()
			await _run_out(fugitive)
			await _wait(0.9)
			for jet: GPUParticles3D in steam:
				jet.emitting = false
			# Kotak dialog menutupi bagian bawah layar, jadi pandangannya melebar lagi sebelum itu.
			_blend_camera(Vector3.ZERO, 1.0)
			await _wait(1.1)
		Act.DOOR:
			_chase()
			await _run_through_door(fugitive)
			await _wait(0.7)


func _get_fugitive() -> DialogueActor:
	if runner is DialogueActor:
		return runner as DialogueActor
	var npc: NPCInteractable = runner as NPCInteractable
	var actor: DialogueActor = ACTOR_SCENE.instantiate()
	actor.npc_id = npc.npc_id
	actor.dialogue_id = dialogue_id
	add_child(actor)
	actor.appear_at(npc.global_position)
	npc.hide()
	return actor


## Semua pemeran mengikutinya dengan pandangan sampai baris berikutnya.
func _watch(fugitive: DialogueActor) -> void:
	for facing: Node in owner.find_children("*", "DialogueFacing", true, false):
		(facing as DialogueFacing).focus = fugitive


# --- Uap ---

func _burst_steam(fugitive: DialogueActor) -> void:
	fugitive.facing = CharacterSprite3D.Facing.UP
	await fugitive.run_to(valve_spot, 2.6)
	await _wait(0.2)
	var turn: Tween = create_tween().set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN_OUT)
	for step: int in 2:
		turn.tween_callback(AudioManager.play_sfx.bind("sfx_impact"))
		turn.tween_property(valve, "rotation:z", -TAU * 0.4 * (step + 1), 0.32)
	await turn.finished
	AudioManager.play_sfx("sfx_steam")
	camera_rig.shake(0.12, 0.7)
	for jet: GPUParticles3D in steam:
		jet.restart()
	_flinch()
	await _wait(0.45)
	fugitive.look(CharacterSprite3D.Facing.DOWN)
	await _wait(0.3)


## Saksi di dekat katup tersentak menjauh, lalu kembali ke tempatnya.
func _flinch() -> void:
	for member: Node in get_tree().get_nodes_in_group(PartyStage.CAST_GROUP):
		var witness: NPCInteractable = member as NPCInteractable
		if witness == null or witness == runner or not witness.is_visible_in_tree():
			continue
		var away: Vector3 = witness.global_position - valve.global_position
		if witness.npc_id.is_empty() or away.length() > FLINCH_REACH:
			continue
		var sprite: CharacterSprite3D = witness.get_sprite()
		var rest: float = sprite.position.x
		var tween: Tween = create_tween().set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		tween.tween_property(sprite, "position:x", rest + signf(away.x) * FLINCH_DISTANCE, FLINCH_SECONDS)
		tween.tween_interval(0.5)
		tween.tween_property(sprite, "position:x", rest, 0.4)


## Memudar di titik terakhir, di luar ambang pintu ruangan.
func _run_out(fugitive: DialogueActor) -> void:
	var points: Array[Vector3] = _get_points()
	var outside: Vector3 = points.pop_back()
	_spawn_dust(fugitive.global_position)
	for point: Vector3 in points:
		await fugitive.run_to(point, run_speed)
	var sprite: CharacterSprite3D = fugitive.get_sprite()
	sprite.use_plain_material()
	sprite.alpha_cut = SpriteBase3D.ALPHA_CUT_DISABLED
	create_tween().tween_property(sprite, "modulate", Color(0.0, 0.0, 0.0, 0.0), FADE_SECONDS)
	await fugitive.run_to(outside, run_speed)
	fugitive.hide()


# --- Pintu ---

func _run_through_door(fugitive: DialogueActor) -> void:
	var points: Array[Vector3] = _get_points()
	var inside: Vector3 = points.pop_back()
	_spawn_dust(fugitive.global_position)
	fugitive.facing = CharacterSprite3D.Facing.UP
	for index: int in points.size():
		if index == points.size() - 1:
			# Pintunya mulai terbuka sebelum ia sampai di depannya.
			_make_hinge()
			door_shade.show()
			AudioManager.play_sfx("sfx_impact")
			_turn_door(open_degrees, 0.45)
		await fugitive.run_to(points[index], run_speed)
	await _wait(0.18)
	await fugitive.run_to(inside, run_speed * 0.6)
	await _turn_door(0.0, 0.26).finished
	fugitive.hide()
	door_shade.hide()
	AudioManager.play_sfx("sfx_blast")
	camera_rig.shake(0.1, 0.5)
	_spawn_dust(points[-1])


func _make_hinge() -> void:
	if _hinge != null:
		return
	_hinge = Node3D.new()
	add_child(_hinge)
	_hinge.global_position = door_parts[0].global_position + Vector3.LEFT * door_half_width
	for part: Node3D in door_parts:
		part.reparent(_hinge)


func _turn_door(degrees: float, seconds: float) -> Tween:
	var tween: Tween = create_tween().set_trans(Tween.TRANS_QUAD)
	tween.tween_property(_hinge, "rotation:y", deg_to_rad(degrees), seconds)
	return tween


# --- Bersama ---

func _get_points() -> Array[Vector3]:
	var points: Array[Vector3] = []
	for marker: Node in route.get_children():
		points.append((marker as Node3D).global_position)
	return points


func _chase() -> void:
	for member: Node in get_tree().get_nodes_in_group(PartyStage.CAST_GROUP):
		var actor: DialogueActor = member as DialogueActor
		if actor == null or actor.npc_id != chaser_id or not actor.visible:
			continue
		await _wait(chaser_delay)
		if is_instance_valid(actor):
			_spawn_dust(actor.global_position)
			await actor.run_to(chaser_stop, run_speed)
		return


func _spawn_dust(place: Vector3) -> void:
	if dust_scene == null:
		return
	var dust: GPUParticles3D = dust_scene.instantiate()
	add_child(dust)
	dust.global_position = place + Vector3(0.0, 0.08, 0.1)
	dust.scale = Vector3.ONE * 0.5
	dust.finished.connect(dust.queue_free)
	dust.restart()


func _shift_camera() -> void:
	if camera_shift.is_zero_approx() and is_equal_approx(camera_zoom, 1.0):
		return
	_blend_camera(camera_shift, camera_zoom)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished, CONNECT_ONE_SHOT)


func _blend_camera(offset: Vector3, zoom: float) -> void:
	camera_rig.blend_shot(zoom, 0.0, offset, 0.0, camera_seconds)


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	_blend_camera(Vector3.ZERO, 1.0)
