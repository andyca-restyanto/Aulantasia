class_name WalkInCutscene
extends FieldCutscene
## Serombongan pemeran berjalan masuk lewat titik-titik jalannya sampai tempat berdirinya masing-masing,
## mis. penjaga yang masuk dari pintu lalu mengepung. Selesai setelah semuanya sampai.
##
## `enter_node_id` tiap pemeran harus kosong, supaya ia tidak muncul sendiri sebelum adegannya.

@export var actors: Array[DialogueActor] = []
## Jalan tiap pemeran, urutannya sama dengan `actors`: node yang anaknya Marker3D, dari titik masuk
## sampai titik terakhir sebelum tempat berdirinya.
@export var routes: Array[Node3D] = []
@export_range(0.5, 10.0, 0.1, "suffix:m/s") var walk_speed: float = 2.4
## Jeda antara satu pemeran dan berikutnya di pintu masuk.
@export_range(0.0, 3.0, 0.05, "suffix:s") var interval: float = 0.4
## Bila diisi, pemeran melangkah keluar dari posisi pemain, seperti anggota party lain di awal dialog.
@export var player: PlayerController3D

var _walking_count: int = 0


func _play() -> void:
	if actors.size() != routes.size():
		push_warning("WalkInCutscene '%s': jumlah actors dan routes berbeda." % cutscene_id)
	_walking_count = mini(actors.size(), routes.size())
	for index: int in _walking_count:
		_walk_in(actors[index], routes[index], index * interval)
	while _walking_count > 0:
		await get_tree().process_frame


func _walk_in(actor: DialogueActor, route: Node3D, delay: float) -> void:
	if delay > 0.0:
		await _wait(delay)
	var points: Array[Vector3] = []
	for marker: Node in route.get_children():
		points.append((marker as Node3D).global_position)
	if player != null:
		points.push_front(player.global_position)
	if not points.is_empty():
		actor.appear_at(points.pop_front())
	for point: Vector3 in points:
		await actor.run_to(point, walk_speed)
	await actor.run_to(actor.get_stage_position(), walk_speed)
	_walking_count -= 1
