class_name LiftRideCutscene
extends FieldCutscene
## Rombongan naik lift rantai: Raiden dan rekan-rekannya berjalan masuk satu per satu, operatornya
## menyusul terakhir, lalu lift turun (atau naik, bila `depth` negatif) bersama semua yang berdiri di lantainya.
## Tanpa operator yang tampil, hanya Raiden dan rekan yang sedang tampil yang naik.
##
## Tiap babak satu node dengan `cutscene_id` sendiri; `lift`, `operator`, dan titiknya sama. Letak node ini
## adalah pusat lantai lift di permukaan tanah, dan menjadi titik pandang kamera selama adegannya.

enum Act {
	## Semua berjalan masuk ke lift.
	BOARD,
	## Lift bergerak sejauh `depth` bersama penumpangnya.
	DESCEND,
}

const ACTOR_SCENE: PackedScene = preload("res://scenes/world/DialogueActor.tscn")
## Yang sudah berada di lantai lift setelah babak BOARD.
const RIDER_GROUP: StringName = &"lift_riders"
const JOLT_DEPTH: float = 0.06
const JOLT_SECONDS: float = 0.16

@export var act: Act = Act.BOARD
@export var lift: Node3D
@export var player: PlayerController3D
@export var camera_rig: FieldCameraRig

@export_group("Naik")
@export var dialogue_id: String = ""
## NPC yang menjalankan lift; ia masuk paling akhir. Kosong atau tersembunyi = lift dijalankan sendiri.
@export var operator: NPCInteractable
## Titik di depan pintu lift, relatif terhadap node ini.
@export var door_offset: Vector3 = Vector3(2.2, 0.0, 0.0)
@export var player_spot: Vector3 = Vector3(-0.55, 0.0, 0.5)
@export var operator_spot: Vector3 = Vector3(0.6, 0.0, 0.5)
## Tempat berdiri rekan-rekannya, dari yang masuk lebih dulu.
@export var party_spots: Array[Vector3] = [
	Vector3(-0.95, 0.0, -0.4), Vector3(0.0, 0.0, -0.45), Vector3(0.95, 0.0, -0.4), Vector3(-1.1, 0.0, 0.1),
]
@export_range(0.5, 6.0, 0.1, "suffix:m/s") var walk_speed: float = 2.2
## Jeda antara satu orang dan berikutnya.
@export_range(0.0, 3.0, 0.05, "suffix:s") var interval: float = 0.45

@export_group("Turun")
## Negatif = lift naik.
@export_range(-20.0, 20.0, 0.1, "suffix:m") var depth: float = 6.0
@export_range(0.5, 12.0, 0.1, "suffix:s") var descend_seconds: float = 4.6
## Rantai lift; ujung atasnya tetap di `chain_top` selama lift turun.
@export var chains: Array[MeshInstance3D] = []
@export var chain_top: float = 5.2
@export var sound_id: String = ""
## Debu sekali sembur (`StepDust.tscn`).
@export var dust_scene: PackedScene

var _walking_count: int = 0


func _ready() -> void:
	super()
	_fit_chains()


func _play() -> void:
	match act:
		Act.BOARD:
			await _board()
		Act.DESCEND:
			await _descend()


func _board() -> void:
	camera_rig.target = self
	var guide: DialogueActor = (
		_replace_operator() if operator != null and operator.visible else null)
	var party: Array[DialogueActor] = _get_party(guide)
	_walking_count = party.size() + 1
	_walk_player()
	for index: int in party.size():
		_walk_actor(party[index], party_spots[index], (index + 1) * interval)
	while _walking_count > 0:
		await get_tree().process_frame
	if guide != null:
		_walking_count = 1
		_walk_actor(guide, operator_spot, 0.25)
		while _walking_count > 0:
			await get_tree().process_frame
	await _wait(0.4)


## NPC punya badan padat dan arah hadapnya diatur dialog, jadi yang berjalan adalah pemeran penggantinya.
func _replace_operator() -> DialogueActor:
	var guide: DialogueActor = ACTOR_SCENE.instantiate()
	guide.npc_id = operator.npc_id
	guide.dialogue_id = dialogue_id
	add_child(guide)
	guide.appear_at(operator.global_position)
	operator.hide()
	return guide


## Rekan yang sedang tampil di dialog ini, dari yang paling dekat ke lift.
func _get_party(guide: DialogueActor) -> Array[DialogueActor]:
	var party: Array[DialogueActor] = []
	for member: Node in get_tree().get_nodes_in_group(PartyStage.CAST_GROUP):
		var actor: DialogueActor = member as DialogueActor
		if actor != null and actor != guide and actor.visible and actor.dialogue_id == dialogue_id:
			party.append(actor)
	var door: Vector3 = to_global(door_offset)
	party.sort_custom(func(a: DialogueActor, b: DialogueActor) -> bool:
		return a.global_position.distance_to(door) < b.global_position.distance_to(door))
	if party.size() > party_spots.size():
		push_warning("LiftRideCutscene '%s': party_spots kurang." % cutscene_id)
		party.resize(party_spots.size())
	return party


func _walk_player() -> void:
	for point: Vector3 in _get_route(player.global_position, player_spot):
		await player.run_to(point, walk_speed)
	player.look(CharacterSprite3D.Facing.DOWN)
	player.add_to_group(RIDER_GROUP)
	_walking_count -= 1


func _walk_actor(actor: DialogueActor, spot: Vector3, delay: float) -> void:
	await _wait(delay)
	for point: Vector3 in _get_route(actor.global_position, spot):
		await actor.run_to(point, walk_speed)
	actor.look(CharacterSprite3D.Facing.DOWN)
	actor.add_to_group(RIDER_GROUP)
	_walking_count -= 1


## Selalu lewat pintunya. Yang berdiri di samping lift menyusuri sisinya dulu supaya tidak menembus tiang.
func _get_route(from: Vector3, spot: Vector3) -> Array[Vector3]:
	var door: Vector3 = to_global(door_offset)
	var route: Array[Vector3] = [door, to_global(spot)]
	if from.x < door.x:
		route.push_front(Vector3(door.x, door.y, from.z))
	return route


func _descend() -> void:
	camera_rig.target = self
	if not sound_id.is_empty():
		AudioManager.play_sfx(sound_id)
	camera_rig.shake(0.05, 0.6)
	_spawn_dust()
	var riders: Array[Node3D] = [lift]
	for rider: Node in get_tree().get_nodes_in_group(RIDER_GROUP):
		riders.append(rider as Node3D)
	var heights: Array[float] = []
	for rider: Node3D in riders:
		heights.append(rider.global_position.y)
	var move: Callable = func(drop: float) -> void:
		for index: int in riders.size():
			riders[index].global_position.y = heights[index] - drop
		_fit_chains()
	# Tersentak sebentar saat remnya lepas, baru turun.
	var tween: Tween = create_tween().set_trans(Tween.TRANS_SINE)
	tween.tween_method(move, 0.0, JOLT_DEPTH, JOLT_SECONDS)
	tween.tween_interval(0.35)
	tween.tween_method(move, JOLT_DEPTH, depth, descend_seconds).set_ease(Tween.EASE_IN)
	await tween.finished


## Memanjangkan rantai dari atap lift sampai `chain_top`.
func _fit_chains() -> void:
	for chain: MeshInstance3D in chains:
		var length: float = (chain.mesh as CylinderMesh).height
		# Titik gantungnya di lantai atas lift, dalam ruang lift.
		var bottom: float = chain.get_meta(&"bottom", chain.position.y - length * 0.5)
		chain.set_meta(&"bottom", bottom)
		var top: float = lift.to_local(Vector3(0.0, chain_top, 0.0)).y
		chain.scale.y = (top - bottom) / length
		chain.position.y = (top + bottom) * 0.5


func _spawn_dust() -> void:
	if dust_scene == null:
		return
	for side: float in [-1.0, 1.0]:
		var dust: GPUParticles3D = dust_scene.instantiate()
		add_child(dust)
		dust.position = Vector3(side * 1.2, 0.08, 1.5)
		dust.finished.connect(dust.queue_free)
		dust.restart()
