class_name RallyTrigger
extends StoryTrigger
## Pemicu adegan yang terjadi agak jauh dari pintu masuk peta: begitu pemain masuk area, ia berlari
## sendiri lewat `path` ke tempat kejadian, lalu dialognya dimulai. Dengan begitu adegannya tidak
## bisa terlewat walau pemain mengambil jalan lain.

## Titik-titik di dunia yang dilewati, urut sampai tempat dialognya dimulai. Jalurnya harus kosong
## karena larinya tidak memeriksa tabrakan.
@export var path: PackedVector3Array = PackedVector3Array()
@export_range(1.0, 12.0, 0.1) var run_speed: float = 6.5

var _is_rallying: bool = false


func _trigger() -> void:
	if _is_rallying or not GameState.can_trigger_dialogue(dialogue_id):
		return
	var player: PlayerController3D = _find_player()
	if player == null:
		return
	_is_rallying = true
	player.is_controllable = false
	for point: Vector3 in path:
		await player.run_to(point, run_speed)
	super()
	player.is_controllable = true
	_is_rallying = false


func _find_player() -> PlayerController3D:
	for body: Node3D in get_overlapping_bodies():
		if body is PlayerController3D:
			return body
	return null
