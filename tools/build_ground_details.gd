extends SceneTree
## Menata detail tanah kecil kota Chapter 2 ke `assets/meshes/{kota}_ground_{bagian}.res`:
## rumput bervolume dan batu di sepanjang tepi jalan, serta gundukan tanah di kaki bangunan dan
## pagar. Dipakai node `Ground/Edge*` di scene kotanya.
##
##     godot --path . -s tools/build_ground_details.gd
##
## Jangan memakai --headless: isi MultiMesh tidak ikut tersimpan. Jalankan lagi setelah memindahkan
## bangunan, jalan, atau benda di kota itu. Semua benda di sini tanpa tabrakan, jadi yang berada di
## tempat berjalan dibuat lebih rendah dari mata kaki.

const TOWNS: Dictionary[String, String] = {
	"vaelen": "res://scenes/world/chapter2/VaelenPlains.tscn",
	"misstown": "res://scenes/world/chapter2/MisstownPort.tscn",
}
const OUTPUT: String = "res://assets/meshes/%s_ground_%s.res"
const GRASS_MATERIAL: String = "res://assets/textures/mat_grass_clump.tres"
const STONE_MATERIAL: String = "res://assets/textures/mat_pebble.tres"
const MOUND_MATERIAL: String = "res://assets/textures/mat_mound_grass.tres"
## Material tanah -> jenisnya. Petak dengan material lain (air, dermaga) dianggap bukan tanah.
const KINDS: Dictionary[String, String] = {
	"mat_grass": "grass", "mat_patch_grass": "grass", "mat_patch_grass_dark": "grass",
	"mat_patch_dirt": "dirt", "mat_cobble": "cobble", "mat_patch_cobble": "cobble",
}

## Jarak antar titik di sepanjang tepi petak, dan lebar sebarannya ke kedua sisi.
const EDGE_STEP: float = 0.3
const GRASS_CHANCE: float = 0.62
const GRASS_SPREAD: float = 0.3
const GRASS_SIZE: Vector2 = Vector2(0.46, 0.34)
const GRASS_SPACING: float = 0.26
const STONE_CHANCE: float = 0.4
const STONE_SPREAD: float = 0.4
const STONE_SPACING: float = 0.22
## Di tempat berjalan, dan di kaki benda (yang tidak bisa diinjak).
const STONE_RADIUS: Vector2 = Vector2(0.035, 0.075)
const BIG_STONE_RADIUS: Vector2 = Vector2(0.07, 0.17)
const BIG_STONE_STEP: float = 1.5
const BIG_STONE_CHANCE: float = 0.45
const MOUND_STEP: float = 1.9
const MOUND_RADIUS: Vector2 = Vector2(0.5, 0.85)
## Tinggi gundukan dibanding jari-jarinya. Skala instance-nya harus seragam: skala yang berbeda tiap
## sumbu merusak normalnya di MultiMesh, sehingga lerengnya tampak gelap dan curam.
const MOUND_HEIGHT: float = 0.14
## Benda yang lebih kecil dari ini (tiang lampu) tidak diberi batu dan gundukan di kakinya.
const ANCHOR_SIZE: float = 0.6
const DOOR_CLEARANCE: float = 1.0
const PROP_CLEARANCE: float = 0.06

var _random: RandomNumberGenerator = RandomNumberGenerator.new()
## Petak tanah dari yang terbawah: `area` (Rect2), `kind`, `height`, `is_base`.
var _patches: Array[Dictionary] = []
var _props: Array[Rect2] = []
## Benda yang selalu ada di tempatnya, jadi kakinya boleh diberi batu dan gundukan.
var _anchors: Array[Rect2] = []
var _doors: Array[Rect2] = []


func _initialize() -> void:
	for town: String in TOWNS:
		_random.seed = hash(town)
		_patches.clear()
		_props.clear()
		_anchors.clear()
		_doors.clear()
		var scene: Node3D = (load(TOWNS[town]) as PackedScene).instantiate()
		_collect(scene, Transform3D.IDENTITY, false, true)
		scene.free()
		_patches.sort_custom(
			func(a: Dictionary, b: Dictionary) -> bool: return a["height"] < b["height"])
		_save(town, "grass", _build_grass_mesh(), _scatter_grass())
		_save(town, "stones", _build_stone_mesh(), _scatter_stones())
		_save(town, "mounds", _build_mound_mesh(), _scatter_mounds())
	quit()


# --- Membaca scene ---

## Scene tidak dimasukkan ke pohon, jadi posisinya dihitung sendiri.
func _collect(node: Node, parent: Transform3D, is_prop: bool, is_fixed: bool) -> void:
	var here: Transform3D = parent
	if node is Node3D:
		here = parent * (node as Node3D).transform
	# Benda yang baru muncul lewat flag, dan kuda yang berjalan, akan meninggalkan batunya.
	if "roam_radius" in node or (
			"required_flag" in node and not str(node.get("required_flag")).is_empty()):
		is_fixed = false
	if node is MeshInstance3D and node.get_parent().name == &"Ground":
		_add_patch(node as MeshInstance3D, here)
	elif node is CollisionShape3D and is_prop:
		var box: AABB = here * (node as CollisionShape3D).shape.get_debug_mesh().get_aabb()
		# Hanya yang berdiri di tanah, bukan atap atau dahan.
		if box.position.y < 0.3:
			var area: Rect2 = _to_rect(box)
			_props.append(area)
			if is_fixed and maxf(area.size.x, area.size.y) >= ANCHOR_SIZE:
				_anchors.append(area)
	elif node.scene_file_path.ends_with("DoorPortal3D.tscn"):
		_doors.append(_to_rect(here * AABB(Vector3(-0.5, 0.0, -0.5), Vector3.ONE)).grow(
			DOOR_CLEARANCE))
	for child: Node in node.get_children():
		_collect(child, here, is_prop or node.name == &"Props", is_fixed)


func _add_patch(instance: MeshInstance3D, place: Transform3D) -> void:
	var material: Material = instance.mesh.surface_get_material(0)
	if material == null:
		return
	var box: AABB = place * instance.mesh.get_aabb()
	_patches.append({
		"area": _to_rect(box),
		"kind": KINDS.get(material.resource_path.get_file().get_basename(), ""),
		"height": box.end.y,
		"is_base": instance.mesh is BoxMesh,
	})


func _to_rect(box: AABB) -> Rect2:
	return Rect2(box.position.x, box.position.z, box.size.x, box.size.z)


## Jenis permukaan teratas di sebuah titik; `""` = air atau di luar daratan.
func _get_kind(spot: Vector2) -> String:
	var kind: String = ""
	for patch: Dictionary in _patches:
		var area: Rect2 = patch["area"]
		if area.has_point(spot):
			kind = patch["kind"]
	return kind


func _is_blocked(spot: Vector2, margin: float) -> bool:
	return (
		_doors.any(func(area: Rect2) -> bool: return area.has_point(spot))
		or _props.any(func(area: Rect2) -> bool: return area.grow(margin).has_point(spot)))


# --- Menata ---

## Titik di sepanjang tepi semua petak jalan dan rumput, digeser acak sampai `spread` ke kedua sisi.
## Tepi yang tertutup petak sejenis (persimpangan) dilewati.
func _walk_edges(chance: float, spread: float) -> Array[Vector2]:
	var spots: Array[Vector2] = []
	for patch: Dictionary in _patches:
		if patch["is_base"] or patch["kind"] == "":
			continue
		var area: Rect2 = patch["area"]
		for spot: Vector2 in _get_outline(area, EDGE_STEP):
			var outward: Vector2 = _get_outward(area, spot)
			if _get_kind(spot + outward * 0.2) == _get_kind(spot - outward * 0.2):
				continue
			if _random.randf() < chance:
				spots.append(spot + outward * _random.randf_range(-spread, spread))
	return spots


func _get_outline(area: Rect2, step: float) -> Array[Vector2]:
	var corners: Array[Vector2] = [
		area.position, Vector2(area.end.x, area.position.y),
		area.end, Vector2(area.position.x, area.end.y)]
	var spots: Array[Vector2] = []
	for index: int in corners.size():
		var from: Vector2 = corners[index]
		var to: Vector2 = corners[(index + 1) % corners.size()]
		var count: int = maxi(1, roundi(from.distance_to(to) / step))
		for part: int in count:
			spots.append(from.lerp(to, (part + _random.randf_range(0.2, 0.8)) / count))
	return spots


func _get_outward(area: Rect2, spot: Vector2) -> Vector2:
	var offset: Vector2 = (spot - area.get_center()) / (area.size * 0.5)
	if absf(offset.x) > absf(offset.y):
		return Vector2(signf(offset.x), 0.0)
	return Vector2(0.0, signf(offset.y))


func _scatter_grass() -> Array[Transform3D]:
	var places: Array[Transform3D] = []
	var taken: Array[Vector2] = []
	for spot: Vector2 in _walk_edges(GRASS_CHANCE, GRASS_SPREAD):
		if _get_kind(spot) != "grass" or _is_blocked(spot, PROP_CLEARANCE):
			continue
		if _is_crowded(spot, taken, GRASS_SPACING):
			continue
		taken.append(spot)
		places.append(_place(spot, Vector3.ONE * _random.randf_range(0.7, 1.15), 0.5))
	return places


func _scatter_stones() -> Array[Transform3D]:
	var places: Array[Transform3D] = []
	var taken: Array[Vector2] = []
	for spot: Vector2 in _walk_edges(STONE_CHANCE, STONE_SPREAD):
		if _get_kind(spot) == "" or _is_blocked(spot, PROP_CLEARANCE):
			continue
		if not _is_crowded(spot, taken, STONE_SPACING):
			taken.append(spot)
			places.append(_place_stone(spot, STONE_RADIUS))
	for spot: Vector2 in _walk_props(BIG_STONE_STEP):
		if _random.randf() < BIG_STONE_CHANCE and not _is_crowded(spot, taken, STONE_SPACING):
			taken.append(spot)
			places.append(_place_stone(spot, BIG_STONE_RADIUS))
	return places


func _place_stone(spot: Vector2, radius: Vector2) -> Transform3D:
	var size: float = _random.randf_range(radius.x, radius.y)
	return _place(spot, Vector3(
		size * _random.randf_range(0.85, 1.3), size * _random.randf_range(0.6, 0.95), size), PI)


## Hanya di atas rumput: material gundukannya rumput, jadi menyatu dengan tanah di sekitarnya.
func _scatter_mounds() -> Array[Transform3D]:
	var places: Array[Transform3D] = []
	for spot: Vector2 in _walk_props(MOUND_STEP):
		var radius: float = _random.randf_range(MOUND_RADIUS.x, MOUND_RADIUS.y)
		var is_on_grass: bool = true
		for index: int in 8:
			var rim: Vector2 = spot + Vector2.from_angle(index * TAU / 8.0) * radius
			is_on_grass = is_on_grass and _get_kind(rim) == "grass"
		if is_on_grass:
			places.append(_place(spot, Vector3.ONE * radius, PI))
	return places


## Titik tepat di kaki bangunan, pagar, dan pohon, di luar jalur pintu dan di atas daratan.
func _walk_props(step: float) -> Array[Vector2]:
	var spots: Array[Vector2] = []
	for area: Rect2 in _anchors:
		for spot: Vector2 in _get_outline(area, step):
			var is_inside: bool = _props.any(func(other: Rect2) -> bool:
				return other != area and other.has_point(spot))
			if _get_kind(spot) != "" and not is_inside and not _doors.any(
					func(door: Rect2) -> bool: return door.has_point(spot)):
				spots.append(spot)
	return spots


func _is_crowded(spot: Vector2, taken: Array[Vector2], spacing: float) -> bool:
	return taken.any(func(other: Vector2) -> bool: return other.distance_to(spot) < spacing)


func _place(spot: Vector2, size: Vector3, turn: float) -> Transform3D:
	var basis: Basis = Basis(Vector3.UP, _random.randf_range(-turn, turn)) * Basis.from_scale(size)
	return Transform3D(basis, Vector3(spot.x, 0.0, spot.y))


# --- Bentuk ---

## Tiga bidang bersilangan, jadi rumpunnya tampak berisi dari arah mana pun.
func _build_grass_mesh() -> Mesh:
	var surface: SurfaceTool = SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	var half: float = GRASS_SIZE.x * 0.5
	var corners: Array[Vector2] = [
		Vector2(-half, GRASS_SIZE.y), Vector2(half, GRASS_SIZE.y), Vector2(half, -0.015),
		Vector2(-half, GRASS_SIZE.y), Vector2(half, -0.015), Vector2(-half, -0.015)]
	for index: int in 3:
		var along: Vector3 = Vector3.RIGHT.rotated(Vector3.UP, index * PI / 3.0)
		for corner: Vector2 in corners:
			surface.set_normal(Vector3.UP)
			surface.set_uv(Vector2(
				corner.x / GRASS_SIZE.x + 0.5, 0.0 if corner.y > 0.0 else 1.0))
			surface.add_vertex(along * corner.x + Vector3.UP * corner.y)
	surface.set_material(load(GRASS_MATERIAL))
	return surface.commit()


## Batu bersegi berjari-jari 1; sepertiga bawahnya terbenam.
func _build_stone_mesh() -> Mesh:
	var sphere: SphereMesh = SphereMesh.new()
	sphere.radius = 1.0
	sphere.height = 2.0
	sphere.radial_segments = 7
	sphere.rings = 3
	var noise: FastNoiseLite = FastNoiseLite.new()
	noise.seed = 3
	noise.frequency = 0.6
	return _build_faceted(sphere, load(STONE_MATERIAL), func(point: Vector3) -> Vector3:
		var bulge: float = 1.0 + noise.get_noise_3dv(point) * 0.45
		return point * bulge + Vector3.UP * 0.35)


## Kubah landai berjari-jari 1, pinggirnya sedikit di bawah tanah.
func _build_mound_mesh() -> Mesh:
	var surface: SurfaceTool = SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	surface.set_smooth_group(0)
	var rings: int = 4
	var segments: int = 12
	for ring: int in rings:
		for segment: int in segments:
			var inner: float = float(ring) / rings
			var outer: float = float(ring + 1) / rings
			var from: float = segment * TAU / segments
			var to: float = (segment + 1) * TAU / segments
			for corner: Vector2 in [
					Vector2(inner, from), Vector2(outer, from), Vector2(outer, to),
					Vector2(inner, from), Vector2(outer, to), Vector2(inner, to)] as Array[Vector2]:
				var flat: Vector2 = Vector2.from_angle(corner.y) * corner.x
				var height: float = 0.5 + 0.5 * cos(corner.x * PI) - corner.x * 0.06
				surface.add_vertex(Vector3(flat.x, height * MOUND_HEIGHT, flat.y))
	surface.index()
	surface.generate_normals()
	surface.set_material(load(MOUND_MATERIAL))
	return surface.commit()


## Salinan `source` dengan titik yang digeser `shape` dan sisi-sisi datar.
func _build_faceted(source: PrimitiveMesh, material: Material, shape: Callable) -> Mesh:
	var arrays: Array = source.get_mesh_arrays()
	var points: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var surface: SurfaceTool = SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	surface.set_smooth_group(-1)
	for index: int in arrays[Mesh.ARRAY_INDEX] as PackedInt32Array:
		surface.add_vertex(shape.call(points[index]) as Vector3)
	surface.generate_normals()
	surface.set_material(material)
	return surface.commit()


func _save(town: String, part: String, mesh: Mesh, places: Array[Transform3D]) -> void:
	# Urutannya diacak supaya bentuk rumpun (menurut nomor) tidak berpola.
	for index: int in range(places.size() - 1, 0, -1):
		var other: int = _random.randi_range(0, index)
		var swap: Transform3D = places[index]
		places[index] = places[other]
		places[other] = swap
	var multimesh: MultiMesh = MultiMesh.new()
	multimesh.transform_format = MultiMesh.TRANSFORM_3D
	multimesh.mesh = mesh
	multimesh.instance_count = places.size()
	for index: int in places.size():
		multimesh.set_instance_transform(index, places[index])
	var error: Error = ResourceSaver.save(multimesh, OUTPUT % [town, part])
	print("%s %s: %d, %s" % [town, part, places.size(), error_string(error)])
