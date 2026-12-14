extends SceneTree
## Menata rumpun rumput dan ladang gandum Vaelen ke `assets/meshes/vaelen_{grass,wheat}.res`,
## dipakai VaelenPlains.tscn.
##
##     godot --path . -s tools/build_vaelen_grass.gd
##
## Jangan memakai --headless: isi MultiMesh tidak ikut tersimpan. Jalankan lagi setelah memindahkan
## bangunan, jalan, atau benda di Vaelen, supaya rumputnya tidak menembus benda itu.

const SCENE: String = "res://scenes/world/chapter2/VaelenPlains.tscn"
const OUTPUT: String = "res://assets/meshes/vaelen_%s.res"
const MATERIAL: String = "res://assets/textures/mat_%s_clump.tres"
const GRASS_SIZE: Vector2 = Vector2(0.625, 0.47)
const GRASS_AREA: Rect2 = Rect2(-27.6, -14.6, 55.2, 30.2)
const GRASS_COUNT: int = 330
## Jarak terdekat antar rumpun; lebih lebar dari rumpunnya, jadi tidak pernah bertumpuk.
const GRASS_SPACING: float = 0.85
## Jarak rumpun dari tepi jalan, benda, dan pintu.
const CLEARANCE: float = 0.42
const DOOR_CLEARANCE: float = 1.1
const WHEAT_SIZE: Vector2 = Vector2(0.75, 0.94)
## Di dalam pagar ladang (X 12.4 sampai 28.3, Z 5 sampai 16.3).
const WHEAT_AREA: Rect2 = Rect2(13.25, 5.95, 14.4, 9.5)
const WHEAT_STEP: Vector2 = Vector2(0.48, 0.56)
const WHEAT_FIELD: Rect2 = Rect2(12.0, 4.6, 17.0, 12.0)

var _random: RandomNumberGenerator = RandomNumberGenerator.new()
var _blocked: Array[Rect2] = []


func _initialize() -> void:
	_random.seed = 20
	var scene: Node3D = (load(SCENE) as PackedScene).instantiate()
	_blocked.append(WHEAT_FIELD)
	_collect_blocked(scene, Transform3D.IDENTITY, false)
	scene.free()
	_save("grass", GRASS_SIZE, _scatter_grass())
	_save("wheat", WHEAT_SIZE, _plant_wheat())
	quit()


## Mengumpulkan bidang jalan, kotak tabrakan benda, dan pintu. Scene tidak dimasukkan ke pohon, jadi
## posisinya dihitung sendiri.
func _collect_blocked(node: Node, parent: Transform3D, is_prop: bool) -> void:
	var here: Transform3D = parent
	if node is Node3D:
		here = parent * (node as Node3D).transform
	if node is MeshInstance3D and (node as MeshInstance3D).mesh is PlaneMesh and node.get_parent().name == &"Ground":
		_block((node as MeshInstance3D).mesh.get_aabb(), here, CLEARANCE)
	elif node is CollisionShape3D and is_prop:
		_block((node as CollisionShape3D).shape.get_debug_mesh().get_aabb(), here, CLEARANCE)
	elif node.scene_file_path.ends_with("DoorPortal3D.tscn"):
		_block(AABB(Vector3(-0.5, 0.0, -0.5), Vector3.ONE), here, DOOR_CLEARANCE)
	for child: Node in node.get_children():
		_collect_blocked(child, here, is_prop or node.name == &"Props")


func _block(box: AABB, place: Transform3D, margin: float) -> void:
	var area: AABB = place * box
	_blocked.append(
		Rect2(area.position.x, area.position.z, area.size.x, area.size.z).grow(margin))


func _scatter_grass() -> Array[Transform3D]:
	var noise: FastNoiseLite = FastNoiseLite.new()
	noise.seed = 5
	noise.frequency = 0.11
	var spots: Array[Vector2] = []
	var tries: int = 0
	while spots.size() < GRASS_COUNT and tries < 60000:
		tries += 1
		var spot: Vector2 = GRASS_AREA.position + Vector2(
			_random.randf() * GRASS_AREA.size.x, _random.randf() * GRASS_AREA.size.y)
		# Rumpun berkumpul di beberapa tempat, bukan merata seperti titik-titik.
		if noise.get_noise_2dv(spot) < _random.randf_range(-0.25, 0.35):
			continue
		if _blocked.any(func(area: Rect2) -> bool: return area.has_point(spot)):
			continue
		if spots.any(func(other: Vector2) -> bool: return other.distance_to(spot) < GRASS_SPACING):
			continue
		spots.append(spot)
	var places: Array[Transform3D] = []
	for spot: Vector2 in spots:
		places.append(_place(spot, _random.randf_range(0.85, 1.15), 0.14))
	return places


## Baris-baris sejajar seperti ladang yang ditanam; tiap baris digeser setengah langkah.
func _plant_wheat() -> Array[Transform3D]:
	var places: Array[Transform3D] = []
	var rows: int = floori(WHEAT_AREA.size.y / WHEAT_STEP.y) + 1
	var columns: int = floori(WHEAT_AREA.size.x / WHEAT_STEP.x) + 1
	for row: int in rows:
		for column: int in columns:
			var shift: float = WHEAT_STEP.x * 0.5 if row % 2 == 1 else 0.0
			# Rumpun bersebelahan berbeda kedalaman supaya bidangnya tidak berkedip.
			var depth: float = 0.05 if column % 2 == 1 else -0.05
			var spot: Vector2 = WHEAT_AREA.position + Vector2(
				column * WHEAT_STEP.x + shift + _random.randf_range(-0.04, 0.04),
				row * WHEAT_STEP.y + depth)
			places.append(_place(spot, _random.randf_range(0.92, 1.08), 0.0))
	return places


func _place(spot: Vector2, size: float, turn: float) -> Transform3D:
	var basis: Basis = Basis(Vector3.UP, _random.randf_range(-turn, turn)).scaled(Vector3.ONE * size)
	return Transform3D(basis, Vector3(spot.x, 0.0, spot.y))


func _save(key: String, size: Vector2, places: Array[Transform3D]) -> void:
	# Urutannya diacak supaya bentuk rumpun (menurut nomor) tidak berpola.
	for index: int in range(places.size() - 1, 0, -1):
		var other: int = _random.randi_range(0, index)
		var swap: Transform3D = places[index]
		places[index] = places[other]
		places[other] = swap
	var quad: QuadMesh = QuadMesh.new()
	quad.size = size
	quad.center_offset = Vector3(0.0, size.y * 0.5 - 0.015, 0.0)
	quad.material = load(MATERIAL % key)
	var multimesh: MultiMesh = MultiMesh.new()
	multimesh.transform_format = MultiMesh.TRANSFORM_3D
	multimesh.mesh = quad
	multimesh.instance_count = places.size()
	for index: int in places.size():
		multimesh.set_instance_transform(index, places[index])
	var error: Error = ResourceSaver.save(multimesh, OUTPUT % key)
	print("%s: %d rumpun, %s" % [key, places.size(), error_string(error)])
