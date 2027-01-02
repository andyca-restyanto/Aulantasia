class_name CellReleaseCutscene
extends FieldCutscene
## Pintu sel berdaun dua berayun terbuka ke luar, lalu tahanannya melangkah keluar dan berdiri di depan sel
## sampai dialognya selesai. Pintunya tetap terbuka setelah `opened_flag` menyala.
##
## `actor` memakai `starts_on_stage` dengan titik di dalam sel, supaya ia sudah terlihat sebelum pintunya dibuka.

const CLEARANCE: float = 0.8

@export var actor: DialogueActor
## Daun pintu; titik nolnya di engsel. Yang kiri berayun ke arah negatif, yang kanan ke arah positif.
@export var left_door: Node3D
@export var right_door: Node3D
@export_range(0.0, 180.0, 1.0, "suffix:°") var open_degrees: float = 100.0
@export_range(0.05, 3.0, 0.05, "suffix:s") var door_seconds: float = 0.9
@export_range(0.5, 10.0, 0.1) var walk_speed: float = 1.4
## Titik berdiri di luar sel, relatif terhadap pemeran; yang pertama kosong dari tokoh lain dipakai.
@export var spots: Array[Vector3] = [Vector3(0.0, 0.0, 1.5)]
## Flag yang dinyalakan dialognya setelah adegan ini.
@export var opened_flag: String = ""
@export var sound_id: String = ""


func _ready() -> void:
	super()
	if GameState.get_flag(opened_flag):
		left_door.rotation.y = -deg_to_rad(open_degrees)
		right_door.rotation.y = deg_to_rad(open_degrees)


func _play() -> void:
	if not sound_id.is_empty():
		AudioManager.play_sfx(sound_id)
	var tween: Tween = create_tween().set_parallel().set_trans(Tween.TRANS_SINE)
	tween.tween_property(left_door, "rotation:y", -deg_to_rad(open_degrees), door_seconds)
	tween.tween_property(right_door, "rotation:y", deg_to_rad(open_degrees), door_seconds)
	await tween.finished
	var start: Vector3 = actor.get_stage_position()
	# Lurus dulu melewati ambang pintu, baru ke tempat berdirinya.
	await actor.run_to(start + Vector3(0.0, 0.0, spots[0].z), walk_speed)
	var spot: Vector3 = start + _find_free_spot(start)
	if not actor.global_position.is_equal_approx(spot):
		await actor.run_to(spot, walk_speed)


func _find_free_spot(start: Vector3) -> Vector3:
	for spot: Vector3 in spots:
		if not get_tree().get_nodes_in_group(PartyStage.CAST_GROUP).any(func(member: Node) -> bool:
				var other: Node3D = member as Node3D
				return (
					other != null and other != actor and other.is_visible_in_tree()
					and other.global_position.distance_to(start + spot) < CLEARANCE)):
			return spot
	return spots[0]
