class_name FieldCameraRig
extends Node3D
## Rig kamera field HD-2D: perspektif miring, mengikuti target, dengan DOF near/far.
##
## Rig berada di posisi target; Camera3D anak dimundurkan sejauh `distance` pada sudut
## `tilt_degrees`, sehingga bidang fokus DOF selalu tepat di karakter. Area yang lebih dekat
## (bawah layar) dan lebih jauh (atas layar) di-blur untuk efek tilt-shift.

@export var target: Node3D
@export var target_offset: Vector3 = Vector3(0.0, 0.5, 0.0)
@export_range(10.0, 80.0, 0.5, "suffix:°") var tilt_degrees: float = 35.0
## 13.5 pada FOV 35 membuat sprite 128 px tampil mendekati 1:1 di viewport 1080p.
@export_range(4.0, 60.0, 0.5) var distance: float = 13.5:
	set(value):
		distance = value
		if is_node_ready():
			_apply_camera_pose()
			_apply_depth_of_field()
@export_range(10.0, 75.0, 0.5, "suffix:°") var fov_degrees: float = 35.0
## 0 = langsung menempel tanpa smoothing.
@export_range(0.0, 30.0, 0.1) var follow_smoothing: float = 6.0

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
@export_range(0.0, 1.0, 0.01) var dof_blur_amount: float = 0.12

var _shake_tween: Tween

@onready var _camera: Camera3D = %Camera


func _ready() -> void:
	_apply_camera_pose()
	_apply_depth_of_field()
	snap_to_target()


func _physics_process(delta: float) -> void:
	if target == null:
		return
	var goal: Vector3 = target.global_position + target_offset
	if follow_smoothing <= 0.0:
		global_position = goal
	else:
		# Smoothing independen frame-rate.
		global_position = global_position.lerp(goal, 1.0 - exp(-follow_smoothing * delta))


## Memindahkan rig langsung ke target tanpa smoothing (dipakai saat spawn/teleport).
func snap_to_target() -> void:
	if target != null:
		global_position = target.global_position + target_offset


## Getaran yang mereda sendiri; `strength` dalam unit.
func shake(strength: float, seconds: float) -> void:
	if _shake_tween != null:
		_shake_tween.kill()
	_shake_tween = create_tween()
	_shake_tween.tween_method(func(remaining: float) -> void:
		_camera.h_offset = randf_range(-strength, strength) * remaining
		_camera.v_offset = randf_range(-strength, strength) * remaining,
		1.0, 0.0, seconds)


func _apply_camera_pose() -> void:
	var pitch: float = deg_to_rad(tilt_degrees)
	_camera.position = Vector3(0.0, sin(pitch) * distance, cos(pitch) * distance)
	_camera.rotation = Vector3(-pitch, 0.0, 0.0)
	_camera.fov = fov_degrees


func _apply_depth_of_field() -> void:
	var attributes: CameraAttributesPractical = _camera.attributes as CameraAttributesPractical
	if attributes == null:
		attributes = CameraAttributesPractical.new()
		_camera.attributes = attributes
	attributes.dof_blur_near_enabled = true
	attributes.dof_blur_near_distance = maxf(0.1, distance - dof_near_margin)
	attributes.dof_blur_near_transition = dof_near_transition
	attributes.dof_blur_far_enabled = true
	attributes.dof_blur_far_distance = distance + dof_far_margin
	attributes.dof_blur_far_transition = dof_far_transition
	attributes.dof_blur_amount = dof_blur_amount
