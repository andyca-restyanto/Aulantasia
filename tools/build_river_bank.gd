extends SceneTree
## Membentuk tepian sungai untuk adegan perahu Brindle-Misstown ke `assets/meshes/river_*_{n}.res`,
## dipakai RiverBanks.tscn.
##
##     godot --path . -s tools/build_river_bank.gd
##
## Jangan memakai --headless: isi MultiMesh pohonnya tidak ikut tersimpan.
##
## Empat potongan sepanjang CHUNK_LENGTH; bentuknya berulang tiap PERIOD, jadi ujung potongan
## terakhir menyambung lagi ke yang pertama. Sungai di sekitar Z 0, air di Y -0.43.

const BANK_OUTPUT: String = "res://assets/meshes/river_bank_%d.res"
const PINES_OUTPUT: String = "res://assets/meshes/river_pines_%d.res"
const PINE_MESH: String = "res://assets/environment/mini_pine.res"
const MATERIALS: Dictionary[String, String] = {
	"sand": "res://assets/textures/mat_sand.tres",
	"grass": "res://assets/textures/mat_grass.tres",
	"rock": "res://assets/textures/mat_rock.tres",
	"snow": "res://assets/textures/mat_snow.tres",
}
const CHUNKS: int = 4
const CHUNK_LENGTH: float = 40.0
const PERIOD: float = CHUNKS * CHUNK_LENGTH
const STEP: float = 0.5
const NEAREST_Z: float = -5.0
const FARTHEST_Z: float = -63.0
const PINES_PER_CHUNK: int = 78
## mini_pine.res adalah pohon pinus yang sudah diperkecil untuk World Map.
const PINE_SCALE: Vector2 = Vector2(1.9, 3.1)

var _noise: FastNoiseLite = FastNoiseLite.new()


func _initialize() -> void:
	_noise.seed = 21
	_noise.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	_noise.frequency = 1.0
	_noise.fractal_octaves = 3
	for index: int in CHUNKS:
		_build_bank(index)
		_build_pines(index)
	quit()


## Noise yang berulang tiap PERIOD di sumbu X.
func _sample(x: float, z: float, size: float, offset: float = 0.0) -> float:
	var angle: float = x / PERIOD * TAU
	var radius: float = PERIOD / TAU / size
	return _noise.get_noise_3d(cos(angle) * radius + offset, z / size, sin(angle) * radius)


func _shore(x: float) -> float:
	return -8.2 + _sample(x, 0.0, 14.0, 50.0) * 4.5


func _height(x: float, z: float) -> float:
	var inland: float = _shore(x) - z
	if inland < 0.0:
		return maxf(-1.6, -0.43 + inland * 0.45)
	var height: float = -0.43 + minf(inland * 0.34, 0.75)
	height += smoothstep(1.5, 9.0, inland) * (0.7 + _sample(x, z, 11.0) * 1.5)
	var hills: float = smoothstep(17.0, 44.0, inland + _sample(x, z, 20.0, 9.0) * 14.0)
	height += hills * (4.6 + absf(_sample(x, z, 13.0, 30.0)) * 14.0 + _sample(x, z, 3.5, 70.0) * 1.6)
	return height


func _normal(x: float, z: float) -> Vector3:
	return Vector3(
		_height(x - 0.4, z) - _height(x + 0.4, z), 0.8,
		_height(x, z - 0.4) - _height(x, z + 0.4)).normalized()


func _kind(x: float, z: float) -> String:
	var inland: float = _shore(x) - z
	var height: float = _height(x, z)
	if inland < 1.7 + _sample(x, z, 2.5, 5.0) * 1.2:
		return "sand"
	if height > 8.0 + _sample(x, z, 6.0, 15.0) * 2.0 and _normal(x, z).y > 0.55:
		return "snow"
	return "rock" if height > 3.6 or _normal(x, z).y < 0.78 else "grass"


func _build_bank(index: int) -> void:
	var tools: Dictionary[String, SurfaceTool] = {}
	for kind: String in MATERIALS:
		tools[kind] = SurfaceTool.new()
		tools[kind].begin(Mesh.PRIMITIVE_TRIANGLES)
	var columns: int = roundi(CHUNK_LENGTH / STEP)
	var rows: int = roundi((NEAREST_Z - FARTHEST_Z) / STEP)
	for row: int in rows:
		for column: int in columns:
			var x0: float = column * STEP
			var z0: float = FARTHEST_Z + row * STEP
			var corners: Array[Vector2] = [
				Vector2(x0, z0), Vector2(x0 + STEP, z0), Vector2(x0 + STEP, z0 + STEP),
				Vector2(x0, z0), Vector2(x0 + STEP, z0 + STEP), Vector2(x0, z0 + STEP)]
			var start: float = index * CHUNK_LENGTH
			for point: int in corners.size():
				var corner: Vector2 = corners[point]
				var first: int = point - point % 3
				var center: Vector2 = (
					corners[first] + corners[first + 1] + corners[first + 2]) / 3.0
				var surface: SurfaceTool = tools[_kind(start + center.x, center.y)]
				surface.set_normal(_normal(start + corner.x, corner.y))
				surface.set_uv(corner * 0.25)
				surface.add_vertex(
					Vector3(corner.x, _height(start + corner.x, corner.y), corner.y))
	var mesh: ArrayMesh = ArrayMesh.new()
	for kind: String in MATERIALS:
		var surface: SurfaceTool = tools[kind]
		surface.index()
		surface.set_material(load(MATERIALS[kind]))
		surface.commit(mesh)
	ResourceSaver.save(mesh, BANK_OUTPUT % index, ResourceSaver.FLAG_COMPRESS)


func _build_pines(index: int) -> void:
	var random: RandomNumberGenerator = RandomNumberGenerator.new()
	random.seed = 400 + index
	var places: Array[Transform3D] = []
	var start: float = index * CHUNK_LENGTH
	for attempt: int in 4000:
		if places.size() == PINES_PER_CHUNK:
			break
		var x: float = random.randf_range(0.0, CHUNK_LENGTH)
		# Lebih rapat di dekat air supaya hutannya terbaca dari kapal.
		var inland: float = 2.6 + pow(random.randf(), 1.5) * 34.0
		var z: float = _shore(start + x) - inland
		if _sample(start + x, z, 9.0, 33.0) < -0.12 or _height(start + x, z) > 5.5:
			continue
		var spot: Vector3 = Vector3(x, _height(start + x, z) - 0.12, z)
		if places.any(
				func(other: Transform3D) -> bool: return other.origin.distance_to(spot) < 1.5):
			continue
		var size: float = random.randf_range(PINE_SCALE.x, PINE_SCALE.y)
		places.append(Transform3D(
			Basis(Vector3.UP, random.randf_range(0.0, TAU)).scaled(Vector3.ONE * size), spot))
	var pines: MultiMesh = MultiMesh.new()
	pines.transform_format = MultiMesh.TRANSFORM_3D
	pines.mesh = load(PINE_MESH)
	pines.instance_count = places.size()
	for place: int in places.size():
		pines.set_instance_transform(place, places[place])
	ResourceSaver.save(pines, PINES_OUTPUT % index, ResourceSaver.FLAG_COMPRESS)
