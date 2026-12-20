extends SceneTree
## Membentuk batuan, rel lori, jembatan, dan rangka kayu Gua Pesisir Area 2 sampai 5 ke
## `assets/meshes/sea_cavern_{n}.scn`, dipakai SeaCavernArea{n}.tscn.
##
##     godot --headless --path . -s tools/build_sea_cavern.gd
##
## Bentuk jalurnya dari `sea_cavern_layout.json` (unit dunia, titik `[x, z]`). Batuan di antara
## kamera dan jalur dibuat landai sehingga tidak pernah menutupi pemain. Mesh dipecah per petak
## supaya jumlah lampu per mesh tidak melebihi batas renderer Compatibility (versi web).

const LAYOUT: String = "res://tools/sea_cavern_layout.json"
const OUTPUT: String = "res://assets/meshes/sea_cavern_%s.scn"
const CELL: float = 0.5
const CHUNK: float = 9.0
const FROM: Vector2 = Vector2(-27.0, -34.0)
const TO: Vector2 = Vector2(27.0, 28.0)
## Batuan lebih jauh dari ini dari jalur tidak dibuat; di sana sudah gelap.
const ROCK_REACH: float = 9.0
const ROCK_HEIGHT: float = 4.6
const ROCK_STEEPNESS: float = 3.0
## Kemiringan batuan di depan jalur; di bawah tan(35°) supaya tidak menutupi pandangan kamera.
const FRONT_SLOPE: float = 0.6
const BRANCH_RADIUS: float = 0.95
const CHEST_RADIUS: float = 1.45
const BRIDGE_WALK_RADIUS: float = 1.0
const BRIDGE_HALF_WIDTH: float = 1.15
const WALL_BOTTOM: float = -0.5
const WALL_TOP: float = 3.0
const RAIL_GAUGE: float = 0.42
const SLEEPER_SPACING: float = 0.75
## Tempat pintu keluar utara (ujung jalur terakhir) dihitung dari titik ujungnya.
const MOUTH_OFFSET: float = -2.05

## Bisa diganti skrip turunan (lihat build_northwatch_pass.gd).
var _output: String = OUTPUT
var _root_name: String = "SeaCavern%s"
var _from: Vector2 = FROM
var _to: Vector2 = TO
var _rock_reach: float = ROCK_REACH

var _area: Dictionary = {}
var _noise: FastNoiseLite = FastNoiseLite.new()
## Segmen jalan di tanah: `[dari, ke, jari-jari]`; titik tunggal untuk ruang terbuka.
var _land: Array[Array] = []
var _bridges: Array[Array] = []
var _materials: Dictionary[String, Material] = {}
## SurfaceTool per material dan petak.
var _surfaces: Dictionary[String, SurfaceTool] = {}


func _initialize() -> void:
	for material_name: String in ["cave_rock", "wood", "planks", "iron"]:
		_materials[material_name] = load("res://assets/textures/mat_%s.tres" % material_name)
	_materials["dark"] = _create_mouth_material(Color.BLACK)
	_materials["daylight"] = _create_mouth_material(Color(1.0, 0.9, 0.7) * 1.6)
	var layout: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(LAYOUT))
	for area_id: String in layout:
		_build(area_id, layout[area_id])
	quit()


func _create_mouth_material(color: Color) -> StandardMaterial3D:
	var material: StandardMaterial3D = StandardMaterial3D.new()
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.albedo_color = color
	return material


func _build(area_id: String, area: Dictionary) -> void:
	_area = area
	_noise.seed = int(area["seed"])
	_noise.frequency = 0.16
	_surfaces.clear()
	_read_layout()
	_build_rock()
	for rail: Array in area.get("rails", []):
		_build_rail(_to_points(rail))
	for bridge: Array in _bridges:
		_build_bridge(bridge[0], bridge[1])
	for support: Array in area.get("supports", []):
		_build_support(Vector2(support[0], support[1]), support[2], support[3])
	_build_mouths()
	_save(area_id)


func _read_layout() -> void:
	_land.clear()
	_bridges.clear()
	for path: Dictionary in _area["paths"]:
		var points: PackedVector2Array = _to_points(path["points"])
		for index: int in points.size() - 1:
			_land.append([points[index], points[index + 1], path["radius"]])
	for clearing: Array in _area.get("clearings", []):
		var center: Vector2 = Vector2(clearing[0], clearing[1])
		_land.append([center, center, clearing[2]])
	if _area.has("branch"):
		var branch: PackedVector2Array = _to_points(_area["branch"])
		_land.append([branch[0], branch[1], BRANCH_RADIUS])
		_land.append([branch[1], branch[1], CHEST_RADIUS])
	for bridge: Array in _area.get("bridges", []):
		var ends: PackedVector2Array = _to_points(bridge)
		_bridges.append([ends[0], ends[1], BRIDGE_WALK_RADIUS])


func _to_points(values: Array) -> PackedVector2Array:
	var points: PackedVector2Array = []
	for value: Array in values:
		points.append(Vector2(value[0], value[1]))
	return points


# --- Bentuk gua ---

func _get_distance(point: Vector2, segments: Array[Array]) -> float:
	var distance: float = INF
	for segment: Array in segments:
		var closest: Vector2 = Geometry2D.get_closest_point_to_segment(point, segment[0], segment[1])
		distance = minf(distance, point.distance_to(closest) - float(segment[2]))
	return distance


## Jarak ke tepi tanah yang bisa dipijak, tanpa jembatan; negatif = di dalam.
func _get_land_distance(point: Vector2) -> float:
	var distance: float = _get_distance(point, _land)
	for pillar: Array in _area.get("pillars", []):
		distance = maxf(
			distance, float(pillar[2]) - point.distance_to(Vector2(pillar[0], pillar[1])))
	return distance


func _get_walk_distance(point: Vector2) -> float:
	return minf(_get_land_distance(point), _get_distance(point, _bridges))


func _is_in_chasm(point: Vector2) -> bool:
	if not _area.has("chasm"):
		return false
	var edge: float = _noise.get_noise_2d(point.x * 2.0, 40.0) * 1.6
	return point.y > float(_area["chasm"]["from_z"]) + edge and point.y < float(
		_area["chasm"]["to_z"]) + edge


func _get_height(point: Vector2) -> float:
	var land: float = _get_land_distance(point)
	var rough: float = _noise.get_noise_2d(point.x * 3.0, point.y * 3.0)
	if _is_in_chasm(point):
		if land < 0.35:
			return 0.0
		var depth: float = _area["chasm"]["depth"]
		return -minf(depth + rough * 1.2, (land - 0.3) * (5.0 + rough * 4.0))
	if land <= 0.0:
		return 0.0
	if _get_distance(point, _bridges) < CELL:
		# Bibir jurang di bawah ujung jembatan; tidak boleh menembus papannya.
		return -0.3
	var height: float = ROCK_HEIGHT + _noise.get_noise_2d(point.x, point.y) * 2.0 + rough
	var behind: float = 0.0
	while behind < 9.0:
		var view_point: Vector2 = point - Vector2(0.0, behind)
		if _get_walk_distance(view_point) < 0.0 or _is_in_chasm(view_point):
			height = minf(height, behind * FRONT_SLOPE + 0.22 + absf(rough) * 0.25)
			break
		behind += CELL * 0.5
	return minf(height, land * (ROCK_STEEPNESS + rough * 1.5) + 0.06)


## Menggeser titik kisi yang dekat tepi tepat ke tepinya, supaya kaki dinding tidak bergerigi.
func _snap_to_edge(point: Vector2) -> Vector2:
	var distance: float = _get_land_distance(point)
	if absf(distance) > CELL * 0.45:
		return point
	var gradient: Vector2 = Vector2(
		_get_land_distance(point + Vector2(0.05, 0.0)) - distance,
		_get_land_distance(point + Vector2(0.0, 0.05)) - distance)
	return point if gradient.is_zero_approx() else point - gradient.normalized() * distance


func _get_rock_color(point: Vector3) -> Color:
	var ground: Vector2 = Vector2(point.x, point.z)
	var distance: float = _get_land_distance(ground)
	var shade: float = 0.92 + _noise.get_noise_2d(point.x * 2.0, point.z * 2.0) * 0.22
	if point.y < -0.1:
		return Color(0.8, 0.86, 1.0) * lerpf(shade, 0.3, clampf(-point.y / 7.0, 0.0, 1.0))
	if distance < 0.05:
		# Lantai: hangat dan terinjak di tengah, gelap di kaki dinding.
		return Color(1.12, 1.04, 0.94) * shade * lerpf(1.0, 0.72, smoothstep(-0.9, 0.0, distance))
	return Color(0.94, 0.97, 1.04) * shade * lerpf(1.0, 0.12, smoothstep(1.0, 4.6, distance))


func _build_rock() -> void:
	var columns: int = int((_to.x - _from.x) / CELL)
	var rows: int = int((_to.y - _from.y) / CELL)
	var points: Array[PackedVector3Array] = []
	for column: int in columns + 1:
		var line: PackedVector3Array = []
		for row: int in rows + 1:
			var ground: Vector2 = _snap_to_edge(_from + Vector2(column, row) * CELL)
			line.append(Vector3(ground.x, _get_height(ground), ground.y))
		points.append(line)
	for column: int in columns:
		for row: int in rows:
			var center: Vector2 = _from + Vector2(column + 0.5, row + 0.5) * CELL
			if _get_walk_distance(center) > _rock_reach and not _is_in_chasm(center):
				continue
			var a: Vector3 = points[column][row]
			var b: Vector3 = points[column + 1][row]
			var c: Vector3 = points[column + 1][row + 1]
			var d: Vector3 = points[column][row + 1]
			# Diagonal yang lebih rata, supaya lerengnya tidak bergerigi.
			if absf(a.y - c.y) < absf(b.y - d.y):
				_add_rock_triangle(a, b, c)
				_add_rock_triangle(a, c, d)
			else:
				_add_rock_triangle(a, b, d)
				_add_rock_triangle(b, c, d)


func _add_rock_triangle(a: Vector3, b: Vector3, c: Vector3) -> void:
	var normal: Vector3 = (c - a).cross(b - a)
	if normal.length_squared() < 0.000001:
		return
	normal = normal.normalized()
	var surface: SurfaceTool = _get_surface(_get_rock_material((a + b + c) / 3.0), (a + b + c) / 3.0)
	for point: Vector3 in [a, b, c]:
		surface.set_color(_get_rock_color(point))
		surface.set_normal(normal)
		surface.add_vertex(point)


func _get_rock_material(_center: Vector3) -> String:
	return "cave_rock"


# --- Kayu dan besi ---

func _get_surface(material_name: String, at: Vector3) -> SurfaceTool:
	var key: String = "%s_%d_%d" % [material_name, floori(at.x / CHUNK), floori(at.z / CHUNK)]
	if not _surfaces.has(key):
		var surface: SurfaceTool = SurfaceTool.new()
		surface.begin(Mesh.PRIMITIVE_TRIANGLES)
		surface.set_material(_materials[material_name])
		_surfaces[key] = surface
	return _surfaces[key]


func _add_box(material_name: String, placement: Transform3D, size: Vector3) -> void:
	var surface: SurfaceTool = _get_surface(material_name, placement.origin)
	for axis: int in 3:
		for side: float in [-1.0, 1.0]:
			var normal: Vector3 = Vector3.ZERO
			normal[axis] = side
			var right: Vector3 = Vector3.ZERO
			right[(axis + 1) % 3] = 0.5
			var up: Vector3 = normal.cross(right)
			var corners: Array[Vector3] = [-right - up, -right + up, right + up, right - up]
			for index: int in [0, 1, 2, 0, 2, 3]:
				surface.set_color(Color.WHITE)
				surface.set_normal((placement.basis * normal).normalized())
				surface.add_vertex(placement * ((corners[index] + normal * 0.5) * size))


## Transform di antara dua titik tanah, sumbu Z mengikuti arahnya.
func _get_span(from: Vector2, to: Vector2, along: float, side: float, height: float) -> Transform3D:
	var direction: Vector2 = (to - from).normalized()
	var ground: Vector2 = from + direction * along + Vector2(direction.y, -direction.x) * side
	return Transform3D(
		Basis(Vector3.UP, atan2(direction.x, direction.y)), Vector3(ground.x, height, ground.y))


func _build_rail(points: PackedVector2Array) -> void:
	var curve: Curve2D = Curve2D.new()
	for index: int in points.size():
		var handle: Vector2 = Vector2.ZERO
		if index > 0 and index < points.size() - 1:
			var reach: float = minf(
				points[index].distance_to(points[index - 1]),
				points[index].distance_to(points[index + 1])) * 0.3
			handle = (points[index + 1] - points[index - 1]).normalized() * reach
		curve.add_point(points[index], -handle, handle)
	var count: int = int(curve.get_baked_length() / SLEEPER_SPACING)
	var random: RandomNumberGenerator = RandomNumberGenerator.new()
	random.seed = int(_area["seed"])
	for index: int in count:
		var from: Vector2 = curve.sample_baked(index * SLEEPER_SPACING)
		var to: Vector2 = curve.sample_baked((index + 1) * SLEEPER_SPACING)
		if random.randf() > 0.06:
			var sleeper: Transform3D = _get_span(from, to, 0.0, random.randf_range(-0.05, 0.05), 0.045)
			sleeper.basis = sleeper.basis.rotated(Vector3.UP, random.randf_range(-0.07, 0.07))
			_add_box("wood", sleeper, Vector3(1.3, 0.09, 0.2))
		var length: float = from.distance_to(to)
		for side: float in [-RAIL_GAUGE, RAIL_GAUGE]:
			_add_box("iron", _get_span(from, to, length * 0.5, side, 0.135),
				Vector3(0.07, 0.09, length + 0.05))


func _build_bridge(from: Vector2, to: Vector2) -> void:
	var length: float = from.distance_to(to)
	var random: RandomNumberGenerator = RandomNumberGenerator.new()
	random.seed = int(_area["seed"]) + int(length * 10.0)
	var along: float = 0.15
	while along < length:
		var plank: Transform3D = _get_span(
			from, to, along, random.randf_range(-0.06, 0.06), random.randf_range(-0.025, -0.01))
		plank.basis = plank.basis.rotated(Vector3.UP, random.randf_range(-0.03, 0.03))
		_add_box("planks", plank, Vector3(BRIDGE_HALF_WIDTH * 2.0, 0.09, 0.26))
		along += 0.31
	for side: float in [-0.8, 0.8]:
		_add_box("wood", _get_span(from, to, length * 0.5, side, -0.2), Vector3(0.2, 0.22, length))
	var posts: int = maxi(1, roundi((length - 0.8) / 1.9))
	for side: float in [-BRIDGE_HALF_WIDTH, BRIDGE_HALF_WIDTH]:
		for index: int in posts + 1:
			_add_box("wood", _get_span(from, to, 0.4 + (length - 0.8) * index / posts, side, 0.25),
				Vector3(0.13, 1.2, 0.13))
		for height: float in [0.44, 0.78]:
			_add_box("wood", _get_span(from, to, length * 0.5, side, height),
				Vector3(0.07, 0.07, length - 0.8))


func _build_support(center: Vector2, angle: float, width: float) -> void:
	var basis: Basis = Basis(Vector3.UP, angle)
	var origin: Vector3 = Vector3(center.x, 0.0, center.y)
	for side: float in [-1.0, 1.0]:
		_add_box("wood", Transform3D(basis, origin + basis * Vector3(side * width * 0.5, 1.35, 0.0)),
			Vector3(0.3, 2.8, 0.3))
		_add_box("wood", Transform3D(
			basis * Basis(Vector3.BACK, side * 0.8),
			origin + basis * Vector3(side * (width * 0.5 - 0.48), 2.36, 0.0)),
			Vector3(0.16, 1.1, 0.18))
	_add_box("wood", Transform3D(basis, origin + Vector3(0.0, 2.9, 0.0)),
		Vector3(width + 0.9, 0.3, 0.36))


## Mulut terowongan berangka kayu di utara, gelap atau terang oleh cahaya siang. Ujung selatan
## tidak diberi rangka karena baloknya akan menutupi pemain yang baru masuk.
func _build_mouths() -> void:
	var end: Vector2 = Vector2.INF
	for segment: Array in _land:
		if end == Vector2.INF or (segment[1] as Vector2).y < end.y:
			end = segment[1]
	_build_support(end + Vector2(0.0, MOUTH_OFFSET + 0.25), 0.0, 3.3)
	_add_box("daylight" if _area.get("daylight", false) else "dark",
		Transform3D(Basis.IDENTITY, Vector3(end.x, 1.35, end.y + MOUTH_OFFSET)), Vector3(3.1, 2.9, 0.1))


# --- Simpan ---

## Pagar tak terlihat tepat di tepi jalur.
func _create_wall_shape() -> ConcavePolygonShape3D:
	var faces: PackedVector3Array = []
	for column: int in int((_to.x - _from.x) / CELL):
		for row: int in int((_to.y - _from.y) / CELL):
			var corner: Vector2 = _from + Vector2(column, row) * CELL
			var corners: PackedVector2Array = [
				corner, corner + Vector2(CELL, 0.0), corner + Vector2(CELL, CELL),
				corner + Vector2(0.0, CELL)]
			var crossings: PackedVector2Array = []
			for index: int in 4:
				var from: Vector2 = corners[index]
				var to: Vector2 = corners[(index + 1) % 4]
				var from_distance: float = _get_walk_distance(from)
				var to_distance: float = _get_walk_distance(to)
				if (from_distance < 0.0) != (to_distance < 0.0):
					crossings.append(from.lerp(to, from_distance / (from_distance - to_distance)))
			for index: int in range(0, crossings.size() - 1, 2):
				var a: Vector2 = crossings[index]
				var b: Vector2 = crossings[index + 1]
				if a.distance_to(b) < 0.001:
					continue
				faces.append_array([
					Vector3(a.x, WALL_BOTTOM, a.y), Vector3(b.x, WALL_BOTTOM, b.y),
					Vector3(b.x, WALL_TOP, b.y), Vector3(a.x, WALL_BOTTOM, a.y),
					Vector3(b.x, WALL_TOP, b.y), Vector3(a.x, WALL_TOP, a.y)])
	var shape: ConcavePolygonShape3D = ConcavePolygonShape3D.new()
	shape.backface_collision = true
	shape.set_faces(faces)
	return shape


func _save(area_id: String) -> void:
	var root: StaticBody3D = StaticBody3D.new()
	root.name = _root_name % area_id
	var walls: CollisionShape3D = CollisionShape3D.new()
	walls.name = "Walls"
	walls.shape = _create_wall_shape()
	root.add_child(walls)
	walls.owner = root
	var triangles: int = 0
	for key: String in _surfaces:
		var part: MeshInstance3D = MeshInstance3D.new()
		part.name = key.to_pascal_case().replace("-", "N")
		part.mesh = _surfaces[key].commit()
		triangles += (part.mesh as ArrayMesh).surface_get_array_len(0) / 3
		root.add_child(part, true)
		part.owner = root
	var scene: PackedScene = PackedScene.new()
	scene.pack(root)
	var path: String = _output % area_id
	var error: Error = ResourceSaver.save(scene, path, ResourceSaver.FLAG_COMPRESS)
	print("%s: %s, %d mesh, %d segitiga" % [path, error_string(error), _surfaces.size(), triangles])
	root.free()
