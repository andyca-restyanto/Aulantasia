class_name HiddenArcherCutscene
extends FieldCutscene
## Pemanah yang bersembunyi di pohon (contoh: Wren di `HollowRoad.tscn`, `ch4_s1_03_plague_tents`).
## Tiap babak adalah node sendiri dengan `cutscene_id`-nya, dipanggil `enter_actions` barisnya:
##
## - `SHOT`: kamera bergeser ke `target`, anak panah melesat dari `perch`, memutus `struck_rope`,
##   menancap di `target` (atau `arrow_rest`), kamera bergetar, dan `struck_prop` berputar jatuh
##   pada engselnya (titik asal node-nya), mis. palang jalan. Panahnya tetap tertancap
##   sampai dialog selesai, lalu memudar; geseran kamera juga dikembalikan saat itu.
## - `REVEAL`: `archer` muncul di `perch`, berdiri di dahan.
## - `LEAP`: `archer` melompat turun ke tempat berdirinya (posisi node `DialogueActor`-nya), debu dan
##   getaran kecil saat mendarat, lalu menghadap pemain.
##
## `archer` adalah `DialogueActor` dengan `enter_node_id` kosong, jadi ia hanya tampil lewat adegan ini
## dan hilang (atau pergi lewat `leaves_after_dialogue`) saat dialognya selesai.

enum Stage { SHOT, REVEAL, LEAP }

const PROJECTILE_SCENE: PackedScene = preload("res://scenes/battle/effects/WeaponProjectile.tscn")
const ARROW_FADE_SECONDS: float = 0.4
const SHOT_SFX: String = "sfx_shot"
const HIT_SFX: String = "sfx_impact"

@export var stage: Stage = Stage.SHOT
@export var archer: DialogueActor
## Dahan tempat pemanah berdiri dan melepas panah; titik kakinya.
@export var perch: Marker3D
@export var camera_rig: FieldCameraRig
@export var player: PlayerController3D

@export_group("Tembakan")
## Titik yang dikenai panah, mis. tali palang.
@export var target: Marker3D
## Tempat panah menancap bila bukan di `target`. Arahnya tetap searah lesatannya.
@export var arrow_rest: Marker3D
## Disembunyikan saat terkena, mis. tali yang putus.
@export var struck_rope: Node3D
## Jatuh berputar pada titik asalnya saat terkena, mis. palang yang ditahan tali itu.
@export var struck_prop: Node3D
## Sumbu putar jatuhnya, di ruang dunia. Sudut positif mengikuti kaidah tangan kanan.
@export var prop_fall_axis: Vector3 = Vector3.RIGHT
@export_range(-90.0, 90.0, 0.5, "suffix:°") var prop_fall_degrees: float = 15.0
@export_range(0.05, 2.0, 0.05, "suffix:s") var prop_fall_seconds: float = 0.45
## Geseran kamera selama dialog, supaya pemanah dan sasarannya sama-sama terlihat.
@export var camera_shift: Vector3 = Vector3.ZERO
@export_range(0.1, 3.0, 0.1, "suffix:s") var camera_seconds: float = 0.5
@export_range(0.0, 0.5, 0.01, "suffix:m") var hit_shake: float = 0.07
@export_range(0.0, 2.0, 0.05, "suffix:s") var hit_shake_seconds: float = 0.3
## Jeda setelah panah menancap, sebelum dialog berlanjut.
@export_range(0.0, 2.0, 0.05, "suffix:s") var rest_seconds: float = 0.5

@export_group("Lompatan")
## Debu sekali sembur (`StepDust.tscn`).
@export var dust_scene: PackedScene
@export_range(0.1, 2.0, 0.05, "suffix:s") var leap_seconds: float = 0.55
## Tinggi puncak lompatan di atas garis lurus dari dahan ke tanah.
@export_range(0.0, 2.0, 0.05, "suffix:m") var leap_height: float = 0.5
@export_range(0.0, 0.3, 0.005) var landing_squash: float = 0.12
@export_range(0.0, 0.5, 0.01, "suffix:m") var landing_shake: float = 0.04

var _base_offset: Vector3 = Vector3.ZERO
var _camera_tween: Tween
var _stuck_arrow: Sprite3D


func _play() -> void:
	match stage:
		Stage.SHOT:
			await _play_shot()
		Stage.REVEAL:
			_play_reveal()
		Stage.LEAP:
			await _play_leap()


func _play_shot() -> void:
	if archer == null or perch == null or target == null:
		push_warning("HiddenArcherCutscene: pemanah, dahan, atau sasaran belum diisi.")
		return
	if not EventBus.dialogue_finished.is_connected(_on_event_bus_dialogue_finished):
		EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)
	if camera_rig != null and not camera_shift.is_zero_approx():
		_base_offset = camera_rig.target_offset
		_blend_camera(_base_offset + camera_shift)
		await _wait(camera_seconds)

	var style: WeaponStyle = WeaponStyle.load_for(
		DataManager.read_dict(DataManager.get_character(archer.npc_id), "weapon"))
	AudioManager.play_sfx(SHOT_SFX)
	var flight_seconds: float = WeaponProjectile.launch(
		PROJECTILE_SCENE, get_parent(), _get_launch_point(), target.global_position, style)
	await _wait(flight_seconds)

	AudioManager.play_sfx(HIT_SFX)
	if struck_rope != null:
		struck_rope.hide()
	if camera_rig != null:
		camera_rig.shake(hit_shake, hit_shake_seconds)
	_stick_arrow(style)
	_topple_prop()
	await _wait(rest_seconds)


func _play_reveal() -> void:
	if archer == null or perch == null:
		push_warning("HiddenArcherCutscene: pemanah atau dahan belum diisi.")
		return
	archer.facing = _get_facing_to_player(perch.global_position)
	archer.appear_at(perch.global_position)


func _play_leap() -> void:
	if archer == null:
		push_warning("HiddenArcherCutscene: pemanah belum diisi.")
		return
	var landing: Vector3 = archer.get_stage_position()
	if not archer.visible:
		# Babak REVEAL terlewat (mis. dialognya diubah); tetap mulai dari dahan.
		archer.appear_at(perch.global_position if perch != null else landing)
	var start: Vector3 = archer.global_position
	var sprite: CharacterSprite3D = archer.get_sprite()
	archer.look(_get_facing_to_player(landing))

	var jump: Tween = create_tween()
	jump.tween_method(func(progress: float) -> void:
		var arc: float = 4.0 * progress * (1.0 - progress) * leap_height
		archer.global_position = start.lerp(landing, progress) + Vector3.UP * arc
		# Badannya meregang saat naik dan merapat saat turun.
		sprite.apply_weight(0.0, -landing_squash * 0.5 * sin(progress * PI)),
		0.0, 1.0, leap_seconds).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	await jump.finished

	archer.global_position = landing
	AudioManager.play_sfx(HIT_SFX)
	if camera_rig != null:
		camera_rig.shake(landing_shake, 0.25)
	_spawn_dust(landing)
	var settle: Tween = create_tween()
	settle.tween_method(func(amount: float) -> void:
		sprite.apply_weight(0.0, amount),
		landing_squash, 0.0, 0.25).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	await settle.finished
	sprite.reset_stride()


## Titik lepas panah: setinggi dada pemanah di dahan.
func _get_launch_point() -> Vector3:
	return perch.global_position + Vector3.UP * 0.9


## Panah yang tertancap: gambar yang sama dengan proyektilnya, miring searah lesatannya.
func _stick_arrow(style: WeaponStyle) -> void:
	var rest: Vector3 = arrow_rest.global_position if arrow_rest != null else target.global_position
	var direction: Vector3 = target.global_position - _get_launch_point()
	_stuck_arrow = Sprite3D.new()
	_stuck_arrow.name = "StuckArrow"
	_stuck_arrow.texture = style.texture
	_stuck_arrow.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	_stuck_arrow.alpha_cut = SpriteBase3D.ALPHA_CUT_DISCARD
	_stuck_arrow.modulate = style.color
	add_child(_stuck_arrow)
	if _stuck_arrow.texture != null:
		_stuck_arrow.pixel_size = style.size / _stuck_arrow.texture.get_width()
	# Ujungnya (sisi kanan gambar) terbenam: badan panah mundur setengah panjangnya dari titik tancap.
	_stuck_arrow.global_position = rest - direction.normalized() * style.size * 0.35
	var camera: Camera3D = get_viewport().get_camera_3d()
	if camera != null:
		_stuck_arrow.global_basis = WeaponStyle.get_screen_basis(camera, direction)


func _topple_prop() -> void:
	if struck_prop == null:
		return
	var original: Basis = struck_prop.global_basis
	var axis: Vector3 = prop_fall_axis.normalized()
	var fall: Tween = create_tween()
	fall.tween_method(func(angle: float) -> void:
		struck_prop.global_basis = Basis(axis, angle) * original,
		0.0, deg_to_rad(prop_fall_degrees), prop_fall_seconds).set_trans(
			Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	# Debu di ujung yang menghantam tanah: titik terjauh dari engsel searah tali yang putus.
	var landing: Vector3 = target.global_position
	landing.y = 0.0
	fall.tween_callback(_spawn_dust.bind(landing))
	if camera_rig != null:
		fall.tween_callback(camera_rig.shake.bind(hit_shake * 0.5, 0.2))


func _spawn_dust(place: Vector3) -> void:
	if dust_scene == null:
		return
	var dust: GPUParticles3D = dust_scene.instantiate()
	add_child(dust)
	dust.global_position = place + Vector3(0.0, 0.08, 0.15)
	dust.finished.connect(dust.queue_free)
	dust.restart()


func _get_facing_to_player(from: Vector3) -> CharacterSprite3D.Facing:
	if player == null:
		return archer.facing
	var direction: Vector3 = player.global_position - from
	return CharacterSprite3D.get_facing(Vector2(direction.x, direction.z))


func _blend_camera(offset: Vector3) -> void:
	if _camera_tween != null:
		_camera_tween.kill()
	_camera_tween = create_tween().set_trans(Tween.TRANS_SINE)
	_camera_tween.tween_property(camera_rig, "target_offset", offset, camera_seconds)


## Membersihkan panah yang tertancap dan mengembalikan kamera.
func _on_event_bus_dialogue_finished(finished_dialogue_id: String) -> void:
	if finished_dialogue_id != archer.dialogue_id:
		return
	EventBus.dialogue_finished.disconnect(_on_event_bus_dialogue_finished)
	if camera_rig != null and not camera_shift.is_zero_approx():
		_blend_camera(_base_offset)
	if _stuck_arrow == null:
		return
	var arrow: Sprite3D = _stuck_arrow
	_stuck_arrow = null
	arrow.alpha_cut = SpriteBase3D.ALPHA_CUT_DISABLED
	var fade: Tween = create_tween()
	fade.tween_property(arrow, "modulate:a", 0.0, ARROW_FADE_SECONDS)
	fade.tween_callback(arrow.queue_free)
