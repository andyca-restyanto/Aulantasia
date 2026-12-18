class_name SafeReturn
## Mencari tempat berdiri yang aman saat pemain kembali dari pertarungan. Bila posisi lamanya terlalu
## dekat dengan pintu keluar peta, ia digeser sedikit ke titik kosong terdekat supaya tidak langsung
## keluar dari peta begitu bergerak.

## Jarak minimal dari tepi area `MapExit`.
const EXIT_DISTANCE: float = 1.5
const SEARCH_STEP: float = 0.5
const SEARCH_RINGS: int = 8
const SEARCH_DIRECTIONS: int = 16
## Titik yang diperiksa diangkat sedikit agar lantai tidak terhitung sebagai penghalang.
const FLOOR_CLEARANCE: float = 0.1


static func is_near_exit(player: PlayerController3D) -> bool:
	return not _is_clear_of_exits(player.global_position, _find_exits(player))


## Titik aman terdekat yang bisa dicapai lurus dari posisi sekarang, atau posisi sekarang bila tidak
## ada. Panggil setelah tabrakan peta siap, minimal satu langkah fisika setelah peta dimuat.
static func find_position(player: PlayerController3D) -> Vector3:
	var exits: Array[MapExit] = _find_exits(player)
	var origin: Vector3 = player.global_position
	if _is_clear_of_exits(origin, exits):
		return origin
	var start: Transform3D = player.global_transform.translated(Vector3.UP * FLOOR_CLEARANCE)
	for ring: int in range(1, SEARCH_RINGS + 1):
		for index: int in SEARCH_DIRECTIONS:
			var direction: Vector2 = Vector2.from_angle(TAU * index / SEARCH_DIRECTIONS)
			var motion: Vector3 = Vector3(direction.x, 0.0, direction.y) * SEARCH_STEP * ring
			if _is_clear_of_exits(origin + motion, exits) and not player.test_move(start, motion):
				return origin + motion
	return origin


static func _find_exits(player: PlayerController3D) -> Array[MapExit]:
	var exits: Array[MapExit] = []
	exits.assign(player.get_tree().current_scene.find_children("*", "MapExit", true, false))
	return exits


static func _is_clear_of_exits(point: Vector3, exits: Array[MapExit]) -> bool:
	for map_exit: MapExit in exits:
		for node: Node in map_exit.find_children("*", "CollisionShape3D", true, false):
			var collision: CollisionShape3D = node
			var box: BoxShape3D = collision.shape as BoxShape3D
			if box != null and _get_distance(point, collision, box) < EXIT_DISTANCE:
				return false
	return true


## Jarak mendatar dari `point` ke tepi kotak; 0 bila di dalamnya.
static func _get_distance(point: Vector3, collision: CollisionShape3D, box: BoxShape3D) -> float:
	var local: Vector3 = collision.global_transform.affine_inverse() * point
	var outside: Vector2 = Vector2(
		maxf(absf(local.x) - box.size.x * 0.5, 0.0), maxf(absf(local.z) - box.size.z * 0.5, 0.0))
	return outside.length()
