class_name GateChaseCutscene
extends FieldCutscene
## Satu babak dari pengejaran di gerbang Vaelen: seorang penunggang Vaelen berpacu ke gerbang dikejar
## pasukan berkuda Zepharion, dan penjaga gerbang menahan mereka. Tiap babak dipanggil
## `enter_actions` baris dialognya dan berakhir dalam keadaan diam, jadi pemain boleh membaca lama.
##
## Semua posisi dihitung dari tempat rombongan berdiri, karena pemain bisa memicunya dari titik mana
## pun di depan gerbang.

enum Act {
	## Penjaga keluar dari gerbang, penunggang lewat di antara mereka, dan pengejarnya tertahan.
	CHASE,
	## Panah dari menara menghujani pengejar.
	VOLLEY,
	## Pengejar berbalik dan kabur; penjaga kembali ke sisi gerbang.
	RETREAT,
	## Penunggang turun dari kudanya dan mendekati rombongan.
	DISMOUNT,
	## Bintang keluar dari asap dan mendatangi Garrick.
	STAR,
}

const PROJECTILE_SCENE: PackedScene = preload("res://scenes/battle/effects/WeaponProjectile.tscn")
## Jarak dari pemeran paling kiri ke tempat kudanya berhenti.
const HALT_GAP: float = 2.1
## Penjaga berdiri sejauh ini di belakang kuda, dan pengejar berhenti sejauh ini dari penjaga.
const GUARD_GAP: float = 1.75
const STANDOFF_GAP: float = 2.1
const ROW_GAP: float = 1.5
const LANE_WIDTH: float = 0.75
const START_DISTANCE: float = 10.5
const PURSUIT_GAP: float = 4.2
const GUARD_RUN_SPEED: float = 5.0
const ARROW_INTERVAL: float = 0.28
const CAMERA_SECONDS: float = 0.9
const SADDLE_HEIGHT: float = 0.55
const HOP_SPEED: float = 2.4
const HURT_WALK_SPEED: float = 1.1
## Di belakang orangnya, supaya kudanya tidak menutupi rombongan.
const BESIDE_ANGLES: Array[float] = [-60.0, -120.0, -90.0]
const BESIDE_DISTANCE: float = 1.0
## Bintang muncul sejauh ini di balik gerbang.
const STAR_DISTANCE: float = 3.6

@export var act: Act = Act.CHASE
@export var player: PlayerController3D
@export var dialogue_facing: DialogueFacing
@export var camera_rig: FieldCameraRig
@export var rider: MountedRider
@export var pursuers: Array[MountedRider] = []
@export var guards: Array[DialogueActor] = []
## Penunggang yang sudah turun, beserta kudanya dan NPC yang menggantikannya setelah dialog.
@export var rider_on_foot: DialogueActor
@export var rider_horse: StageHorse
@export var rider_npc: NPCInteractable
@export var star_horse: StageHorse
## Anggota party yang didatangi Bintang.
@export var star_owner_id: String = ""
## Tempat pemanah di menara, dan jalan penjaga keluar dari bawah gerbang.
@export var tower: Marker3D
@export var gate_mouth: Marker3D
## ID karakter yang gambar panahnya dipakai.
@export var archer_id: String = ""
@export var chase_bgm: String = ""
## Geseran kamera di babak ini, ditambahkan ke geseran babak sebelumnya. Semuanya kembali saat dialog
## selesai.
@export var camera_shift: Vector3 = Vector3.ZERO
@export_range(1.0, 15.0, 0.1, "suffix:m/s") var gallop_speed: float = 7.5

var _blend_progress: float = 0.0


func _play() -> void:
	_shift_camera()
	match act:
		Act.CHASE:
			await _chase()
		Act.VOLLEY:
			await _volley()
		Act.RETREAT:
			await _retreat()
		Act.DISMOUNT:
			await _dismount()
		Act.STAR:
			await _bring_star()


# --- Babak ---

func _chase() -> void:
	dialogue_facing.focus = rider
	if not chase_bgm.is_empty():
		AudioManager.play_scene_bgm(chase_bgm)
	var halt: Vector3 = _get_halt_point()
	for index: int in guards.size():
		_post_guard(guards[index], halt, index)
	rider.appear_at(halt + Vector3.LEFT * START_DISTANCE, halt)
	for index: int in pursuers.size():
		_pursue(pursuers[index], halt, index)
	await rider.gallop_to(halt, gallop_speed)
	camera_rig.shake(0.04, 0.3)
	await rider.rear_up(0.45)
	# Ia memutar kudanya menghadap pengejarnya, sementara mereka tertahan di depan penjaga.
	rider.look_toward(halt + Vector3.LEFT)
	await _wait(0.9)


func _volley() -> void:
	dialogue_facing.focus = _get_lead_pursuer()
	var style: WeaponStyle = WeaponStyle.load_for(
		DataManager.read_dict(DataManager.get_character(archer_id), "weapon"))
	for index: int in pursuers.size() * 2:
		var pursuer: MountedRider = pursuers[index % pursuers.size()]
		# Jatuh di tanah tepat di depan kukunya.
		_shoot(pursuer, pursuer.global_position + Vector3(1.0 - 0.35 * (index % 3), 0.05, 0.25), style)
		await _wait(ARROW_INTERVAL)
	await _wait(1.1)


func _retreat() -> void:
	dialogue_facing.focus = _get_lead_pursuer()
	for index: int in pursuers.size():
		_flee(pursuers[index], index * 0.2)
	await _wait(1.5)
	dialogue_facing.focus = rider
	for index: int in guards.size():
		_return_guard(guards[index])
	AudioManager.end_scene_bgm()
	await rider.look_toward(player.global_position)
	await _wait(0.5)


func _dismount() -> void:
	dialogue_facing.focus = rider
	var saddle: Vector3 = rider.global_position
	rider_horse.appear_at(saddle, player.global_position)
	rider.vanish()
	rider_on_foot.appear_at(saddle + Vector3(0.1, SADDLE_HEIGHT, 0.3))
	await _wait(0.2)
	await rider_on_foot.run_to(saddle + Vector3(0.1, 0.0, 0.45), HOP_SPEED)
	await _wait(0.35)
	dialogue_facing.focus = rider_on_foot
	await rider_on_foot.run_to(saddle + Vector3(0.7, 0.0, 0.75), HURT_WALK_SPEED)
	# Setelah dialog, NPC-nya melanjutkan dari tempat yang sama.
	rider_npc.global_position = rider_on_foot.global_position
	EventBus.dialogue_finished.connect(
		_release_horse.bind(rider_horse), CONNECT_ONE_SHOT)
	dialogue_facing.focus = null


func _bring_star() -> void:
	var owner_actor: Node3D = _find_owner()
	dialogue_facing.focus = star_horse
	star_horse.global_position = gate_mouth.global_position + Vector3(0.0, 0.0, -STAR_DISTANCE)
	var spot: Vector3 = star_horse.find_spot_beside(owner_actor, BESIDE_DISTANCE, BESIDE_ANGLES)
	star_horse.appear_at(star_horse.global_position, spot)
	star_horse.fade(true, 1.2)
	await star_horse.walk_to(spot, 1.35)
	await star_horse.look_toward(owner_actor.global_position)
	star_horse.lower_head(true)
	EventBus.dialogue_finished.connect(
		_release_horse.bind(star_horse), CONNECT_ONE_SHOT)
	await _wait(0.8)


# --- Pemeran ---

## Keluar dari bawah gerbang, lalu menutup jalan di belakang penunggang.
func _post_guard(guard: DialogueActor, halt: Vector3, index: int) -> void:
	guard.appear_at(guard.get_stage_position())
	await guard.run_to(gate_mouth.global_position, GUARD_RUN_SPEED)
	await guard.run_to(
		halt + Vector3(-GUARD_GAP, 0.0, _get_lane(index, guards.size())), GUARD_RUN_SPEED)
	guard.look(CharacterSprite3D.Facing.LEFT)


## Kembali ke sisi gerbang, tempat NPC penjaganya berdiri setelah dialog.
func _return_guard(guard: DialogueActor) -> void:
	await _wait(0.3)
	await guard.run_to(gate_mouth.global_position + Vector3(
		signf(guard.get_stage_position().x) * 1.75, 0.0, 0.1), GUARD_RUN_SPEED * 0.7)
	guard.look(CharacterSprite3D.Facing.DOWN)


func _pursue(pursuer: MountedRider, halt: Vector3, index: int) -> void:
	var stop: Vector3 = halt + Vector3(
		-GUARD_GAP - STANDOFF_GAP - ROW_GAP * 0.5 * index, 0.0,
		_get_lane(index, pursuers.size()) * 1.2)
	pursuer.appear_at(
		stop + Vector3.LEFT * (START_DISTANCE - GUARD_GAP - STANDOFF_GAP + PURSUIT_GAP), stop)
	await pursuer.gallop_to(stop, gallop_speed)
	await pursuer.rear_up(0.35 + 0.15 * index)


func _shoot(pursuer: MountedRider, point: Vector3, style: WeaponStyle) -> void:
	AudioManager.play_sfx("sfx_shot")
	await _wait(WeaponProjectile.launch(
		PROJECTILE_SCENE, get_parent(), tower.global_position, point, style))
	AudioManager.play_sfx("sfx_impact")
	pursuer.kick_dust(0.6)
	camera_rig.shake(0.03, 0.2)
	await pursuer.rear_up(0.3)


func _flee(pursuer: MountedRider, delay: float) -> void:
	await _wait(delay)
	await pursuer.gallop_to(
		pursuer.global_position + Vector3.LEFT * START_DISTANCE, gallop_speed * 1.1, false)
	pursuer.vanish()


func _release_horse(_dialogue_id: String, horse: StageHorse) -> void:
	horse.release(true)


# --- Posisi ---

## Di kiri rombongan, agak ke belakang supaya tidak menutupi mereka.
func _get_halt_point() -> Vector3:
	var left_edge: float = player.global_position.x
	for member: Node in get_tree().get_nodes_in_group(PartyStage.CAST_GROUP):
		var actor: DialogueActor = member as DialogueActor
		if actor != null and actor.visible and not guards.has(actor):
			left_edge = minf(left_edge, actor.global_position.x)
	return Vector3(left_edge - HALT_GAP, 0.0, player.global_position.z + 0.2)


## Berjajar simetris di kedua sisi jalur kuda.
func _get_lane(index: int, count: int) -> float:
	return (index - (count - 1) * 0.5) * LANE_WIDTH * 2.0


func _get_lead_pursuer() -> Node3D:
	return pursuers[0] if not pursuers.is_empty() else rider


func _find_owner() -> Node3D:
	for member: Node in get_tree().get_nodes_in_group(PartyStage.CAST_GROUP):
		var actor: DialogueActor = member as DialogueActor
		if actor != null and actor.visible and actor.npc_id == star_owner_id:
			return actor
	return player


func _shift_camera() -> void:
	if camera_shift.is_zero_approx():
		return
	_blend_camera(camera_shift)
	EventBus.dialogue_finished.connect(
		func(_dialogue_id: String) -> void: _blend_camera(-camera_shift), CONNECT_ONE_SHOT)


## Ditambahkan sedikit demi sedikit, jadi geseran beberapa babak boleh berjalan bersamaan.
func _blend_camera(shift: Vector3) -> void:
	_blend_progress = 0.0
	create_tween().set_trans(Tween.TRANS_SINE).tween_method(func(progress: float) -> void:
		camera_rig.target_offset += shift * (progress - _blend_progress)
		_blend_progress = progress,
		0.0, 1.0, CAMERA_SECONDS)
