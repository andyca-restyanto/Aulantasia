class_name CameraZone
extends Area3D
## Selama pemain di area ini kamera mundur, supaya benda besar (kapal, menara) terlihat utuh.

@export var camera_rig: FieldCameraRig
@export_range(4.0, 60.0, 0.5) var distance: float = 18.0
@export var target_offset: Vector3 = Vector3(0.0, 1.5, 0.0)
## Tambahan jarak tajam ke belakang, untuk benda besar yang jauh di belakang pemain.
@export_range(0.0, 40.0, 0.5) var extra_focus: float = 0.0
@export_range(0.0, 5.0, 0.1, "suffix:s") var blend_seconds: float = 1.2

var _tween: Tween

@onready var _base_distance: float = camera_rig.distance
@onready var _base_offset: Vector3 = camera_rig.target_offset
@onready var _base_focus: float = camera_rig.dof_far_margin


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func _blend_to(new_distance: float, new_offset: Vector3, new_focus: float) -> void:
	if _tween != null:
		_tween.kill()
	_tween = create_tween().set_parallel().set_trans(Tween.TRANS_SINE)
	_tween.tween_property(camera_rig, "distance", new_distance, blend_seconds)
	_tween.tween_property(camera_rig, "target_offset", new_offset, blend_seconds)
	_tween.tween_property(camera_rig, "dof_far_margin", new_focus, blend_seconds)


func _on_body_entered(body: Node3D) -> void:
	if body is PlayerController3D:
		_blend_to(distance, target_offset, _base_focus + extra_focus)


func _on_body_exited(body: Node3D) -> void:
	# Juga dipancarkan saat peta dilepas, ketika tween tidak bisa dibuat lagi.
	if body is PlayerController3D and is_inside_tree():
		_blend_to(_base_distance, _base_offset, _base_focus)
