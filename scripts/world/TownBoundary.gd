@tool
class_name TownBoundary
extends Node3D
## Tepi kota yang terlihat tertutup: deretan `piece` (pagar, tembok, semak) di sepanjang garis
## `points`, deretan pohon di luarnya, dan tabrakan yang menyambung tanpa celah.
##
## Titiknya dilalui berurutan searah jarum jam dilihat dari atas, jadi sisi kiri garis adalah luar
## kota. Pakai satu node untuk tiap bagian, dan sisakan celah di pintu keluar. Semua digambar dengan
## MultiMesh, jadi pagar panjang tetap ringan.

const WALL_THICKNESS: float = 0.3
const WALL_HEIGHT: float = 3.0

## Titik garis di peta (X, Z).
@export var points: PackedVector2Array = PackedVector2Array():
	set(value):
		points = value
		_request_rebuild()
## Potongan yang memanjang di sumbu X, mis. `Fence.tscn`.
@export var piece: PackedScene:
	set(value):
		piece = value
		_request_rebuild()
@export_range(0.5, 10.0, 0.1) var piece_length: float = 2.0:
	set(value):
		piece_length = value
		_request_rebuild()
## Geser potongan ke luar garis (tabrakan tetap di garis). Untuk potongan tebal yang menjorok ke
## dalam, mis. `CaveRock.tscn` (sekitar 2 unit), supaya pemain tidak tampak masuk ke dalamnya.
@export_range(0.0, 5.0, 0.1) var piece_offset: float = 0.0:
	set(value):
		piece_offset = value
		_request_rebuild()
## Tebal tabrakan. Isi selebar potongannya untuk sekat tebal yang berdiri di tengah ruang (mis.
## tumpukan kayu), supaya pemain tidak masuk ke dalam gambarnya.
@export_range(0.1, 5.0, 0.05) var wall_thickness: float = WALL_THICKNESS:
	set(value):
		wall_thickness = value
		_request_rebuild()
@export_group("Pohon di Luar")
@export var trees: Array[PackedScene] = []:
	set(value):
		trees = value
		_request_rebuild()
@export_range(0, 5) var tree_rows: int = 2:
	set(value):
		tree_rows = value
		_request_rebuild()
## Jarak baris pertama dari garis. Di sisi selatan beri jarak lebih agar tidak menutupi pemain.
@export_range(0.5, 10.0, 0.1) var tree_distance: float = 2.0:
	set(value):
		tree_distance = value
		_request_rebuild()
@export_range(0.5, 6.0, 0.1) var tree_spacing: float = 2.2:
	set(value):
		tree_spacing = value
		_request_rebuild()
## Pohon di titik yang ditentukan sendiri (X, Z), di luar baris di atas. Dipakai lorong dungeon yang berbelok.
@export var tree_spots: PackedVector2Array = PackedVector2Array():
	set(value):
		tree_spots = value
		_request_rebuild()

var _is_rebuild_queued: bool = false


func _ready() -> void:
	_rebuild()


func _request_rebuild() -> void:
	# Hanya di editor; saat game berjalan cukup sekali di `_ready()`.
	if not Engine.is_editor_hint() or not is_node_ready() or _is_rebuild_queued:
		return
	_is_rebuild_queued = true
	_rebuild.call_deferred()


func _rebuild() -> void:
	_is_rebuild_queued = false
	for child: Node in get_children():
		child.queue_free()
	if points.size() < 2 and tree_spots.is_empty():
		return
	# Hasilnya harus sama setiap kali peta dimuat.
	var random: RandomNumberGenerator = RandomNumberGenerator.new()
	random.seed = hash(points if tree_spots.is_empty() else tree_spots)
	var body: StaticBody3D = StaticBody3D.new()
	add_child(body)
	var pieces: Array[Transform3D] = []
	var tree_places: Array[Array] = []
	for _kind: PackedScene in trees:
		tree_places.append([])
	for index: int in maxi(points.size() - 1, 0):
		var from: Vector2 = points[index]
		var to: Vector2 = points[index + 1]
		_add_wall(body, from, to)
		_place_pieces(pieces, from, to)
		if not trees.is_empty():
			_place_trees(tree_places, from, to, random)
	if not trees.is_empty():
		for spot: Vector2 in tree_spots:
			tree_places[random.randi_range(0, trees.size() - 1)].append(_get_tree_place(spot, random))
	if piece != null:
		_add_meshes(piece, pieces)
	for index: int in trees.size():
		var places: Array[Transform3D] = []
		places.assign(tree_places[index])
		_add_meshes(trees[index], places)


func _get_basis(from: Vector2, to: Vector2) -> Basis:
	return Basis(Vector3.UP, -(to - from).angle())


func _add_wall(body: StaticBody3D, from: Vector2, to: Vector2) -> void:
	var box: BoxShape3D = BoxShape3D.new()
	# Dinding tipis dilebihkan sedikit supaya sudutnya menyambung; sekat tebal berakhir tepat di
	# ujung potongannya.
	var overlap: float = WALL_THICKNESS if is_equal_approx(wall_thickness, WALL_THICKNESS) else 0.0
	box.size = Vector3(from.distance_to(to) + overlap, WALL_HEIGHT, wall_thickness)
	var shape: CollisionShape3D = CollisionShape3D.new()
	shape.shape = box
	var middle: Vector2 = (from + to) * 0.5
	shape.transform = Transform3D(
		_get_basis(from, to), Vector3(middle.x, WALL_HEIGHT * 0.5, middle.y))
	body.add_child(shape)


## Panjang tiap potongan disesuaikan sedikit supaya pas memenuhi garisnya.
func _place_pieces(places: Array[Transform3D], from: Vector2, to: Vector2) -> void:
	var count: int = maxi(1, roundi(from.distance_to(to) / piece_length))
	var stretch: float = from.distance_to(to) / (count * piece_length)
	var turn: Basis = _get_basis(from, to) * Basis.from_scale(Vector3(stretch, 1.0, 1.0))
	var outward: Vector2 = (to - from).normalized().orthogonal() * piece_offset
	for index: int in count:
		var place: Vector2 = from.lerp(to, (index + 0.5) / count) + outward
		places.append(Transform3D(turn, Vector3(place.x, 0.0, place.y)))


func _place_trees(
		places: Array[Array], from: Vector2, to: Vector2, random: RandomNumberGenerator) -> void:
	var outward: Vector2 = (to - from).normalized().orthogonal()
	var count: int = maxi(1, roundi(from.distance_to(to) / tree_spacing))
	for row: int in tree_rows:
		for index: int in count:
			# Baris genap dan ganjil berselang-seling supaya celahnya tertutup.
			var along: float = (index + (0.25 if row % 2 == 0 else 0.75)) / count
			var place: Vector2 = from.lerp(to, along) + outward * (
				tree_distance + row * tree_spacing * 0.8)
			place += Vector2(random.randf_range(-0.3, 0.3), random.randf_range(-0.3, 0.3))
			var tree: Transform3D = _get_tree_place(place, random)
			places[random.randi_range(0, places.size() - 1)].append(tree)


func _get_tree_place(place: Vector2, random: RandomNumberGenerator) -> Transform3D:
	var turn: Basis = Basis(Vector3.UP, random.randf_range(0.0, TAU)).scaled(
		Vector3.ONE * random.randf_range(0.85, 1.2))
	return Transform3D(turn, Vector3(place.x, 0.0, place.y))


## Satu MultiMesh untuk tiap bagian benda, mis. batang dan daun.
func _add_meshes(scene: PackedScene, places: Array[Transform3D]) -> void:
	if places.is_empty():
		return
	var source: Node = scene.instantiate()
	for part: Node in source.find_children("*", "MeshInstance3D", true, false):
		var model: MeshInstance3D = part as MeshInstance3D
		var offset: Transform3D = _get_local_transform(model, source)
		var multimesh: MultiMesh = MultiMesh.new()
		multimesh.transform_format = MultiMesh.TRANSFORM_3D
		multimesh.mesh = _get_dressed_mesh(model)
		multimesh.instance_count = places.size()
		for index: int in places.size():
			multimesh.set_instance_transform(index, places[index] * offset)
		var instance: MultiMeshInstance3D = MultiMeshInstance3D.new()
		instance.multimesh = multimesh
		instance.material_override = model.material_override
		instance.cast_shadow = model.cast_shadow
		add_child(instance)
	source.free()


## MultiMesh tidak mengenal `surface_material_override`, jadi bahannya dipasang di salinan mesh-nya.
func _get_dressed_mesh(model: MeshInstance3D) -> Mesh:
	var mesh: Mesh = model.mesh
	for surface: int in model.get_surface_override_material_count():
		var material: Material = model.get_surface_override_material(surface)
		if material == null:
			continue
		if mesh == model.mesh:
			mesh = model.mesh.duplicate()
		mesh.surface_set_material(surface, material)
	return mesh


func _get_local_transform(model: Node3D, root: Node) -> Transform3D:
	var result: Transform3D = Transform3D.IDENTITY
	var node: Node = model
	while node != root:
		if node is Node3D:
			result = (node as Node3D).transform * result
		node = node.get_parent()
	return result
