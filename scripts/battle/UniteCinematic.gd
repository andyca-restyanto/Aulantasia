class_name UniteCinematic
extends Node3D
## Panggung Resonansi Cakrawala: meredupkan arena, mendekatkan dan mengguncang kamera,
## menyalakan berkas cahaya antaranggota, dan menampilkan total damage.
##
## Urutannya diatur TurnManager, sedangkan gerakan karakternya ada di BattleUnit.
## Warna dari `battle_effects.json` dan teks dari `battle_text.json`.

const BEAM_SCENE: PackedScene = preload("res://scenes/battle/effects/ResonanceBeam.tscn")

const BEGIN_SECONDS: float = 0.45
const END_SECONDS: float = 0.5
## Titik pandang kamera dinaikkan setinggi dada karakter.
const FOCUS_HEIGHT: float = 0.5
const TOTAL_TEXT_HEIGHT: float = 0.85
const TOTAL_TEXT_SCALE: float = 2.0
const HITS_TEXT_SCALE: float = 0.7
## Jarak teks jumlah pukulan di bawah angka total.
const HITS_TEXT_DROP: float = 0.44
const TEXT_HOLD_SECONDS: float = 0.5

@export var camera_rig: FieldCameraRig
@export var sun: DirectionalLight3D
@export var world_environment: WorldEnvironment

@export_group("Cahaya Redup")
## Sisa cahaya arena (0-1) selama adegan.
@export_range(0.0, 1.0, 0.01) var dimmed_sun: float = 0.12
@export_range(0.0, 1.0, 0.01) var dimmed_ambient: float = 0.4
@export_range(0.0, 1.0, 0.01) var dimmed_background: float = 0.15

@export_group("Kamera")
@export_range(3.0, 20.0, 0.1) var members_distance: float = 5.1
@export_range(3.0, 20.0, 0.1) var target_distance: float = 5.5

var _beams: Array[ResonanceBeam] = []
var _stage_tween: Tween
var _shake_tween: Tween

## Keadaan arena sebelum adegan, untuk dipulihkan di `end()`.
var _environment: Environment
var _normal_sun: float = 0.0
var _normal_ambient: float = 0.0
var _normal_background: Color = Color.BLACK
var _normal_camera_position: Vector3 = Vector3.ZERO
var _normal_camera_distance: float = 0.0


## Arena meredup dan kamera mendekat ke `members`.
func begin(members: Array[BattleUnit]) -> void:
	_remember_stage()
	var tween: Tween = _restart_stage_tween()
	_move_light(tween, dimmed_sun, dimmed_ambient, dimmed_background, BEGIN_SECONDS)
	_move_camera(tween, get_center(members) + Vector3.UP * FOCUS_HEIGHT, members_distance, BEGIN_SECONDS)
	await tween.finished


## Sepasang berkas perak dan emas di antara tiap anggota yang berurutan.
func link_members(members: Array[BattleUnit]) -> void:
	for index: int in members.size() - 1:
		_add_beams(members[index], members[index + 1])
	if members.size() > 2:
		_add_beams(members[members.size() - 1], members[0])
	await get_tree().create_timer(ResonanceBeam.GROW_SECONDS).timeout


func cut_links() -> void:
	for beam: ResonanceBeam in _beams:
		beam.dissolve()
	_beams.clear()


## Kamera mengikuti serbuan ke `world_position` tanpa ditunggu.
func follow_to(world_position: Vector3, seconds: float) -> void:
	_move_camera(
		_restart_stage_tween(), world_position + Vector3.UP * FOCUS_HEIGHT, target_distance, seconds)


func shake(strength: float, seconds: float) -> void:
	var camera: Camera3D = get_viewport().get_camera_3d()
	if camera == null:
		return
	if _shake_tween != null:
		_shake_tween.kill()
	_shake_tween = camera.create_tween()
	_shake_tween.tween_method(func(remaining: float) -> void:
		camera.h_offset = randf_range(-strength, strength) * remaining
		camera.v_offset = randf_range(-strength, strength) * remaining,
		1.0, 0.0, seconds)


func show_total(world_position: Vector3, amount: int, hits: int) -> void:
	var texts: Dictionary = DataManager.get_entry("battle_text", "floating")
	var place: Vector3 = world_position + Vector3.UP * TOTAL_TEXT_HEIGHT
	FloatingText.spawn(
		self, place, DataManager.read_string(texts, "unite_total", "").format({"amount": amount}),
		BattleEffect.get_color("text_colors", "unite_total"), TOTAL_TEXT_SCALE, TEXT_HOLD_SECONDS)
	FloatingText.spawn(
		self, place + Vector3.DOWN * HITS_TEXT_DROP,
		DataManager.read_string(texts, "unite_hits", "").format({"hits": hits}),
		BattleEffect.get_color("text_colors", "unite_hits"), HITS_TEXT_SCALE, TEXT_HOLD_SECONDS)


## Cahaya dan kamera kembali seperti sebelum adegan.
func end() -> void:
	cut_links()
	var tween: Tween = _restart_stage_tween()
	_move_light(tween, 1.0, 1.0, 1.0, END_SECONDS)
	_move_camera(tween, _normal_camera_position, _normal_camera_distance, END_SECONDS)
	await tween.finished


func _remember_stage() -> void:
	_environment = world_environment.environment
	_normal_sun = sun.light_energy
	_normal_ambient = _environment.ambient_light_energy
	_normal_background = _environment.background_color
	_normal_camera_position = camera_rig.global_position
	_normal_camera_distance = camera_rig.distance


static func get_center(units: Array[BattleUnit]) -> Vector3:
	var center: Vector3 = Vector3.ZERO
	for unit: BattleUnit in units:
		center += unit.global_position / units.size()
	return center


func _add_beams(from: BattleUnit, to: BattleUnit) -> void:
	var colors: Array[String] = ["unite_silver", "unite_gold"]
	for index: int in colors.size():
		var beam: ResonanceBeam = BEAM_SCENE.instantiate()
		add_child(beam)
		beam.link(
			from, to, BattleEffect.get_color("action_colors", colors[index]), index * PI)
		_beams.append(beam)


func _restart_stage_tween() -> Tween:
	if _stage_tween != null:
		_stage_tween.kill()
	_stage_tween = create_tween().set_parallel().set_trans(
		Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
	return _stage_tween


func _move_light(
		tween: Tween, sun_ratio: float, ambient_ratio: float, background_ratio: float,
		seconds: float) -> void:
	tween.tween_property(sun, "light_energy", _normal_sun * sun_ratio, seconds)
	tween.tween_property(
		_environment, "ambient_light_energy", _normal_ambient * ambient_ratio, seconds)
	tween.tween_property(
		_environment, "background_color",
		Color.BLACK.lerp(_normal_background, background_ratio), seconds)


func _move_camera(tween: Tween, focus: Vector3, distance: float, seconds: float) -> void:
	tween.tween_property(camera_rig, "global_position", focus, seconds)
	tween.tween_property(camera_rig, "distance", distance, seconds)
