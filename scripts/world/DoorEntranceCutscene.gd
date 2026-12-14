class_name DoorEntranceCutscene
extends FieldCutscene
## Pemeran keluar dari sebuah bangunan: pintunya berayun terbuka dulu, ia melangkah lewat ambang
## pintu ke tempatnya berdiri, lalu pintunya menutup lagi. Kamera bergeser supaya pintunya terlihat.
##
## `enter_node_id` milik `actor` harus kosong, supaya ia tidak muncul sendiri sebelum pintunya dibuka.

@export var actor: DialogueActor
## Engsel pintu; diputar di sumbu Y. Positif = daun pintu yang engselnya di kiri membuka ke dalam.
@export var door_hinge: Node3D
@export_range(-180.0, 180.0, 1.0, "suffix:°") var open_degrees: float = 82.0
@export_range(0.05, 3.0, 0.05, "suffix:s") var door_seconds: float = 0.6
## Titik di dalam bangunan, lalu titik di luar ambang pintu.
@export var inside: Marker3D
@export var doorstep: Marker3D
@export_range(0.5, 10.0, 0.1) var walk_speed: float = 2.4

@export_group("Kamera")
## Kosong = kamera tidak bergeser.
@export var camera_rig: FieldCameraRig
## Seberapa jauh kamera bergeser dari pemain ke pintu; 1 = tepat di pintu.
@export_range(0.0, 1.0, 0.05) var camera_shift: float = 0.5
@export_range(0.0, 3.0, 0.05, "suffix:s") var camera_seconds: float = 0.7


func _play() -> void:
	var base_offset: Vector3 = Vector3.ZERO
	var base_focus: float = 0.0
	if camera_rig != null:
		base_offset = camera_rig.target_offset
		base_focus = camera_rig.dof_far_margin
		var gap: Vector3 = doorstep.global_position - camera_rig.target.global_position
		gap.y = 0.0
		var shift: Vector3 = gap * camera_shift
		await _move_camera(base_offset + shift, base_focus + gap.length() * camera_shift).finished
	actor.appear_at(inside.global_position)
	await _turn_door(open_degrees).finished
	await actor.run_to(doorstep.global_position, walk_speed)
	_turn_door(0.0)
	if camera_rig != null:
		_move_camera(base_offset, base_focus)
	await actor.run_to(actor.get_stage_position(), walk_speed)


func _turn_door(degrees: float) -> Tween:
	var tween: Tween = create_tween().set_trans(Tween.TRANS_SINE)
	tween.tween_property(door_hinge, "rotation:y", deg_to_rad(degrees), door_seconds)
	return tween


func _move_camera(offset: Vector3, focus: float) -> Tween:
	var tween: Tween = create_tween().set_parallel().set_trans(Tween.TRANS_SINE)
	tween.tween_property(camera_rig, "target_offset", offset, camera_seconds)
	tween.tween_property(camera_rig, "dof_far_margin", focus, camera_seconds)
	return tween
