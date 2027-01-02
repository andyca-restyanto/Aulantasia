class_name PatrolPath
extends RefCounted
## Mencarikan jalan untuk patroli di antara dua titik tanpa menembus bangunan, benda, atau warga. Lurus bila bisa;
## kalau terhalang, A* di atas petak yang diperiksa lewat fisika.

const CELL: float = 0.45
const BODY_RADIUS: float = 0.22
const BODY_HEIGHT: float = 0.42
## Jarak antar titik yang diperiksa sepanjang garis lurus.
const SAMPLE: float = 0.2
## Beda tinggi lantai terbesar untuk satu langkah (tangga dan tanjakan).
const MAX_STEP: float = 0.35
const MAX_CELLS: int = 900
const NEIGHBOURS: Array[Vector2i] = [
	Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN,
	Vector2i(-1, -1), Vector2i(1, -1), Vector2i(-1, 1), Vector2i(1, 1),
]

var _space: PhysicsDirectSpaceState3D
var _ignored: Array[RID] = []
var _body: PhysicsShapeQueryParameters3D = PhysicsShapeQueryParameters3D.new()
var _shape: SphereShape3D = SphereShape3D.new()


## `ignored`: badan yang tidak dianggap penghalang (patroli itu sendiri dan pemain).
func _init(space: PhysicsDirectSpaceState3D, ignored: Array[RID]) -> void:
	_space = space
	_ignored = ignored
	_shape.radius = BODY_RADIUS
	_body.shape = _shape
	_body.collision_mask = PartyStage.SOLID_MASK
	_body.exclude = ignored


## Titik-titik dari `from` sampai `to`, tanpa `from`. Kosong bila tidak ada jalan yang lebih pendek dari `longest`.
func find(from: Vector3, to: Vector3, longest: float = INF) -> Array[Vector3]:
	var start: Vector3 = _find_ground(from)
	if start == Vector3.INF:
		start = from
	if is_clear(start, to):
		return [to]
	var places: Dictionary[Vector2i, Vector3] = {Vector2i.ZERO: start}
	var costs: Dictionary[Vector2i, float] = {Vector2i.ZERO: 0.0}
	var parents: Dictionary[Vector2i, Vector2i] = {}
	var closed: Dictionary[Vector2i, bool] = {}
	# (-perkiraan total, x, y), terurut naik, jadi yang terbaik selalu paling belakang.
	var open: Array[Vector3] = [Vector3.ZERO]
	while not open.is_empty() and closed.size() < MAX_CELLS:
		var best: Vector3 = open.pop_back()
		var here: Vector2i = Vector2i(roundi(best.y), roundi(best.z))
		if closed.has(here):
			continue
		closed[here] = true
		if places[here].distance_to(to) < CELL * 1.5 and is_clear(places[here], to):
			return _trace(here, places, parents, to)
		for step: Vector2i in NEIGHBOURS:
			var next: Vector2i = here + step
			var cost: float = costs[here] + step.length() * CELL
			if closed.has(next) or (costs.has(next) and costs[next] <= cost):
				continue
			if not places.has(next):
				var ground: Vector3 = _find_ground(
					Vector3(start.x + next.x * CELL, places[here].y, start.z + next.y * CELL))
				if ground == Vector3.INF or not _is_free(ground):
					closed[next] = true
					continue
				places[next] = ground
			var total: float = cost + places[next].distance_to(to)
			if total > longest or not _is_free(places[here].lerp(places[next], 0.5)):
				continue
			costs[next] = cost
			parents[next] = here
			var entry: Vector3 = Vector3(-total, next.x, next.y)
			open.insert(open.bsearch(entry), entry)
	return []


## Garis lurusnya tidak menyentuh benda dan lantainya rata.
func is_clear(from: Vector3, to: Vector3) -> bool:
	if absf(from.y - to.y) > 0.1:
		return false
	var count: int = maxi(1, ceili(from.distance_to(to) / SAMPLE))
	for index: int in range(1, count + 1):
		var place: Vector3 = from.lerp(to, float(index) / count)
		var ground: Vector3 = _find_ground(place)
		if ground == Vector3.INF or absf(ground.y - place.y) > 0.1 or not _is_free(place):
			return false
	return true


## Membuang titik yang bisa dilewati lurus.
func _trace(
		last: Vector2i, places: Dictionary[Vector2i, Vector3], parents: Dictionary[Vector2i, Vector2i],
		to: Vector3) -> Array[Vector3]:
	var points: Array[Vector3] = [places[last], to]
	while parents.has(last):
		last = parents[last]
		points.push_front(places[last])
	var route: Array[Vector3] = []
	var from: int = 0
	while from < points.size() - 1:
		var next: int = points.size() - 1
		while next > from + 1 and not is_clear(points[from], points[next]):
			next -= 1
		route.append(points[next])
		from = next
	return route


func _find_ground(place: Vector3) -> Vector3:
	var lift: Vector3 = Vector3.UP * MAX_STEP
	var hit: Dictionary = _space.intersect_ray(PhysicsRayQueryParameters3D.create(
		place + lift, place - lift, PartyStage.SOLID_MASK, _ignored))
	return Vector3.INF if hit.is_empty() else hit["position"]


func _is_free(place: Vector3) -> bool:
	_body.transform.origin = place + Vector3.UP * BODY_HEIGHT
	return _space.intersect_shape(_body, 1).is_empty()
