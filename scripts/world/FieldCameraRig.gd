class_name FieldCameraRig
extends Node3D
## Rig kamera field HD-2D: perspektif miring, mengikuti target, dengan DOF near/far.
##
## Rig berada di posisi target; Camera3D anak dimundurkan sejauh `distance` pada sudut
## `tilt_degrees`, sehingga bidang fokus DOF selalu tepat di karakter. Area yang lebih dekat
## (bawah layar) dan lebih jauh (atas layar) di-blur untuk efek tilt-shift.
##
## `distance`, `target_offset`, dan `dof_far_margin` milik scene dan adegan. Sudut sementara dari
## ExplorationDirector ditumpuk di atasnya lewat `blend_shot()`, jadi keduanya tidak saling menimpa.

## Gerak secepat ini (unit/detik) hanya terjadi saat target dipindahkan, bukan berjalan.
const TELEPORT_SPEED: float = 40.0
## Jarak kamera terdekat saat menghindari bangunan, dan langkah pencariannya.
## Adegan cerita dan `follow_limits` ditata untuk pandangan selebar jarak ini.
const STAGING_DISTANCE: float = 13.5
const CLOSEST_SAFE_DISTANCE: float = 7.0
const SAFE_STEP: float = 0.5
const SAFE_SMOOTHING: float = 5.0
const CAMERA_RADIUS: float = 0.4
const WORLD_COLLISION_MASK: int = 1

@export var target: Node3D
@export var target_offset: Vector3 = Vector3(0.0, 0.5, 0.0)
@export_range(10.0, 80.0, 0.5, "suffix:°") var tilt_degrees: float = 35.0:
	set(value):
		tilt_degrees = value
		if is_node_ready():
			_apply_camera_pose()
## Jarak biasa semua peta. Pada FOV 35 dan viewport 1080p, tokoh tampil setinggi sekitar 170 piksel.
@export_range(4.0, 60.0, 0.5) var distance: float = 10.0:
	set(value):
		distance = value
		if is_node_ready():
			_apply_camera_pose()
			_apply_depth_of_field()
@export_range(10.0, 75.0, 0.5, "suffix:°") var fov_degrees: float = 35.0
## 0 = langsung menempel tanpa smoothing.
@export_range(0.0, 30.0, 0.1) var follow_smoothing: float = 6.0
## Kamera mendahului arah gerak target sejauh ini pada `look_ahead_speed`; 0 = tidak dipakai.
@export_range(0.0, 5.0, 0.05) var look_ahead_distance: float = 0.0
@export_range(0.1, 10.0, 0.1) var look_ahead_smoothing: float = 2.5
@export_range(0.5, 20.0, 0.1) var look_ahead_speed: float = 5.0
## Batas (X, Z) tempat kamera boleh mengikuti target, supaya bagian luar ruangan tidak memenuhi layar.
## Ukuran nol = tanpa batas. Geseran adegan tetap berlaku di atasnya. Ditulis untuk `STAGING_DISTANCE`;
## pada jarak yang lebih dekat batasnya melebar sendiri, sehingga tepi yang terlihat tetap sama.
@export var follow_limits: Rect2 = Rect2()
## Kamera maju selama titiknya berada di dalam benda padat.
@export var avoids_geometry: bool = false

@export_group("Depth of Field")
## Objek yang lebih dekat dari (distance - margin) mulai blur.
@export var dof_near_margin: float = 2.5
@export var dof_near_transition: float = 3.5
## Objek yang lebih jauh dari (distance + margin) mulai blur.
@export var dof_far_margin: float = 3.0:
	set(value):
		dof_far_margin = value
		if is_node_ready():
			_apply_depth_of_field()
@export var dof_far_transition: float = 7.0
@export_range(0.0, 1.0, 0.01) var dof_blur_amount: float = 0.12:
	set(value):
		dof_blur_amount = value
		if is_node_ready():
			_apply_depth_of_field()

## `true` selama dialog: kamera kembali ke tengah target.
var is_look_ahead_paused: bool = false
## `true` selama CameraZone mengatur `distance`; DialogueFraming tidak ikut campur.
var is_zone_active: bool = false

var _shake_tween: Tween
var _shot_tween: Tween
var _stage_tween: Tween
## Pengali jarak dari DialogueFraming; 1 = biasa.
var _stage_zoom: float = 1.0
var _shot_zoom: float = 1.0
var _shot_tilt: float = 0.0
var _shot_offset: Vector3 = Vector3.ZERO
var _shot_focus: float = 0.0
var _look_ahead: Vector3 = Vector3.ZERO
var _last_target_position: Vector3 = Vector3.ZERO
## Pengali jarak selama kamera menghindari bangunan; 1 = tidak terhalang.
var _safe_ratio: float = 1.0
var _probe: PhysicsShapeQueryParameters3D

@onready var _camera: Camera3D = %Camera


func _ready() -> void:
	_apply_camera_pose()
	_apply_depth_of_field()
	snap_to_target()
	EventBus.graphics_changed.connect(_apply_depth_of_field)


func _physics_process(delta: float) -> void:
	if target == null:
		return
	_update_look_ahead(delta)
	var goal: Vector3 = _limit(target.global_position + _look_ahead) + target_offset + _shot_offset
	if follow_smoothing <= 0.0:
		global_position = goal
	else:
		# Smoothing independen frame-rate.
		global_position = global_position.lerp(goal, 1.0 - exp(-follow_smoothing * delta))
	if avoids_geometry:
		_avoid_geometry(delta)


func _limit(point: Vector3) -> Vector3:
	if not follow_limits.has_area():
		return point
	var gap: float = maxf(0.0, STAGING_DISTANCE - get_current_distance())
	var pitch: float = deg_to_rad(tilt_degrees + _shot_tilt)
	var half_view: float = deg_to_rad(fov_degrees * 0.5)
	var view: Vector2 = get_viewport().get_visible_rect().size
	# Bagian tanah yang tidak terlihat lagi di samping, di atas, dan di bawah layar.
	var side: float = gap * tan(half_view) * view.x / view.y
	var up: float = gap * (sin(pitch) / tan(pitch - half_view) - cos(pitch))
	var down: float = gap * (cos(pitch) - sin(pitch) / tan(pitch + half_view))
	return Vector3(
		clampf(point.x, follow_limits.position.x - side, follow_limits.end.x + side), point.y,
		clampf(point.z, follow_limits.position.y - up, follow_limits.end.y + down))


## Memindahkan rig langsung ke target tanpa smoothing (dipakai saat spawn/teleport).
func snap_to_target() -> void:
	if target != null:
		_look_ahead = Vector3.ZERO
		_last_target_position = target.global_position
		global_position = _limit(target.global_position) + target_offset + _shot_offset


## Sudut kamera sementara yang ditumpuk di atas setelan scene: pengali jarak, tambahan kemiringan,
## geseran, dan tambahan jarak tajam. `blend_shot(1, 0, Vector3.ZERO, 0, detik)` mengembalikannya.
func blend_shot(
		zoom: float, tilt_offset: float, offset: Vector3, extra_focus: float, seconds: float) -> void:
	if _shot_tween != null:
		_shot_tween.kill()
	var from: Vector3 = Vector3(_shot_zoom, _shot_tilt, _shot_focus)
	var to: Vector3 = Vector3(zoom, tilt_offset, extra_focus)
	var from_offset: Vector3 = _shot_offset
	_shot_tween = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_shot_tween.tween_method(func(progress: float) -> void:
		var shot: Vector3 = from.lerp(to, progress)
		_shot_zoom = shot.x
		_shot_tilt = shot.y
		_shot_focus = shot.z
		_shot_offset = from_offset.lerp(offset, progress)
		_apply_camera_pose()
		_apply_depth_of_field(), 0.0, 1.0, maxf(seconds, 0.01))


## Melebarkan bingkai selama dialog; `blend_stage(1.0, detik)` mengembalikannya.
func blend_stage(zoom: float, seconds: float) -> void:
	if is_equal_approx(zoom, _stage_zoom) and _stage_tween == null:
		return
	if _stage_tween != null:
		_stage_tween.kill()
	_stage_tween = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_stage_tween.tween_method(func(value: float) -> void:
		_stage_zoom = value
		_apply_camera_pose()
		_apply_depth_of_field(), _stage_zoom, zoom, maxf(seconds, 0.01))


## Jarak kamera yang benar-benar dipakai sekarang.
func get_current_distance() -> float:
	return distance * _stage_zoom * _shot_zoom * _safe_ratio


## Getaran yang mereda sendiri; `strength` dalam unit.
func shake(strength: float, seconds: float) -> void:
	if _shake_tween != null:
		_shake_tween.kill()
	_shake_tween = create_tween()
	_shake_tween.tween_method(func(remaining: float) -> void:
		_camera.h_offset = randf_range(-strength, strength) * remaining
		_camera.v_offset = randf_range(-strength, strength) * remaining,
		1.0, 0.0, seconds)


func _update_look_ahead(delta: float) -> void:
	var movement: Vector3 = target.global_position - _last_target_position
	_last_target_position = target.global_position
	if look_ahead_distance <= 0.0:
		return
	var goal: Vector3 = Vector3.ZERO
	var speed: float = Vector2(movement.x, movement.z).length() / delta
	if not is_look_ahead_paused and speed > 0.1 and speed < TELEPORT_SPEED:
		goal = Vector3(movement.x, 0.0, movement.z).normalized() * (
			look_ahead_distance * minf(speed / look_ahead_speed, 1.0))
	_look_ahead = _look_ahead.lerp(goal, 1.0 - exp(-look_ahead_smoothing * delta))


func _avoid_geometry(delta: float) -> void:
	var goal: float = _find_safe_ratio()
	if is_equal_approx(goal, _safe_ratio):
		return
	_safe_ratio = lerpf(_safe_ratio, goal, 1.0 - exp(-SAFE_SMOOTHING * delta))
	if absf(goal - _safe_ratio) < 0.001:
		_safe_ratio = goal
	_apply_camera_pose()
	_apply_depth_of_field()


## Jarak terjauh yang titik kameranya bebas. Bila semuanya terhalang, jarak aslinya dipakai:
## benda di antara kamera dan pemain sudah ditembuspandangkan OcclusionFader.
func _find_safe_ratio() -> float:
	if _probe == null:
		var sphere: SphereShape3D = SphereShape3D.new()
		sphere.radius = CAMERA_RADIUS
		_probe = PhysicsShapeQueryParameters3D.new()
		_probe.shape = sphere
		_probe.collision_mask = WORLD_COLLISION_MASK
	var space: PhysicsDirectSpaceState3D = get_world_3d().direct_space_state
	var wanted: float = distance * _stage_zoom * _shot_zoom
	var candidate: float = wanted
	while candidate >= minf(CLOSEST_SAFE_DISTANCE, wanted):
		_probe.transform.origin = global_position + _get_camera_offset(candidate)
		if space.intersect_shape(_probe, 1).is_empty():
			return candidate / wanted
		candidate -= SAFE_STEP
	return 1.0


func _get_camera_offset(from_distance: float) -> Vector3:
	var pitch: float = deg_to_rad(tilt_degrees + _shot_tilt)
	return Vector3(0.0, sin(pitch) * from_distance, cos(pitch) * from_distance)


func _apply_camera_pose() -> void:
	var pitch: float = deg_to_rad(tilt_degrees + _shot_tilt)
	_camera.position = _get_camera_offset(get_current_distance())
	_camera.rotation = Vector3(-pitch, 0.0, 0.0)
	_camera.fov = fov_degrees


func _apply_depth_of_field() -> void:
	var attributes: CameraAttributesPractical = _camera.attributes as CameraAttributesPractical
	if attributes == null:
		attributes = CameraAttributesPractical.new()
		_camera.attributes = attributes
	var is_enabled: bool = GraphicsSettings.shows_depth_of_field()
	var focus: float = get_current_distance()
	attributes.dof_blur_near_enabled = is_enabled
	attributes.dof_blur_near_distance = maxf(0.1, focus - dof_near_margin)
	attributes.dof_blur_near_transition = dof_near_transition
	attributes.dof_blur_far_enabled = is_enabled
	attributes.dof_blur_far_distance = focus + dof_far_margin + _shot_focus
	attributes.dof_blur_far_transition = dof_far_transition
	attributes.dof_blur_amount = dof_blur_amount
