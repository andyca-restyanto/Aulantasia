extends "res://tools/build_common_props.gd"
## Membentuk mesh bagian bangunan dan perabot ke `assets/meshes/detail/`: genteng satu per satu, bata menonjol,
## papan dengan celah, balok bertepi, kain kendur, dan batu alam. Yang dibuat adalah semua nama yang dipakai scene.
##
##     python tools/prop_details.py
##     godot --headless --path . -s tools/build_prop_details.gd [-- awalan]
##
## Nama filenya `{gaya}_{ukuran dalam milimeter}`, mis. `boards_1080_58_540`. Gayanya dipilih `prop_details.py`;
## fungsinya `_detail_{gaya}`. Bentuk tidak pernah lebih besar dari ukuran itu, kecuali hiasan kecil di mukanya.

const FOLDER: String = "res://assets/meshes/detail/"
const SCENE_ROOTS: Array[String] = ["res://scenes"]
## Bahan di luar `mat_prop_*`. Kosong = dipasang scene lewat `surface_material_override`.
const OTHER_MATERIALS: Dictionary[String, String] = {
	"plaster": "res://assets/textures/mat_plaster.tres",
	"thatch": "res://assets/textures/mat_hay.tres",
	"tile": "res://assets/textures/mat_prop_tile.tres",
	"stone": "res://assets/textures/mat_prop_tile.tres",
	"earth": "res://assets/textures/mat_dirt.tres",
	"glow": "res://assets/textures/mat_window_glow.tres",
	"shape": "",
}
const MORTAR: Color = Color(0.36, 0.34, 0.33)
const STONES: Array[Color] = [
	Color(0.62, 0.65, 0.72), Color(0.56, 0.6, 0.69), Color(0.64, 0.64, 0.66), Color(0.51, 0.55, 0.64)]
## Pintu selebar ini atau lebih punya dua daun.
const DOUBLE_DOOR_WIDTH: float = 1.6
const MOSS: Color = Color(0.44, 0.56, 0.3)
const BRICK: Color = Color(0.68, 0.42, 0.34)
const TIMBER: Color = Color(0.86, 0.8, 0.76)
const SHUTTER: Color = Color(0.42, 0.62, 0.58)
const TILE_COLORS: Dictionary[String, Color] = {
	"red": Color(0.6, 0.28, 0.25), "slate": Color(0.32, 0.41, 0.52), "purple": Color(0.38, 0.22, 0.52)}
const BOOKS: Array[Color] = [
	Color(0.45, 0.2, 0.55), Color(0.62, 0.22, 0.18), Color(0.2, 0.36, 0.5), Color(0.24, 0.42, 0.28),
	Color(0.68, 0.52, 0.24)]

var _noise: FastNoiseLite = FastNoiseLite.new()


func _initialize() -> void:
	_noise.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	_noise.fractal_octaves = 3
	DirAccess.make_dir_recursive_absolute(FOLDER)
	var prefixes: PackedStringArray = OS.get_cmdline_user_args()
	var names: Dictionary[String, bool] = {}
	for root: String in SCENE_ROOTS:
		_collect_names(root, names)
	var sorted: Array = names.keys()
	sorted.sort()
	var total: int = 0
	for file: String in sorted:
		if not prefixes.is_empty() and not file.begins_with(prefixes[0]):
			continue
		total += _build_detail(file)
	print("%d mesh, %d segitiga" % [sorted.size(), total])
	if prefixes.is_empty():
		for file: String in DirAccess.get_files_at(FOLDER):
			if not names.has(file.get_basename()):
				print("TIDAK DIPAKAI %s" % file)
	quit()


func _collect_names(folder: String, names: Dictionary[String, bool]) -> void:
	var pattern: RegEx = RegEx.create_from_string("meshes/detail/([\\w]+)\\.res")
	for file: String in DirAccess.get_files_at(folder):
		if file.ends_with(".tscn"):
			for found: RegExMatch in pattern.search_all(FileAccess.get_file_as_string(folder + "/" + file)):
				names[found.get_string(1)] = true
	for child: String in DirAccess.get_directories_at(folder):
		_collect_names(folder + "/" + child, names)


func _build_detail(file: String) -> int:
	var words: PackedStringArray = file.split("_")
	var sizes: Array[float] = []
	var method: String = "_detail"
	for word: String in words:
		if word.is_valid_int():
			sizes.append(word.to_int() * 0.001)
		else:
			method += "_" + word
	if not has_method(method):
		push_error("Gaya %s belum ada (%s)." % [method, file])
		return 0
	_random.seed = hash(file)
	_noise.seed = hash(file) & 0xFFFF
	_tint = Color.WHITE
	callv(method, sizes)
	var mesh: ArrayMesh = ArrayMesh.new()
	var triangles: int = 0
	for key: String in _tools:
		var tool: SurfaceTool = _tools[key]
		tool.index()
		tool.generate_tangents()
		tool.commit(mesh, Mesh.ARRAY_FLAG_COMPRESS_ATTRIBUTES)
		var surface: int = mesh.get_surface_count() - 1
		var path: String = OTHER_MATERIALS.get(key, MATERIAL % key)
		if not path.is_empty():
			mesh.surface_set_material(surface, load(path))
		triangles += mesh.surface_get_array_index_len(surface) / 3
	_tools.clear()
	var error: Error = ResourceSaver.save(mesh, FOLDER + file + ".res", ResourceSaver.FLAG_COMPRESS)
	if error != OK:
		push_error("%s: %s" % [file, error_string(error)])
	return triangles


# --- Bentuk dasar ---

## Muka segiempat atau segitiga menghadap `outward`. UV-nya mengikuti `along` (serat) dan arah tegak lurusnya.
func _facet(key: String, points: Array, outward: Vector3, along: Vector3, shift: Vector2 = Vector2.ZERO) -> void:
	var normal: Vector3 = Vector3.ZERO
	for index: int in range(1, points.size() - 1):
		normal += (points[index] - points[0]).cross(points[index + 1] - points[0])
	if normal.length_squared() < 1e-14:
		return
	normal = normal.normalized()
	var order: Array = points.duplicate()
	if normal.dot(outward) > 0.0:
		order.reverse()
	else:
		normal = -normal
	var across: Vector3 = normal.cross(along)
	if across.length_squared() < 0.01:
		across = normal.cross(Vector3.UP if absf(normal.y) < 0.9 else Vector3.RIGHT)
	across = across.normalized()
	var grain: Vector3 = across.cross(normal)
	var tool: SurfaceTool = _get_tool(key)
	for index: int in range(1, order.size() - 1):
		for point: Vector3 in [order[0], order[index], order[index + 1]]:
			tool.set_normal(normal)
			tool.set_uv(Vector2(point.dot(grain), point.dot(across)) / TEXTURE_UNITS + shift)
			tool.add_vertex(point)


## Permukaan dari `point_at(u, v)` yang mukanya selalu menghadap `outward` (dinilai di tengahnya).
func _sheet(key: String, columns: int, rows: int, point_at: Callable, outward: Vector3) -> void:
	var column: float = float(columns / 2) / columns
	var row: float = float(rows / 2) / rows
	var middle: Vector3 = point_at.call(column, row)
	var tangent: Vector3 = point_at.call(column + 1.0 / columns, row) - middle
	var up: Vector3 = point_at.call(column, row + 1.0 / rows) - middle
	_add_grid(_get_tool(key), columns, rows, point_at, tangent.cross(up).dot(outward) > 0.0)


## Balok dengan tepi dan sudut terpotong. Seratnya mengikuti sisi terpanjang.
func _beam(
		key: String, center: Vector3, size: Vector3, bevel: float = 0.012, turn: Basis = Basis.IDENTITY,
		wear: float = 0.0) -> void:
	var half: Vector3 = size * 0.5
	bevel = minf(bevel, size[size.min_axis_index()] * 0.16)
	var along: Vector3 = Vector3.ZERO
	along[size.max_axis_index()] = 1.0
	along = turn * along
	var shift: Vector2 = Vector2(_random.randf(), _random.randf())
	# Tiap sudut punya tiga titik, satu untuk tiap muka yang bertemu di sana.
	var corner: Dictionary[Vector3i, Array] = {}
	for x: int in [-1, 1]:
		for y: int in [-1, 1]:
			for z: int in [-1, 1]:
				var signs: Vector3 = Vector3(x, y, z)
				var cut: float = bevel * (1.0 + _random.randf() * wear)
				var trio: Array = []
				for axis: int in 3:
					var point: Vector3 = half - Vector3.ONE * cut
					point[axis] = half[axis]
					trio.append(center + turn * (point * signs))
				corner[Vector3i(x, y, z)] = trio
	for axis: int in 3:
		var first: int = (axis + 1) % 3
		var second: int = (axis + 2) % 3
		for direction: int in [-1, 1]:
			var face: Array = []
			for pair: Vector2i in [Vector2i(-1, -1), Vector2i(1, -1), Vector2i(1, 1), Vector2i(-1, 1)]:
				var at: Vector3i = Vector3i.ZERO
				at[axis] = direction
				at[first] = pair.x
				at[second] = pair.y
				face.append(corner[at][axis])
			var outward: Vector3 = Vector3.ZERO
			outward[axis] = direction
			_facet(key, face, turn * outward, along, shift)
		# Tepi sejajar sumbu ini.
		for pair: Vector2i in [Vector2i(-1, -1), Vector2i(1, -1), Vector2i(1, 1), Vector2i(-1, 1)]:
			var low: Vector3i = Vector3i.ZERO
			low[axis] = -1
			low[first] = pair.x
			low[second] = pair.y
			var high: Vector3i = low
			high[axis] = 1
			var outward: Vector3 = Vector3(low) + Vector3(high)
			_facet(
				key, [corner[low][first], corner[high][first], corner[high][second], corner[low][second]],
				turn * outward, along, shift)
	for at: Vector3i in corner:
		_facet(key, corner[at], turn * Vector3(at), along, shift)


## Batu yang menonjol dari dinding: `center` di muka luarnya, tertanam sedalam `depth`.
func _block(
		key: String, center: Vector3, side: Vector3, up: Vector3, half: Vector2, depth: float, bevel: float) -> void:
	var out: Vector3 = side.cross(up).normalized()
	var base: Array = []
	var top: Array = []
	for corner: Vector2 in [Vector2(-1, -1), Vector2(1, -1), Vector2(1, 1), Vector2(-1, 1)]:
		var chip: Vector2 = Vector2.ONE * bevel * _random.randf_range(0.7, 1.5)
		base.append(center - out * depth + side * corner.x * half.x + up * corner.y * half.y)
		top.append(center + side * corner.x * maxf(0.004, half.x - chip.x)
			+ up * corner.y * maxf(0.004, half.y - chip.y))
	var shift: Vector2 = Vector2(_random.randf(), _random.randf())
	_facet(key, top, out, side, shift)
	for index: int in 4:
		var next: int = (index + 1) % 4
		var away: Vector3 = (base[index] + base[next]) * 0.5 - (center - out * depth) + out * 0.02
		_facet(key, [base[index], base[next], top[next], top[index]], away, side, shift)


func _stone_tint(height: float, is_mossy: bool = true) -> Color:
	var color: Color = _shade(STONES[_random.randi() % STONES.size()], 0.09)
	if is_mossy and _random.randf() < 0.05 + 0.1 * exp(-height * 1.5):
		color = color.lerp(MOSS, _random.randf_range(0.15, 0.42))
	return color


## Satu muka tembok, `size` lebar dan tinggi, dari baris batu yang lebarnya tidak sama.
func _masonry(
		center: Vector3, side: Vector3, up: Vector3, size: Vector2, stone: Vector2, is_mossy: bool = true,
		depth: float = 0.05) -> void:
	var out: Vector3 = side.cross(up).normalized()
	var rows: int = maxi(1, roundi(size.y / stone.y))
	var height: float = size.y / rows
	for row: int in rows:
		var edges: Array[float] = [0.0]
		var reach: float = stone.x * (0.5 if row % 2 == 0 and size.x > stone.x * 1.4 else 1.0) * _random.randf_range(0.85, 1.15)
		while reach < size.x - stone.x * 0.4:
			edges.append(reach)
			reach += stone.x * _random.randf_range(0.75, 1.25)
		edges.append(size.x)
		var y: float = (row + 0.5) * height - size.y * 0.5
		for index: int in edges.size() - 1:
			var width: float = edges[index + 1] - edges[index]
			var x: float = (edges[index] + edges[index + 1] - size.x) * 0.5
			_tint = _stone_tint(row * height, is_mossy)
			_block(
				"stone", center + side * x + up * y - out * _random.randf_range(0.0, depth * 0.35), side, up,
				Vector2(width, height) * 0.5 - Vector2.ONE * 0.008, depth, minf(0.03, height * 0.16))


func _masonry_box(size: Vector3, stone: Vector2, is_mossy: bool = true) -> void:
	var half: Vector3 = size * 0.5
	for direction: float in [1.0, -1.0]:
		_masonry(Vector3(0, 0, half.z * direction), Vector3.RIGHT * direction, Vector3.UP, Vector2(size.x, size.y), stone, is_mossy)
		_masonry(Vector3(half.x * direction, 0, 0), Vector3.FORWARD * direction, Vector3.UP, Vector2(size.z, size.y), stone, is_mossy)
	if size.x >= size.z:
		_masonry(Vector3(0, half.y, 0), Vector3.RIGHT, Vector3.FORWARD, Vector2(size.x, size.z), stone * 1.2, is_mossy)
	else:
		_masonry(Vector3(0, half.y, 0), Vector3.FORWARD, Vector3.LEFT, Vector2(size.z, size.x), stone * 1.2, is_mossy)
	_tint = MORTAR
	_add_box("plain", Vector3.ZERO, (size - Vector3.ONE * 0.05).max(size * 0.7))


## Deret papan yang mengisi bidang `size`; `side` arah jajarannya, `run` arah seratnya.
func _planking(
		center: Vector3, side: Vector3, run: Vector3, size: Vector2, thickness: float, width: float,
		base: Color = Color.WHITE, is_staggered: bool = false) -> void:
	var count: int = maxi(1, roundi(size.x / width))
	var step: float = size.x / count
	var out: Vector3 = side.cross(run)
	var turn: Basis = Basis(side, run, out)
	for index: int in count:
		var pieces: int = 2 if is_staggered and size.y > 1.6 else 1
		var cut: float = _random.randf_range(0.32, 0.68)
		for piece: int in pieces:
			var length: float = size.y if pieces == 1 else size.y * (cut if piece == 0 else 1.0 - cut)
			var middle: float = 0.0 if pieces == 1 else (
				(cut - 1.0) * 0.5 if piece == 0 else cut * 0.5) * size.y
			_tint = _shade(base, 0.12)
			var sink: float = _random.randf_range(0.0, minf(0.012, thickness * 0.2))
			_beam(
				"wood", center + side * ((index + 0.5) * step - size.x * 0.5) + run * middle - out * sink,
				Vector3(step - 0.008, length - (0.006 if pieces > 1 else 0.0), thickness), minf(0.012, thickness * 0.3), turn, 0.8)


# --- Kayu ---

func _detail_beam(x: float, y: float, z: float) -> void:
	_tint = _shade(Color(0.95, 0.95, 0.95), 0.05)
	_beam("wood", Vector3.ZERO, Vector3(x, y, z), 0.018, Basis.IDENTITY, 1.2)


## Papan tipis: daun meja, geladak, rak, atau sandaran.
func _detail_boards(x: float, y: float, z: float) -> void:
	var size: Vector3 = Vector3(x, y, z)
	var thin: int = size.min_axis_index()
	var first: int = (thin + 1) % 3
	var second: int = (thin + 2) % 3
	# Bidang panjang (geladak) dipasangi papan melintang, bidang kecil memanjang.
	var run: int = first if size[first] >= size[second] else second
	var side: int = second if run == first else first
	if thin == 1 and size[run] > 2.2 and size[side] > 1.2:
		var swap: int = run
		run = side
		side = swap
	var run_axis: Vector3 = Vector3.ZERO
	var side_axis: Vector3 = Vector3.ZERO
	run_axis[run] = 1.0
	side_axis[side] = 1.0
	var width: float = 0.2 if size[side] > 0.7 else maxf(0.1, size[side] / 3.0)
	_planking(Vector3.ZERO, side_axis, run_axis, Vector2(size[side], size[run]), size[thin], width, Color.WHITE, thin != 1)
	_tint = Color(0.16, 0.11, 0.08)
	var core: Vector3 = size - Vector3.ONE * 0.012
	core[thin] = size[thin] * 0.35
	_add_box("plain", Vector3.ZERO, core)


## Badan kayu bersisi papan mendatar: konter, meja kios, palungan, rangka ranjang.
func _detail_cladding(x: float, y: float, z: float) -> void:
	_clad(Vector3(x, y, z), false, 0.2)


## Dinding papan tegak: gudang dan menara lonceng.
func _detail_siding(x: float, y: float, z: float) -> void:
	_clad(Vector3(x, y, z), true, 0.3)


func _clad(size: Vector3, is_upright: bool, width: float) -> void:
	var half: Vector3 = size * 0.5
	var thickness: float = 0.04
	for direction: float in [1.0, -1.0]:
		for face: Array in [
				[Vector3(0, 0, half.z - thickness * 0.5) * direction, Vector3.RIGHT * direction, size.x],
				[Vector3(half.x - thickness * 0.5, 0, 0) * direction, Vector3.FORWARD * direction, size.z]]:
			var side: Vector3 = face[1]
			if is_upright:
				_planking(face[0], side, Vector3.UP, Vector2(face[2], size.y), thickness, width)
			else:
				_planking(face[0], Vector3.DOWN, side, Vector2(size.y, face[2]), thickness, minf(width, size.y * 0.5), Color.WHITE, true)
	_planking(
		Vector3(0, half.y - 0.02, 0), Vector3.BACK, Vector3.RIGHT, Vector2(size.z - 0.02, size.x - 0.02), 0.036, 0.18)
	_tint = Color(0.16, 0.11, 0.08)
	_add_box("plain", Vector3.ZERO, size - Vector3.ONE * 0.05)
	if size.y > 0.4:
		_tint = Color(0.8, 0.78, 0.76)
		for corner: Vector2 in [Vector2(-1, -1), Vector2(1, -1), Vector2(1, 1), Vector2(-1, 1)]:
			var post: float = clampf(size.y * 0.06, 0.05, 0.16)
			_beam("wood", Vector3(corner.x * (half.x - post * 0.42), 0, corner.y * (half.z - post * 0.42)),
				Vector3(post, size.y, post), 0.012)


## Dinding kayu gelondong yang ujungnya bersilang di sudut.
func _detail_logs(x: float, y: float, z: float) -> void:
	var rows: int = roundi(y / 0.26)
	var radius: float = y / rows * 0.5
	for row: int in rows:
		var height: float = (row + 0.5) * radius * 2.0 - y * 0.5
		for direction: float in [1.0, -1.0]:
			_tint = _shade(Color(0.95, 0.92, 0.9), 0.1)
			_log(Vector3(0, height, direction * (z * 0.5 - radius)), Vector3.RIGHT, x + (0.12 if row % 2 == 0 else -0.04), radius)
			_tint = _shade(Color(0.95, 0.92, 0.9), 0.1)
			_log(Vector3(direction * (x * 0.5 - radius), height, 0), Vector3.BACK, z + (0.12 if row % 2 == 1 else -0.04), radius)
	_tint = Color(0.2, 0.15, 0.11)
	_add_box("plain", Vector3.ZERO, Vector3(x - radius * 1.6, y, z - radius * 1.6))


func _log(center: Vector3, along: Vector3, length: float, radius: float) -> void:
	_rod("wood", center - along * length * 0.5, center + along * length * 0.5, radius * 1.02, radius * 1.02, 8)


## Daun pintu papan. Yang lebar menjadi dua daun yang bertemu di tengah, beserta ambang batunya.
func _detail_door(x: float, y: float, z: float) -> void:
	if x < DOUBLE_DOOR_WIDTH:
		_door_leaf(0.0, x, y, z, -1.0)
		return
	for side: float in [-1.0, 1.0]:
		_door_leaf(side * x * 0.25, x * 0.5 - 0.012, y, z, side)
		_tint = IRON
		_beam("iron", Vector3(side * 0.13, 0, z * 0.5), Vector3(0.1, 0.16, 0.03), 0.01)
		_tint = STEEL
		_ring("iron", _at(side * 0.13, -0.06, z * 0.5 + 0.035, Basis(Vector3.RIGHT, PI * 0.5)), 0.07, 0.012, 14)
	_tint = Color(0.12, 0.08, 0.06)
	_add_box("plain", Vector3.ZERO, Vector3(0.03, y - 0.02, z * 0.5))
	_tint = STONES[2] * 0.92
	for index: int in 3:
		_tint = _stone_tint(0.0, false)
		_beam("stone", Vector3((index - 1) * x * 0.36, -y * 0.5 + 0.03, z * 0.5 + 0.16), Vector3(x * 0.355, 0.1, 0.34), 0.025,
			Basis.IDENTITY, 1.0)


## Satu daun pintu berengsel di sisi `hinge` (-1 kiri, 1 kanan): papan tegak, palang, dan dua sabuk besi.
func _door_leaf(middle: float, x: float, y: float, z: float, hinge: float) -> void:
	_planking(Vector3(middle, 0, 0), Vector3.RIGHT, Vector3.UP, Vector2(x, y), z * 0.8, 0.2)
	_tint = Color(0.16, 0.11, 0.08)
	_add_box("plain", Vector3(middle, 0, 0), Vector3(x - 0.01, y - 0.01, z * 0.4))
	var edge: float = middle + hinge * x * 0.5
	for direction: float in [1.0, -1.0]:
		for ratio: float in [-0.32, 0.32]:
			var height: float = minf(0.075, y * 0.045)
			var length: float = x * 0.74
			var front: float = direction * z * 0.42
			var center: Vector3 = Vector3(edge - hinge * length * 0.5, y * ratio, front)
			_tint = IRON
			_beam("iron", center, Vector3(length, height, z * 0.24), 0.008)
			# Ujungnya melebar seperti mata tombak, pangkalnya bergulung di poros engsel.
			_beam("iron", center - Vector3(hinge * length * 0.5, 0, 0), Vector3(height * 1.1, height * 1.1, z * 0.22), 0.008,
				Basis(Vector3.BACK, PI * 0.25))
			_rod("iron", Vector3(edge - hinge * 0.02, y * ratio - height, front), Vector3(edge - hinge * 0.02, y * ratio + height, front),
				0.022, 0.022, 8)
			_tint = STEEL * 0.8
			for nail: int in 3:
				_beam("iron", center + Vector3(length * (nail - 1) * 0.36, 0, direction * z * 0.13), Vector3.ONE * 0.028, 0.008)


## Daun pintu besar atau tutup palka: papan saja, karena besinya sudah node sendiri.
func _detail_leaf(x: float, y: float, z: float) -> void:
	_planking(Vector3.ZERO, Vector3.RIGHT, Vector3.UP, Vector2(x, y), z * 0.96, 0.26)
	_tint = Color(0.16, 0.11, 0.08)
	_add_box("plain", Vector3.ZERO, Vector3(x - 0.02, y - 0.02, z * 0.5))


func _detail_pole(bottom: float, top: float, height: float) -> void:
	_tint = _shade(Color(0.95, 0.95, 0.95), 0.05)
	_turned("wood", Transform3D.IDENTITY, _pole_profile(bottom, top, height), 10, 1.0, true, func(angle: float) -> float:
		return 1.0 - 0.05 * absf(sin(angle * 2.5 + 0.4)))


func _pole_profile(bottom: float, top: float, height: float) -> Array:
	var half: float = height * 0.5
	var edge: float = minf(bottom, height) * 0.16
	return [
		Vector2(0.001, -half), Vector2(maxf(0.001, bottom - edge), -half), Vector2(bottom, -half + edge),
		Vector2(lerpf(bottom, top, 0.5) * 0.98, 0.0), Vector2(maxf(0.001, top), half - edge),
		Vector2(maxf(0.001, top - edge), half), Vector2(0.001, half)]


## Batang pohon atau akar: alur kulitnya tegak mengikuti batang, pangkalnya melebar menjadi kaki akar.
func _detail_trunk(bottom: float, top: float, height: float) -> void:
	var half: float = height * 0.5
	var columns: int = clampi(roundi(bottom * 60.0), 20, 56)
	var rows: int = clampi(roundi(height / 0.3), 5, 22)
	var ridges: float = roundf(maxf(5.0, columns / 5.0))
	var waist: float = lerpf(bottom, top, 0.3) * 0.98 if height > bottom * 4.0 else bottom
	_tint = Color(0.8, 0.68, 0.6)
	_add_grid(_get_tool("wood"), rows, columns, func(v: float, u: float) -> Vector3:
		var angle: float = u * TAU
		var y: float = lerpf(-half, half, v)
		var bend: float = _noise.get_noise_1d(y * 30.0) * 0.35
		var groove: float = pow(absf(sin(angle * ridges * 0.5 + bend)), 0.5)
		var toes: float = 0.5 + 0.5 * sin(angle * 5.0 + 0.6)
		var foot: float = exp(-v * height * 5.0) * (0.45 + 0.55 * toes)
		var knob: float = _noise.get_noise_3d(cos(angle) * 40.0, y * 25.0, sin(angle) * 40.0)
		var radius: float = lerpf(lerpf(waist, top, v), bottom, foot) * (0.86 + 0.12 * groove + 0.05 * knob)
		return Vector3(cos(angle) * radius, y, sin(angle) * radius), true)
	_tint = Color(0.92, 0.9, 0.86)
	_disc("log_end", _at(0, half - 0.005, 0), maxf(0.01, top * 0.93), 14)
	_disc("log_end", _at(0, -half + 0.005, 0, Basis(Vector3.RIGHT, PI)), waist * 0.9, 14)


# --- Tembok ---

func _detail_masonry(x: float, y: float, z: float) -> void:
	var small: float = minf(minf(x, z), y * 2.0)
	var stone: Vector2 = Vector2(0.52, 0.27) if small > 0.5 else Vector2(0.34, 0.2)
	# Dinding panjang peta memakai batu lebih besar supaya mesh-nya tetap ringan.
	var reach: float = maxf(x, z)
	if reach > 5.0 and y > 1.0:
		stone = Vector2(0.86, 0.44) if reach < 16.0 else Vector2(1.15, 0.52)
	_masonry_box(Vector3(x, y, z), stone)


## Batu kali besar: cerobong, tungku, perapian, pondasi, dan ambang.
func _detail_rubble(x: float, y: float, z: float) -> void:
	var stone: Vector2 = Vector2(0.72, 0.42) if minf(maxf(x, z), 9.0) > 1.3 else Vector2(0.4, 0.27)
	_masonry_box(Vector3(x, y, z), stone, false)


## Pelat batu tebal di puncak tembok.
func _detail_slabs(x: float, y: float, z: float) -> void:
	var is_wide: bool = x >= z
	var length: float = x if is_wide else z
	var count: int = maxi(1, roundi(length / 0.95))
	for index: int in count:
		_tint = _stone_tint(1.0)
		var step: float = length / count
		var at: float = (index + 0.5) * step - length * 0.5
		var size: Vector3 = Vector3(step - 0.012, y - _random.randf_range(0.0, y * 0.12), z) if is_wide else Vector3(x, y, step - 0.012)
		_beam("stone", Vector3(at, 0, 0) if is_wide else Vector3(0, 0, at), size, 0.035, Basis.IDENTITY, 1.0)


func _ring_wall(bottom: float, top: float, height: float, stone: Vector2, coverage: float, key: String = "stone") -> void:
	var rows: int = maxi(1, roundi(height / stone.y))
	var step: float = height / rows
	var count: int = maxi(8, roundi(TAU * maxf(bottom, top) / stone.x))
	for row: int in rows:
		var ratio: float = (row + 0.5) / rows
		var radius: float = lerpf(bottom, top, ratio)
		var lean: Vector3 = Vector3(bottom - top, height, 0).normalized()
		for index: int in count:
			var angle: float = TAU * (index + (0.5 if row % 2 == 0 else 0.0)) / count
			var out: Vector3 = Vector3(cos(angle), 0, sin(angle))
			if coverage < 1.0 and _noise.get_noise_3dv((out * radius + Vector3.UP * ratio * height) * 55.0) < 1.0 - coverage * 2.0:
				continue
			_tint = _stone_tint(ratio * height)
			if coverage < 1.0:
				_tint = _shade(BRICK, 0.15)
			elif key == "shape":
				_tint = Color.WHITE
			var side: Vector3 = Vector3(sin(angle), 0, -cos(angle))
			var up: Vector3 = (Vector3.UP * lean.y - out * lean.x).normalized()
			var half: float = radius * tan(PI / count)
			_block(key, out * (radius - _random.randf_range(0.0, 0.015)) + Vector3.UP * ((row + 0.5) * step - height * 0.5),
				side, up, Vector2(half, step * 0.5) - Vector2.ONE * 0.007, 0.05, minf(0.03, step * 0.16))


## Tembok bundar tertutup di atas: menara, pondasi kincir, alas batu.
func _detail_drum(bottom: float, top: float, height: float) -> void:
	_ring_wall(bottom, top, height, Vector2(0.5, 0.27) if maxf(bottom, top) > 0.6 else Vector2(0.3, 0.24), 1.0)
	_tint = MORTAR
	_turned("plain", Transform3D.IDENTITY, [
		Vector2(bottom - 0.045, -height * 0.5), Vector2(top - 0.045, height * 0.5 - 0.02)], 24)
	_tint = STONES[1]
	_disc("stone", _at(0, height * 0.5 - 0.02, 0), top - 0.02, 24)


## Tembok bundar bercat; warnanya dari scene.
func _detail_painted(bottom: float, top: float, height: float) -> void:
	_ring_wall(bottom, top, height, Vector2(0.4, 0.2), 1.0, "shape")
	_turned("shape", Transform3D.IDENTITY, [
		Vector2(bottom - 0.025, -height * 0.5), Vector2(top - 0.025, height * 0.5)], 28)


## Dinding plester: mukanya bergelombang halus, dan di beberapa tempat plesternya lepas sampai batanya terlihat.
func _detail_plaster(x: float, y: float, z: float) -> void:
	var size: Vector3 = Vector3(x, y, z)
	_tint = Color.WHITE
	_warped_box("plaster", size, 0.35, 0.018, 0.03)
	for face: Array in [
			[Vector3(0, 0, z * 0.5), Vector3.RIGHT, x], [Vector3(0, 0, -z * 0.5), Vector3.LEFT, x],
			[Vector3(x * 0.5, 0, 0), Vector3.FORWARD, z], [Vector3(-x * 0.5, 0, 0), Vector3.BACK, z]]:
		for patch: int in clampi(roundi(face[2] * 0.3), 0, 2):
			_bare_bricks(face[0], face[1], Vector2(face[2], y))


func _bare_bricks(center: Vector3, side: Vector3, size: Vector2) -> void:
	var brick: Vector2 = Vector2(0.2, 0.1)
	var middle: Vector2 = Vector2(
		_random.randf_range(-0.4, 0.4) * size.x, (_random.randf_range(-0.42, 0.42)) * size.y)
	var out: Vector3 = side.cross(Vector3.UP)
	for row: int in _random.randi_range(2, 4):
		var shift: float = _random.randf_range(-0.12, 0.12)
		for column: int in _random.randi_range(1, 3):
			var at: Vector2 = middle + Vector2((column - 1) * brick.x + shift, row * brick.y)
			if absf(at.x) > size.x * 0.5 - brick.x or absf(at.y) > size.y * 0.5 - brick.y:
				continue
			_tint = _shade(BRICK, 0.16)
			_block("stone", center + side * at.x + Vector3.UP * at.y + out * 0.006, side, Vector3.UP,
				brick * 0.5 - Vector2.ONE * 0.007, 0.04, 0.012)


## Seperti `plaster`, ditambah rangka kayu di sudut, bawah atap, dan sisi sampingnya.
func _detail_framed(x: float, y: float, z: float) -> void:
	_detail_plaster(x, y, z)
	var half: Vector3 = Vector3(x, y, z) * 0.5
	var post: float = 0.17
	for corner: Vector2 in [Vector2(-1, -1), Vector2(1, -1), Vector2(1, 1), Vector2(-1, 1)]:
		_timber(Vector3(corner.x * (half.x - post * 0.36), 0, corner.y * (half.z - post * 0.36)), Vector3(post, y, post))
	for direction: float in [-1.0, 1.0]:
		_timber(Vector3(0, half.y - 0.08, direction * (half.z - 0.03)), Vector3(x, 0.15, 0.12))
		var face: float = direction * (half.x - 0.02)
		_timber(Vector3(face, half.y - 0.08, 0), Vector3(0.1, 0.15, z))
		_timber(Vector3(face, 0.02, 0), Vector3(0.1, 0.13, z))
		_timber(Vector3(face, 0, 0), Vector3(0.1, y, 0.13))
		for tilt: float in [-1.0, 1.0]:
			var length: float = y * 0.46
			_timber(Vector3(face, y * 0.25, tilt * z * 0.24), Vector3(0.08, length, 0.1), Basis(Vector3.RIGHT, tilt * 0.62))


func _timber(center: Vector3, size: Vector3, turn: Basis = Basis.IDENTITY) -> void:
	_tint = _shade(TIMBER, 0.08)
	_beam("wood", center, size, 0.016, turn, 1.0)


## Kotak yang mukanya dibagi petak dan digeser noise ke dalam; tepinya membulat selebar `edge`.
func _warped_box(key: String, size: Vector3, cell: float, depth: float, edge: float, along: Vector3 = Vector3.RIGHT) -> void:
	var half: Vector3 = size * 0.5
	for axis: int in 3:
		var first: int = (axis + 1) % 3
		var second: int = (axis + 2) % 3
		var columns: int = maxi(2, roundi(size[first] / cell) + 1)
		var rows: int = maxi(2, roundi(size[second] / cell) + 1)
		for direction: float in [1.0, -1.0]:
			_sheet(key, columns, rows, func(u: float, v: float) -> Vector3:
				var point: Vector3 = Vector3.ZERO
				point[axis] = half[axis] * direction
				point[first] = lerpf(-half[first], half[first], _edge_ratio(u, columns, edge / size[first]))
				point[second] = lerpf(-half[second], half[second], _edge_ratio(v, rows, edge / size[second]))
				return _worn(point, half, depth, edge), direction * _unit(axis))


## Kolom pertama dan terakhir selebar tepi yang membulat, sisanya rata.
func _edge_ratio(ratio: float, count: int, edge: float) -> float:
	var index: int = roundi(ratio * count)
	if index == 0 or index == count:
		return float(index > 0)
	return lerpf(edge, 1.0 - edge, float(index - 1) / maxi(1, count - 2))


func _worn(point: Vector3, half: Vector3, depth: float, edge: float) -> Vector3:
	var inner: Vector3 = point.clamp(-half + Vector3.ONE * edge, half - Vector3.ONE * edge)
	var away: Vector3 = point - inner
	if away.length() > 0.0001:
		point = inner + away.normalized() * edge
	var dent: float = depth * (0.5 + 0.5 * _noise.get_noise_3dv(point * 60.0))
	return point - (point / half).normalized() * dent


## Batu alam untuk tebing dan mulut gua: bertingkat, bersudut tidak rata, bahannya dari scene.
func _detail_crag(x: float, y: float, z: float) -> void:
	var half: Vector3 = Vector3(x, y, z) * 0.5
	var cell: float = clampf(minf(x, minf(y, z)) * 0.24, 0.22, 0.55)
	var depth: float = minf(x, minf(y, z)) * 0.17
	var jag: Callable = func(point: Vector3) -> Vector3:
		var rough: float = 0.5 + 0.5 * _noise.get_noise_3dv(point * 32.0)
		# Lapisan mendatar membuat tonjolan seperti tebing yang patah.
		var layer: float = 0.5 + 0.5 * _noise.get_noise_2d(roundf(point.y * 2.2) * 70.0, signf(point.x) * 9.0 + signf(point.z) * 31.0)
		var shrink: Vector3 = Vector3.ONE * depth * (rough * 0.65 + layer * 0.35)
		var reach: Vector3 = (point / half).abs()
		var corner: float = maxf(0.0, reach.x + reach.y + reach.z - 1.9) * depth * 0.6
		var result: Vector3 = point - point.sign() * (shrink + Vector3.ONE * corner) * reach * reach
		if point.y <= -half.y + 0.001:
			result.y = -half.y
		return result
	for axis: int in 3:
		var first: int = (axis + 1) % 3
		var second: int = (axis + 2) % 3
		for direction: float in [1.0, -1.0]:
			if axis == 1 and direction < 0.0:
				continue
			var columns: int = maxi(2, roundi(2.0 * half[first] / cell))
			var rows: int = maxi(2, roundi(2.0 * half[second] / cell))
			var points: Array = []
			for row: int in rows + 1:
				for column: int in columns + 1:
					var point: Vector3 = Vector3.ZERO
					point[axis] = half[axis] * direction
					point[first] = lerpf(-half[first], half[first], float(column) / columns)
					point[second] = lerpf(-half[second], half[second], float(row) / rows)
					points.append(jag.call(point))
			_facet_grid(points, columns, rows, direction * _unit(axis))


func _unit(axis: int) -> Vector3:
	var result: Vector3 = Vector3.ZERO
	result[axis] = 1.0
	return result


func _facet_grid(points: Array, columns: int, rows: int, outward: Vector3) -> void:
	for row: int in rows:
		for column: int in columns:
			var a: int = row * (columns + 1) + column
			var b: int = a + columns + 1
			if (row + column) % 2 == 0:
				_facet("shape", [points[a], points[a + 1], points[b + 1]], outward, Vector3.RIGHT)
				_facet("shape", [points[a], points[b + 1], points[b]], outward, Vector3.RIGHT)
			else:
				_facet("shape", [points[a], points[a + 1], points[b]], outward, Vector3.RIGHT)
				_facet("shape", [points[a + 1], points[b + 1], points[b]], outward, Vector3.RIGHT)


## Batu alam: bongkah yang sisi-sisinya terbelah rata, dengan tepi aus dan lumut tipis di atasnya.
func _detail_boulder(radius: float, height: float) -> void:
	var cuts: Array[Vector4] = []
	for index: int in 15:
		var turn: float = index * 2.39996 + _random.randf_range(-0.3, 0.3)
		var lift: float = lerpf(-0.75, 0.95, (index + 0.5) / 15.0)
		var flat: float = sqrt(1.0 - lift * lift)
		cuts.append(Vector4(cos(turn) * flat, lift, sin(turn) * flat, _random.randf_range(0.76, 0.92)))
	var columns: int = 22
	var rows: int = 12
	var place: Callable = func(column: int, row: int) -> Vector3:
		var tilt: float = lerpf(-PI * 0.5, PI * 0.5, float(row) / rows)
		var angle: float = TAU * (column % columns) / columns
		var way: Vector3 = Vector3(cos(angle) * cos(tilt), sin(tilt), sin(angle) * cos(tilt))
		var reach: float = 1.0
		for cut: Vector4 in cuts:
			var facing: float = way.dot(Vector3(cut.x, cut.y, cut.z))
			if facing > 0.05:
				reach = minf(reach, cut.w / facing)
		reach += 0.025 * _noise.get_noise_3dv(way * 160.0)
		return way * Vector3(radius, height * 0.5, radius) * reach
	var base: Color = STONES[_random.randi() % STONES.size()] * 0.9
	for row: int in rows:
		for column: int in columns:
			var face: Array = [place.call(column, row), place.call(column + 1, row), place.call(column + 1, row + 1), place.call(column, row + 1)]
			var middle: Vector3 = (face[0] + face[2]) * 0.5
			var normal: Vector3 = (face[2] - face[0]).cross(face[3] - face[1]).normalized()
			_tint = base * (0.97 + 0.12 * _noise.get_noise_3dv(middle * 60.0 / maxf(radius, 0.1)))
			var moss: float = smoothstep(0.55, 0.95, absf(normal.y)) * smoothstep(0.05, 0.35, _noise.get_noise_3dv(middle * 50.0)) * float(middle.y > 0.0)
			_tint = _tint.lerp(MOSS * 0.8, moss * 0.45)
			_facet("stone", face, middle, Vector3.RIGHT)


## Balok berbahan khusus dari scene: batu nisan, besi, tiang bercat.
func _detail_chamfer(x: float, y: float, z: float) -> void:
	var least: float = minf(x, minf(y, z))
	_beam("shape", Vector3.ZERO, Vector3(x, y, z), clampf(least * 0.14, 0.004, 0.05), Basis.IDENTITY, 1.2)


# --- Atap ---

## Genteng menurun ke arah +Z (`s`) atau -Z (`n`) setempat.
func _detail_tiles_red_s(x: float, y: float, z: float) -> void: _tile_roof("red", x, y, z, 1.0)
func _detail_tiles_red_n(x: float, y: float, z: float) -> void: _tile_roof("red", x, y, z, -1.0)
func _detail_tiles_slate_s(x: float, y: float, z: float) -> void: _tile_roof("slate", x, y, z, 1.0)
func _detail_tiles_slate_n(x: float, y: float, z: float) -> void: _tile_roof("slate", x, y, z, -1.0)
func _detail_tiles_purple_s(x: float, y: float, z: float) -> void: _tile_roof("purple", x, y, z, 1.0)
func _detail_tiles_purple_n(x: float, y: float, z: float) -> void: _tile_roof("purple", x, y, z, -1.0)


func _tile_roof(paint: String, x: float, y: float, z: float, down: float) -> void:
	var rows: int = maxi(2, roundi(z / 0.27))
	var columns: int = maxi(4, roundi(x / 0.27))
	var pitch: float = z / rows
	var width: float = x / columns
	var is_round: bool = paint != "slate"
	for row: int in rows:
		var stagger: float = 0.5 if row % 2 == 1 else 0.0
		for column: int in range(-1 if stagger > 0.0 else 0, columns):
			var left: float = maxf(-x * 0.5, -x * 0.5 + (column + stagger) * width)
			var right: float = minf(x * 0.5, -x * 0.5 + (column + stagger + 1.0) * width)
			if right - left < width * 0.2:
				continue
			_tint = _shade(TILE_COLORS[paint], 0.16)
			if _random.randf() < 0.05:
				_tint = _tint.lerp(Color(0.4, 0.44, 0.22), 0.5)
			var high: float = -z * 0.5 + row * pitch
			var low: float = high + pitch * 1.22 + _random.randf_range(-0.012, 0.012)
			_tile(left, right, high, minf(low, z * 0.5 + 0.03), y * 0.5, down, is_round)
	# Reng dan papan di bawahnya, terlihat dari sisi dan bawah tritisan.
	_tint = Color(0.62, 0.58, 0.56)
	_beam("wood", Vector3(0, -y * 0.12, 0), Vector3(x - 0.02, y * 0.5, z), 0.01)
	for index: int in maxi(3, roundi(x / 0.6)):
		var count: int = maxi(3, roundi(x / 0.6))
		_tint = _shade(TIMBER * 0.9, 0.06)
		_beam("wood", Vector3(lerpf(-x * 0.5 + 0.15, x * 0.5 - 0.15, float(index) / (count - 1)), -y * 0.55, down * 0.01),
			Vector3(0.09, y * 0.45, z - 0.03), 0.01)


func _tile(left: float, right: float, high: float, low: float, top: float, down: float, is_round: bool) -> void:
	var steps: int = 4 if is_round else 1
	var lift: float = 0.045 if is_round else 0.0
	var thickness: float = 0.038
	var shift: Vector2 = Vector2(_random.randf(), _random.randf())
	var upper: Array = []
	var lower: Array = []
	var inset: float = 0.004
	for index: int in steps + 1:
		var ratio: float = float(index) / steps
		var bulge: float = sin(ratio * PI) * lift
		var x: float = lerpf(left + inset, right - inset, ratio)
		upper.append(Vector3(x, top - 0.035 + bulge * 0.7, high * down))
		# Ujung bawah genteng datar dipotong membulat di kedua sudutnya.
		lower.append(Vector3(x, top + 0.01 + bulge, low * down))
	var along: Vector3 = Vector3.BACK * down
	for index: int in steps:
		_facet("tile", [upper[index], upper[index + 1], lower[index + 1], lower[index]], Vector3.UP, along, shift)
		_facet("tile", [lower[index], lower[index + 1], lower[index + 1] + Vector3.DOWN * thickness,
			lower[index] + Vector3.DOWN * thickness], along, Vector3.RIGHT, shift)
	for side: int in [0, steps]:
		_facet("tile", [upper[side], lower[side], lower[side] + Vector3.DOWN * thickness, upper[side] + Vector3.DOWN * thickness],
			Vector3.LEFT if side == 0 else Vector3.RIGHT, along, shift)


func _detail_cone_red(bottom: float, height: float) -> void: _cone_roof("red", bottom, height)
func _detail_cone_slate(bottom: float, height: float) -> void: _cone_roof("slate", bottom, height)


func _cone_roof(paint: String, radius: float, height: float) -> void:
	var slope: float = Vector2(radius, height).length()
	var rows: int = maxi(3, roundi(slope / 0.27))
	for row: int in rows:
		var high: float = float(row) / rows
		var low: float = minf(1.03, (row + 1.25) / rows)
		var count: int = maxi(6, roundi(TAU * radius * low / 0.27))
		for index: int in count:
			_tint = _shade(TILE_COLORS[paint], 0.16)
			var points: Array = []
			for corner: Vector2 in [Vector2(0, high), Vector2(1, high), Vector2(1, low), Vector2(0, low)]:
				var angle: float = TAU * (index + (0.5 if row % 2 == 1 else 0.0) + lerpf(0.02, 0.98, corner.x)) / count
				var raised: float = 0.03 if corner.y == low else 0.0
				points.append(Vector3(cos(angle), 0, sin(angle)) * maxf(0.01, radius * corner.y + raised * 0.5)
					+ Vector3.UP * (height * (0.5 - corner.y) + raised))
			var out: Vector3 = (points[2] + points[3]) * 0.5
			out = Vector3(out.x, 0, out.z).normalized()
			_facet("tile", points, out + Vector3.UP * 0.4, out)
			_facet("tile", [points[2], points[3], points[3] + Vector3.DOWN * 0.04, points[2] + Vector3.DOWN * 0.04], out, Vector3.UP)
	_tint = TILE_COLORS[paint] * 0.55
	_turned("plain", Transform3D.IDENTITY, [
		Vector2(0.01, -height * 0.5), Vector2(radius * 0.97, -height * 0.5), Vector2(0.01, height * 0.5 - 0.03)], 20)
	_tint = BRONZE
	_ball("bronze", Transform3D(Basis.from_scale(Vector3.ONE * 0.045), Vector3.UP * (height * 0.5 + 0.035)))


## Atap jerami berlapis; tepi bawah tiap lapis tidak rata.
func _detail_thatch_s(x: float, y: float, z: float) -> void: _thatch(x, y, z, 1.0)
func _detail_thatch_n(x: float, y: float, z: float) -> void: _thatch(x, y, z, -1.0)


func _thatch(x: float, y: float, z: float, down: float) -> void:
	var rows: int = maxi(3, roundi(z / 0.42))
	var columns: int = roundi(x / 0.11)
	_tint = Color.WHITE
	for row: int in rows:
		var high: float = -z * 0.5 + z * row / rows
		var low: float = high + z / rows * 1.12
		var edge: Array[Vector2] = []
		for column: int in columns + 1:
			edge.append(Vector2(_random.randf_range(-0.06, 0.05), _random.randf_range(-0.015, 0.02)))
		for column: int in columns:
			var a: float = lerpf(-x * 0.5, x * 0.5, float(column) / columns)
			var b: float = lerpf(-x * 0.5, x * 0.5, float(column + 1) / columns)
			var top_a: Vector3 = Vector3(a, y * 0.5 - 0.03, high * down)
			var top_b: Vector3 = Vector3(b, y * 0.5 - 0.03, high * down)
			var low_a: Vector3 = Vector3(a, y * 0.5 + 0.05 + edge[column].y, (low + edge[column].x) * down)
			var low_b: Vector3 = Vector3(b, y * 0.5 + 0.05 + edge[column + 1].y, (low + edge[column + 1].x) * down)
			_facet("thatch", [top_a, top_b, low_b, low_a], Vector3.UP, Vector3.BACK)
			_facet("thatch", [low_a, low_b, low_b + Vector3.DOWN * 0.09, low_a + Vector3.DOWN * 0.09], Vector3.BACK * down, Vector3.UP)
	_beam("thatch", Vector3(0, -y * 0.1, 0), Vector3(x, y * 0.9, z), 0.03)


## Atap hangus: papan melintang yang patah dan sebagian hilang.
func _detail_ruin_s(x: float, y: float, z: float) -> void: _ruined_roof(x, y, z, 1.0)
func _detail_ruin_n(x: float, y: float, z: float) -> void: _ruined_roof(x, y, z, -1.0)


func _ruined_roof(x: float, y: float, z: float, down: float) -> void:
	_tint = Color.WHITE
	var count: int = roundi(x / 0.24)
	for index: int in count:
		var length: float = z * (1.0 if _random.randf() < 0.7 else _random.randf_range(0.72, 0.95))
		var at: float = (index + 0.5) * x / count - x * 0.5
		_beam("shape", Vector3(at, _random.randf_range(0.0, y * 0.25), down * (length - z) * 0.5),
			Vector3(x / count - 0.015, y * 0.4, length), 0.012, Basis(Vector3.UP, _random.randf_range(-0.012, 0.012)))
	_add_box("shape", Vector3(0, -y * 0.22, 0), Vector3(x, y * 0.4, z * 0.97))


# --- Segitiga di bawah atap: lebar, tinggi, panjang (sumbu Z) ---

func _gable_core(key: String, w: float, h: float, d: float) -> void:
	for direction: float in [1.0, -1.0]:
		_facet(key, [Vector3(-w * 0.5, -h * 0.5, d * 0.5 * direction), Vector3(w * 0.5, -h * 0.5, d * 0.5 * direction),
			Vector3(0, h * 0.5, d * 0.5 * direction)], Vector3.BACK * direction, Vector3.RIGHT)
		_facet(key, [Vector3(w * 0.5 * direction, -h * 0.5, d * 0.5), Vector3(w * 0.5 * direction, -h * 0.5, -d * 0.5),
			Vector3(0, h * 0.5, -d * 0.5), Vector3(0, h * 0.5, d * 0.5)], Vector3(direction, 0.5, 0), Vector3.BACK)


func _detail_gable_plaster(w: float, h: float, d: float) -> void:
	_tint = Color.WHITE
	_gable_core("plaster", w, h, d)
	var tilt: float = atan2(h, w * 0.5)
	for direction: float in [1.0, -1.0]:
		var face: float = direction * (d * 0.5 + 0.005)
		_timber(Vector3(0, -h * 0.5 + 0.09, face), Vector3(w * 0.94, 0.15, 0.1))
		_timber(Vector3(0, -0.08, face), Vector3(0.14, h * 0.82, 0.08))
		_timber(Vector3(0, -h * 0.08, face), Vector3(w * 0.5, 0.11, 0.07))
		for side: float in [-1.0, 1.0]:
			_timber(Vector3(side * w * 0.17, -h * 0.29, face), Vector3(0.1, h * 0.36, 0.06), Basis(Vector3.BACK, side * (PI * 0.5 - tilt)))


func _detail_gable_wood(w: float, h: float, d: float) -> void:
	_tint = Color(0.5, 0.46, 0.44)
	_gable_core("wood", w, h, d - 0.06)
	_gable_rows(w, h, d, 0.2, false)


func _detail_gable_stone(w: float, h: float, d: float) -> void:
	_tint = MORTAR
	_gable_core("plain", w, h, d - 0.06)
	_gable_rows(w, h, d, 0.27, true)


func _gable_rows(w: float, h: float, d: float, step: float, is_stone: bool) -> void:
	var rows: int = maxi(1, roundi(h / step))
	for row: int in rows:
		var height: float = h / rows
		var y: float = (row + 0.5) * height - h * 0.5
		var width: float = w * (1.0 - (row + 0.7) / rows)
		if width < 0.15:
			continue
		for direction: float in [1.0, -1.0]:
			if is_stone:
				_masonry(Vector3(0, y, direction * d * 0.5), Vector3.RIGHT * direction, Vector3.UP, Vector2(width, height), Vector2(0.5, height))
			else:
				_tint = _shade(Color.WHITE, 0.12)
				_beam("wood", Vector3(0, y, direction * (d * 0.5 - 0.02)), Vector3(width, height - 0.01, 0.045), 0.012)


# --- Jendela ---

func _detail_window(x: float, y: float, z: float) -> void:
	_tint = Color.WHITE
	_add_box("glow", Vector3.ZERO, Vector3(x, y, z * 0.7))
	# Kisi timah tipis di depan kacanya.
	_tint = Color(0.3, 0.2, 0.13)
	for direction: float in [1.0, -1.0]:
		for ratio: float in [-0.25, 0.25]:
			_beam("wood", Vector3(x * ratio, 0, direction * z * 0.42), Vector3(0.018, y, 0.02), 0.004)
			_beam("wood", Vector3(0, y * ratio, direction * z * 0.42), Vector3(x, 0.018, 0.02), 0.004)


## Jendela dengan sepasang daun penutup yang terbuka di sampingnya.
func _detail_shuttered(x: float, y: float, z: float) -> void:
	_detail_window(x, y, z)
	var width: float = minf(0.34, x * 0.42)
	for side: float in [-1.0, 1.0]:
		var middle: Vector3 = Vector3(side * (x * 0.5 + 0.06 + width * 0.5), 0, 0.02)
		_planking(middle, Vector3.RIGHT, Vector3.UP, Vector2(width, y), 0.05, 0.11, SHUTTER)
		for ratio: float in [-0.32, 0.32]:
			_tint = _shade(SHUTTER * 0.82, 0.05)
			_beam("wood", middle + Vector3(0, y * ratio, 0.03), Vector3(width * 0.94, 0.07, 0.03), 0.006)


# --- Kain ---

func _detail_pillow(x: float, y: float, z: float) -> void:
	_cushion(x, y, z, 5.0 if maxf(x, z) > 0.8 else 3.2)


func _cushion(x: float, y: float, z: float, power: float) -> void:
	_tint = Color.WHITE
	var rows: int = 8
	_add_grid(_get_tool("shape"), 28, rows, func(u: float, v: float) -> Vector3:
		var tilt: float = lerpf(-PI * 0.5, PI * 0.5, v)
		var reach: float = pow(maxf(0.0, cos(tilt)), 0.35)
		var edge: Vector2 = _rounded(u * TAU - PI * 0.5, Vector2(x, z) * 0.5 * reach, power)
		var wrinkle: float = 1.0 + 0.06 * _noise.get_noise_2d(edge.x * 180.0, edge.y * 180.0)
		return Vector3(edge.x, sin(tilt) * y * 0.5 * wrinkle, edge.y), false)


## Selimut: menggembung di atas, tepinya jatuh di kedua sisi ranjang.
func _detail_blanket(x: float, y: float, z: float) -> void:
	_tint = Color.WHITE
	var drop: float = y * 1.7
	var half: float = x * 0.5
	var profile: Array[Vector2] = [
		Vector2(-half - 0.015, -drop), Vector2(-half - 0.03, -drop * 0.4), Vector2(-half, y * 0.25), Vector2(-half * 0.88, y * 0.5),
		Vector2(-half * 0.45, y * 0.62), Vector2(0, y * 0.56), Vector2(half * 0.45, y * 0.62), Vector2(half * 0.88, y * 0.5),
		Vector2(half, y * 0.25), Vector2(half + 0.03, -drop * 0.4), Vector2(half + 0.015, -drop)]
	var rows: int = 14
	_sheet("shape", profile.size() - 1, rows, func(u: float, v: float) -> Vector3:
		var point: Vector2 = profile[roundi(u * (profile.size() - 1))]
		var fold: float = _noise.get_noise_2d(point.x * 150.0, v * z * 150.0) * 0.02 + 0.012 * sin(v * z * 14.0) * absf(point.x) / half
		var end: float = y * 0.5 * (pow(absf(v * 2.0 - 1.0), 10.0))
		return Vector3(point.x + signf(point.x) * fold * float(point.y < 0.0), point.y + fold * float(point.y > 0.0) - end * float(point.y > 0.0),
			(v - 0.5) * z), Vector3.UP)
	# Lipatan tepi atasnya.
	_rod("shape", Vector3(-half * 0.94, y * 0.42, -z * 0.5 + 0.02), Vector3(half * 0.94, y * 0.42, -z * 0.5 + 0.02), 0.035, 0.035, 8)


## Kain gantung: panji dan umbul-umbul, sisi atasnya tetap lurus.
func _detail_banner(x: float, y: float, z: float) -> void:
	_tint = Color.WHITE
	for direction: float in [1.0, -1.0]:
		_sheet("shape", 12, 8, func(u: float, v: float) -> Vector3:
			var sway: float = sin(u * TAU * 1.5 + v * 1.2) * 0.035 * smoothstep(0.0, 0.5, v)
			var hem: float = 0.06 * absf(sin(u * PI * 2.0)) * float(v > 0.99)
			return Vector3((u - 0.5) * x, (0.5 - v) * y - hem, sway + direction * minf(z, 0.02) * 0.5), Vector3.BACK * direction)


## Atap kain kios: bergaris, kendur di tengah, dengan rumbai di tepi depan.
func _detail_awning(x: float, y: float, z: float) -> void:
	var stripes: int = roundi(x / 0.3)
	for index: int in stripes:
		var left: float = float(index) / stripes
		_tint = Color(0.93, 0.88, 0.76) if index % 2 == 0 else Color(0.7, 0.25, 0.2)
		for direction: float in [1.0, -1.0]:
			_sheet("cloth", 3, 8, func(u: float, v: float) -> Vector3:
				var along: float = left + u / stripes
				var sag: float = 0.09 * sin(v * PI) + 0.03 * sin(along * PI)
				return Vector3((along - 0.5) * x, y * 0.5 - sag + direction * 0.008, (v - 0.5) * z), Vector3.UP * direction)
			_sheet("cloth", 6, 2, func(u: float, v: float) -> Vector3:
				var along: float = left + u / stripes
				var drop: float = 0.1 + 0.08 * sin(u * PI)
				return Vector3((along - 0.5) * x, y * 0.5 - 0.03 * sin(along * PI) - drop * v, z * 0.5 + 0.01 * direction + 0.015 * v),
				Vector3.BACK * direction)


## Dinding tenda: lipatan tegak di keempat sisinya.
func _detail_drape(x: float, y: float, z: float) -> void:
	_tint = Color.WHITE
	for face: Array in [
			[Vector3(0, 0, z * 0.5), Vector3.RIGHT, x], [Vector3(0, 0, -z * 0.5), Vector3.LEFT, x],
			[Vector3(x * 0.5, 0, 0), Vector3.FORWARD, z], [Vector3(-x * 0.5, 0, 0), Vector3.BACK, z]]:
		var side: Vector3 = face[1]
		var out: Vector3 = side.cross(Vector3.UP)
		var folds: int = maxi(2, roundi(face[2] / 0.38))
		_sheet("shape", folds * 4, 4, func(u: float, v: float) -> Vector3:
			var fold: float = (0.5 - 0.5 * cos(u * TAU * folds)) * 0.05 * (0.5 + 0.5 * v)
			return face[0] + side * (u - 0.5) * face[2] + Vector3.UP * (0.5 - v) * y - out * fold, out)


## Tenda segitiga: punggungnya melendut dan kainnya kendur di antara tiang.
func _detail_tent(w: float, h: float, d: float) -> void:
	_tint = Color.WHITE
	var sides: int = 8
	var surface: Callable = func(side: float, along: float, down: float) -> Vector3:
		var ridge: float = h * 0.5 - 0.05 * h * sin(along * PI)
		var belly: float = 0.045 * w * sin(down * PI) * (0.55 + 0.45 * sin(along * PI))
		return Vector3(
			side * (down * w * 0.5 - belly), lerpf(ridge, -h * 0.5, down) - belly * 0.35, (along - 0.5) * d)
	for side: float in [1.0, -1.0]:
		_sheet("shape", 14, sides, func(u: float, v: float) -> Vector3:
			return surface.call(side, u, v) + Vector3(side * 0.012 * sin(u * PI * 6.0) * v, 0, 0), Vector3(side, 0.5, 0))
		# Jahitan di punggung dan tepi depan.
		for along: float in [0.004, 0.996]:
			for step: int in sides:
				_rod("shape", surface.call(side, along, float(step) / sides), surface.call(side, along, float(step + 1) / sides), 0.02, 0.02, 5)
	for direction: float in [1.0, -1.0]:
		var along: float = 1.0 if direction > 0.0 else 0.0
		for step: int in sides:
			_facet("shape", [surface.call(-1.0, along, float(step) / sides), surface.call(1.0, along, float(step) / sides),
				surface.call(1.0, along, float(step + 1) / sides), surface.call(-1.0, along, float(step + 1) / sides)],
				Vector3.BACK * direction, Vector3.RIGHT)


## Tenda di tanah: ditambah tali dan pasak di kedua sisinya.
func _detail_camptent(w: float, h: float, d: float) -> void:
	_detail_tent(w, h, d)
	for side: float in [1.0, -1.0]:
		for along: float in [-0.4, 0.0, 0.4]:
			var peg: Vector3 = Vector3(side * (w * 0.5 + 0.22), -h * 0.5 + 0.03, along * d)
			_tint = Color(0.85, 0.78, 0.62)
			_rod("rope", Vector3(side * w * 0.36, -h * 0.2, along * d), peg, 0.011, 0.011, 5)
			_tint = Color(0.8, 0.76, 0.72)
			_rod("wood", peg + Vector3(side * 0.03, -0.05, 0), peg + Vector3(-side * 0.02, 0.09, 0), 0.02, 0.026, 6)


# --- Logam dan isi rak ---

## Tiang besi bercincin: lampu jalan.
func _detail_post(bottom: float, top: float, height: float) -> void:
	var half: float = height * 0.5
	var profile: Array = [Vector2(0.001, -half), Vector2(bottom * 1.9, -half), Vector2(bottom * 1.9, -half + 0.05), Vector2(bottom * 1.25, -half + 0.13)]
	for ratio: float in [0.12, 0.5, 0.86]:
		var y: float = lerpf(-half, half, ratio)
		var radius: float = lerpf(bottom, top, ratio)
		profile.append_array([Vector2(radius, y - 0.05), Vector2(radius * 1.45, y - 0.025), Vector2(radius * 1.45, y + 0.025), Vector2(radius, y + 0.05)])
	profile.append_array([Vector2(top, half - 0.08), Vector2(top * 1.7, half - 0.02), Vector2(top * 1.7, half), Vector2(0.001, half)])
	_tint = Color.WHITE
	_turned("shape", Transform3D.IDENTITY, profile, 12)


func _detail_books(x: float, y: float, z: float) -> void:
	var at: float = -x * 0.5
	while at < x * 0.5 - 0.03:
		var width: float = minf(_random.randf_range(0.035, 0.07), x * 0.5 - at)
		var height: float = y * _random.randf_range(0.76, 1.0)
		var depth: float = z * _random.randf_range(0.82, 1.0)
		_tint = _shade(BOOKS[_random.randi() % BOOKS.size()], 0.1)
		_beam("plain", Vector3(at + width * 0.5, (height - y) * 0.5, (z - depth) * 0.5), Vector3(width - 0.004, height, depth), 0.006)
		_tint = Color(0.85, 0.68, 0.32)
		for ratio: float in [0.25, 0.75]:
			_add_box("plain", Vector3(at + width * 0.5, height * ratio - y * 0.5, z * 0.5), Vector3(width - 0.012, 0.012, 0.006))
		_tint = Color(0.92, 0.86, 0.72)
		_add_box("plain", Vector3(at + width * 0.5, height - y * 0.5, (z - depth) * 0.5 - 0.004), Vector3(width - 0.016, 0.006, depth - 0.02))
		at += width


func _detail_jar_red(radius: float, height: float) -> void: _jar(TILE_COLORS["red"], radius, height)
func _detail_jar_slate(radius: float, height: float) -> void: _jar(TILE_COLORS["slate"], radius, height)
func _detail_jar_gold(radius: float, height: float) -> void: _jar(Color(0.82, 0.62, 0.28), radius, height)


func _jar(paint: Color, radius: float, height: float) -> void:
	var half: float = height * 0.5
	_tint = paint
	_turned("plain", Transform3D.IDENTITY, [
		Vector2(0.001, -half), Vector2(radius * 0.68, -half), Vector2(radius * 0.96, -half * 0.45), Vector2(radius, half * 0.05),
		Vector2(radius * 0.86, half * 0.45), Vector2(radius * 0.56, half * 0.66), Vector2(radius * 0.7, half * 0.78), Vector2(radius * 0.7, half * 0.84)], 16)
	_tint = Color(0.62, 0.46, 0.3)
	_turned("wood", Transform3D.IDENTITY, [Vector2(radius * 0.6, half * 0.8), Vector2(radius * 0.6, half), Vector2(0.001, half)], 12)


func _detail_loaf(radius: float, height: float) -> void:
	_tint = Color(0.74, 0.46, 0.2)
	_turned("plain", Transform3D.IDENTITY, [
		Vector2(0.001, -height * 0.42), Vector2(radius * 0.86, -height * 0.4), Vector2(radius, -height * 0.12), Vector2(radius * 0.9, height * 0.2),
		Vector2(radius * 0.58, height * 0.44), Vector2(0.001, height * 0.5)], 16)
	for index: int in 3:
		_tint = Color(0.95, 0.8, 0.52)
		var x: float = (index - 1) * radius * 0.5
		_beam("plain", Vector3(x, height * (0.47 - 0.14 * absf(index - 1.0)), 0), Vector3(radius * 0.12, 0.02, radius), 0.005, Basis(Vector3.UP, 0.4))


func _detail_pumpkin(radius: float, height: float) -> void:
	_tint = Color(0.88, 0.5, 0.16)
	var profile: Array = []
	for index: int in 9:
		var angle: float = lerpf(-PI * 0.5, PI * 0.5, index / 8.0)
		profile.append(Vector2(maxf(0.004, pow(cos(angle), 0.7) * radius), sin(angle) * height * 0.44 - height * 0.04 * float(index == 8)))
	_turned("plain", Transform3D.IDENTITY, profile, 36, 1.0, false, func(angle: float) -> float: return 0.86 + 0.14 * absf(sin(angle * 4.5)))
	_tint = Color(0.32, 0.42, 0.16)
	_tube("plain", [Vector3(0, height * 0.34, 0), Vector3(0.01, height * 0.52, 0), Vector3(0.035, height * 0.6, 0.01)], [radius * 0.16, radius * 0.1, radius * 0.1], 6)


# --- Dinding dalam ruangan, sumur, kincir, dan parit ---

## Panel kayu di kaki dinding: papan tegak, lis atas, dan papan kaki.
func _detail_wainscot(x: float, y: float, z: float) -> void:
	var is_wide: bool = x >= z
	var length: float = x if is_wide else z
	var depth: float = z if is_wide else x
	var side: Vector3 = Vector3.RIGHT if is_wide else Vector3.BACK
	_planking(Vector3.ZERO, side, Vector3.UP, Vector2(length, y), depth * 0.7, 0.24, Color(0.92, 0.9, 0.88), true)
	_tint = Color(0.2, 0.14, 0.1)
	_add_box("plain", Vector3.ZERO, side * length + Vector3.UP * (y - 0.01) + (Vector3.ONE - side - Vector3.UP) * depth * 0.4)
	for band: Vector2 in [Vector2(y * 0.5 - 0.035, 0.07), Vector2(-y * 0.5 + 0.06, 0.12)]:
		_tint = _shade(Color(0.84, 0.8, 0.78), 0.04)
		_beam("wood", Vector3.UP * band.x, side * length + Vector3.UP * band.y + (Vector3.ONE - side - Vector3.UP) * depth, 0.012)


## Bibir sumur: tembok bundar tanpa tutup.
func _detail_ringwall(bottom: float, top: float, height: float) -> void:
	_ring_wall(bottom, top, height, Vector2(0.42, 0.235), 1.0)
	_tint = MORTAR
	_turned("plain", Transform3D.IDENTITY, [
		Vector2(bottom - 0.045, -height * 0.5), Vector2(top - 0.045, height * 0.5)], 24)


## Daun kincir: kisi-kisi kayu dengan layar terpasang di belakangnya; ujung luarnya dibiarkan terbuka.
func _detail_sail(x: float, y: float, z: float) -> void:
	_tint = Color(0.93, 0.86, 0.72)
	for direction: float in [1.0, -1.0]:
		_sheet("cloth", 6, 14, func(u: float, v: float) -> Vector3:
			var belly: float = sin(PI * u) * (0.5 + 0.5 * absf(sin(PI * v * 6.0))) * 0.05
			return Vector3((u - 0.5) * x * 0.92, lerpf(-0.48, 0.3, v) * y, -z * 0.35 - belly + direction * 0.004), Vector3.BACK * direction)
	for edge: float in [-0.5, 0.0, 0.5]:
		_tint = _shade(Color(0.74, 0.62, 0.54), 0.06)
		_beam("wood", Vector3(edge * (x - 0.045), 0, 0), Vector3(0.05 if edge != 0.0 else 0.035, y, z), 0.008)
	var bars: int = maxi(6, roundi(y / 0.22))
	for index: int in bars + 1:
		_tint = _shade(Color(0.74, 0.62, 0.54), 0.08)
		_beam("wood", Vector3(0, (float(index) / bars - 0.5) * (y - 0.04), z * 0.1), Vector3(x, 0.034, z * 0.7), 0.006)


## Ruas parit: dua tepi tanah miring, dasar berlumpur, dan batu di bibirnya. Ujungnya selalu sama supaya bersambung.
func _detail_canal(x: float, depth: float, z: float) -> void:
	var half: float = z * 0.5
	var profile: Array[Vector2] = [
		Vector2(half + 0.45, 0.022), Vector2(half - 0.06, 0.04), Vector2(half - 0.17, -depth * 0.16),
		Vector2(half - 0.28, -depth * 0.55), Vector2(half - 0.4, -depth * 0.9), Vector2(0.0, -depth)]
	var tints: Array[Color] = [
		Color(0.95, 0.92, 0.85), Color(1.0, 0.95, 0.86), Color(0.86, 0.78, 0.7), Color(0.7, 0.62, 0.56), Color(0.56, 0.5, 0.46)]
	var columns: int = 16
	for side: float in [1.0, -1.0]:
		var place: Callable = func(column: int, row: int) -> Vector3:
			var along: float = float(column) / columns
			var free: float = smoothstep(0.0, 0.15, minf(along, 1.0 - along))
			var wave: float = _noise.get_noise_3d(along * x * 60.0, side * 300.0, row * 55.0) * free
			var at: Vector2 = profile[row]
			var shift: float = wave * (0.16 if row == 0 else 0.13 if row < 5 else 0.0)
			return Vector3((along - 0.5) * x, at.y + (wave * 0.05 if row > 1 else 0.0), side * (at.x + shift))
		for row: int in profile.size() - 1:
			_tint = tints[row]
			for column: int in columns:
				var corners: Array = [
					place.call(column, row), place.call(column + 1, row), place.call(column + 1, row + 1), place.call(column, row + 1)]
				_facet("earth", corners, Vector3(0, 1, -side * 0.6), Vector3.RIGHT)
		for index: int in 5:
			var radius: float = _random.randf_range(0.04, 0.11)
			_tint = STONES[_random.randi_range(0, STONES.size() - 1)]
			var spot: Vector3 = Vector3(
				_random.randf_range(-0.47, 0.47) * x, 0.01, side * (half + _random.randf_range(-0.16, 0.3)))
			_turned("stone", _at(spot.x, spot.y, spot.z, Basis(Vector3.UP, _random.randf() * TAU)), [
				Vector2(0.01, -radius * 0.6), Vector2(radius, -radius * 0.3), Vector2(radius * 0.9, radius * 0.25), Vector2(0.01, radius * 0.55)],
				7, 1.0, false, func(angle: float) -> float: return 0.88 + 0.16 * sin(angle * 2.0 + 0.7))
	for index: int in 5:
		_tint = STONES[1] * 0.8
		var at: float = (index - 2) * x * 0.19 + _random.randf_range(-0.2, 0.2)
		_turned("stone", _at(at, -depth, _random.randf_range(-0.3, 0.3)), [
			Vector2(0.01, -0.02), Vector2(0.09, 0.0), Vector2(0.07, 0.05), Vector2(0.01, 0.07)], 7)


# --- Papan nama, ukiran, dan batu tegak ---

## Papan nama berbingkai yang dipaku di dinding, dengan lambang timbul di tengahnya.
func _sign(x: float, y: float, z: float) -> float:
	_planking(Vector3.ZERO, Vector3.UP, Vector3.LEFT, Vector2(y - 0.04, x - 0.04), z * 0.6, 0.14, Color(0.78, 0.62, 0.5))
	_tint = Color(0.62, 0.52, 0.46)
	for side: float in [-1.0, 1.0]:
		_beam("wood", Vector3(0, side * (y * 0.5 - 0.02), 0), Vector3(x, 0.05, z), 0.01)
		_beam("wood", Vector3(side * (x * 0.5 - 0.02), 0, 0), Vector3(0.05, y, z), 0.01)
	for side: float in [-1.0, 1.0]:
		_tint = IRON
		_beam("iron", Vector3(side * x * 0.36, y * 0.5 + 0.02, 0), Vector3(0.05, 0.12, z + 0.02), 0.008)
	return z * 0.3


## Kantong bekal.
func _detail_signbag(x: float, y: float, z: float) -> void:
	var front: float = _sign(x, y, z)
	var unit: float = y * 0.62
	_tint = Color(1.25, 1.05, 0.72)
	_turned("burlap", _at(0, -unit * 0.62, front), [
		Vector2(0.01, 0.0), Vector2(unit * 0.42, 0.02), Vector2(unit * 0.5, unit * 0.35), Vector2(unit * 0.36, unit * 0.75),
		Vector2(unit * 0.12, unit * 0.95), Vector2(unit * 0.26, unit * 1.2), Vector2(0.01, unit * 1.14)], 14, 0.45)
	_tint = Color(0.42, 0.2, 0.14)
	_ring("rope", _at(0, unit * 0.33, front, Basis.from_scale(Vector3(1, 1, 0.5))), unit * 0.15, 0.014, 12)


## Kristal Rune.
func _detail_signrune(x: float, y: float, z: float) -> void:
	var front: float = _sign(x, y, z)
	var unit: float = y * 0.62
	for entry: Array in [[0.0, 0.7, 0.0], [-0.42, 0.46, 0.5], [0.42, 0.46, -0.5]]:
		_tint = Color(0.45, 0.78, 0.95) if entry[0] == 0.0 else Color(0.32, 0.58, 0.85)
		var tall: float = unit * entry[1]
		_turned("plain", _at(entry[0] * unit, -unit * 0.08, front + 0.01, Basis(Vector3.BACK, entry[2])), [
			Vector2(0.002, -tall), Vector2(tall * 0.36, -tall * 0.2), Vector2(tall * 0.36, tall * 0.25), Vector2(0.002, tall)], 6, 0.5)


## Perisai bertatah.
func _detail_signshield(x: float, y: float, z: float) -> void:
	var front: float = _sign(x, y, z)
	var unit: float = y * 0.62
	var turn: Basis = Basis(Vector3.RIGHT, PI * 0.5)
	_tint = Color(0.5, 0.18, 0.15)
	_turned("plain", _at(0, 0, front, turn), [Vector2(unit * 0.66, 0.0), Vector2(unit * 0.62, 0.02), Vector2(0.01, 0.05)], 20)
	_tint = STEEL
	_ring("iron", _at(0, 0, front + 0.015, turn), unit * 0.66, 0.018, 24)
	_ball("iron", Transform3D(Basis.from_scale(Vector3(0.2, 0.2, 0.16) * unit), Vector3(0, 0, front + 0.05)))
	for index: int in 6:
		var angle: float = TAU * index / 6.0
		_ball("iron", Transform3D(Basis.from_scale(Vector3.ONE * 0.013), Vector3(cos(angle) * unit * 0.45, sin(angle) * unit * 0.45, front + 0.035)), 6, 4)


## Gelas berbusa.
func _detail_signmug(x: float, y: float, z: float) -> void:
	var front: float = _sign(x, y, z)
	var unit: float = y * 0.62
	_tint = Color(1.5, 1.05, 0.55)
	_turned("wood", _at(-unit * 0.08, -unit * 0.6, front), [
		Vector2(0.01, 0.0), Vector2(unit * 0.4, 0.0), Vector2(unit * 0.36, unit * 0.9), Vector2(0.01, unit * 0.9)], 14, 0.5, true)
	_tint = STEEL
	for level: float in [0.14, 0.7]:
		_hoop("iron", unit * (level - 0.6), unit * 0.09, unit * 0.4, unit * 0.39, 0.006, 16,
			_at(-unit * 0.08, 0, front, Basis.from_scale(Vector3(1, 1, 0.52))))
	_tint = Color(0.96, 0.93, 0.85)
	for offset: float in [-0.3, -0.05, 0.2]:
		_ball("plain", Transform3D(Basis.from_scale(Vector3(0.2, 0.15, 0.14) * unit), Vector3((offset - 0.03) * unit, unit * 0.34, front + 0.01)), 10, 6)
	_tint = Color(0.62, 0.42, 0.24)
	var path: Array = []
	for step: int in 7:
		var angle: float = lerpf(PI * 0.5, -PI * 0.5, step / 6.0)
		path.append(Vector3(unit * (0.3 + 0.32 * cos(angle)), unit * (-0.15 + 0.28 * sin(angle)), front + 0.01))
	_tube("wood", path, [0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02], 6)


## Paron dan palu.
func _detail_signanvil(x: float, y: float, z: float) -> void:
	var front: float = _sign(x, y, z)
	var unit: float = y * 0.62
	_tint = STEEL * 1.2
	_beam("iron", Vector3(0, unit * 0.02, front + 0.01), Vector3(unit * 1.0, unit * 0.28, 0.06), 0.012)
	_beam("iron", Vector3(0, -unit * 0.26, front + 0.01), Vector3(unit * 0.42, unit * 0.32, 0.05), 0.01)
	_beam("iron", Vector3(0, -unit * 0.48, front + 0.01), Vector3(unit * 0.8, unit * 0.16, 0.06), 0.01)
	_rod("iron", Vector3(-unit * 0.48, unit * 0.06, front + 0.01), Vector3(-unit * 0.86, unit * 0.12, front + 0.01), unit * 0.1, 0.006, 8)
	_tint = Color(0.6, 0.42, 0.28)
	_rod("wood", Vector3(unit * 0.05, unit * 0.32, front + 0.03), Vector3(unit * 0.62, unit * 0.62, front + 0.03), 0.014, 0.014, 6)
	_tint = IRON
	_beam("iron", Vector3(unit * 0.08, unit * 0.34, front + 0.03), Vector3(0.05, unit * 0.36, 0.05), 0.008, Basis(Vector3.BACK, 0.48))


## Satu baris aksara terpahat selebar `x`; warnanya dari scene.
func _detail_glyphs(x: float, y: float, z: float) -> void:
	_tint = Color.WHITE
	var count: int = maxi(2, roundi(x / 0.1))
	var step: float = x / count
	var tall: float = y * 1.35
	for index: int in count:
		var at: float = (index + 0.5) * step - x * 0.5
		var turn: float = _random.randf_range(-0.5, 0.5)
		_beam("shape", Vector3(at - step * 0.14, 0, 0), Vector3(0.018, tall, z), 0.004)
		_beam("shape", Vector3(at + step * 0.08, tall * _random.randf_range(-0.2, 0.3), 0), Vector3(step * 0.55, 0.016, z), 0.004,
			Basis(Vector3.BACK, turn))
		if index % 3 != 1:
			_beam("shape", Vector3(at + step * 0.24, 0, 0), Vector3(0.016, tall * 0.7, z), 0.004, Basis(Vector3.BACK, turn * 0.6))


## Lempeng batu bertulis: tepinya aus, dan bidang tulisannya sedikit tenggelam di dalam bingkai.
func _detail_stele(x: float, y: float, z: float) -> void:
	var paint: Color = Color(0.5, 0.52, 0.6)
	_tint = paint
	_beam("stone", Vector3.ZERO, Vector3(x - 0.02, y, z - 0.05), 0.02)
	for direction: float in [1.0, -1.0]:
		var front: float = direction * (z * 0.5 - 0.03)
		for side: float in [-1.0, 1.0]:
			for part: int in 3:
				_tint = _shade(paint * 1.08, 0.07)
				_beam("stone", Vector3(side * (x * 0.5 - 0.055), (part - 1) * y / 3.0, front), Vector3(0.11, y / 3.0 - 0.006, 0.06), 0.016,
					Basis.IDENTITY, 1.2)
			_tint = _shade(paint * 1.08, 0.07)
			_beam("stone", Vector3(0, side * (y * 0.5 - 0.055), front), Vector3(x - 0.22, 0.11, 0.06), 0.016, Basis.IDENTITY, 1.2)


## Tugu persegi meruncing dari balok batu bersusun. Node-nya diputar 45 derajat, jadi sisinya ikut diputar di sini.
func _detail_obelisk(bottom: float, top: float, height: float) -> void:
	var turn: Basis = Basis(Vector3.UP, PI * 0.25)
	if top < 0.05:
		_tint = Color(0.6, 0.6, 0.66)
		var peak: Vector3 = Vector3.UP * height * 0.5
		for side: int in 4:
			var first: Vector3 = Vector3(cos(side * PI * 0.5), 0, sin(side * PI * 0.5)) * bottom - peak
			var second: Vector3 = Vector3(cos((side + 1) * PI * 0.5), 0, sin((side + 1) * PI * 0.5)) * bottom - peak
			_facet("stone", [first, second, peak], first + second + Vector3.UP * 0.2, second - first)
		return
	var rows: int = 5
	for row: int in rows:
		var ratio: float = (row + 0.5) / rows
		var width: float = lerpf(bottom, top, ratio) * sqrt(2.0)
		_tint = _shade(Color(0.55, 0.55, 0.62), 0.09)
		_beam("stone", Vector3.UP * ((ratio - 0.5) * height), Vector3(width, height / rows - 0.008, width), 0.035, turn, 1.0)
	_tint = MORTAR
	_turned("plain", Transform3D.IDENTITY, [Vector2(bottom * 0.9, -height * 0.5), Vector2(top * 0.9, height * 0.5)], 4)


## Tudung tungku: lapisan batu yang makin menyempit ke arah cerobong.
func _detail_hood(x: float, y: float, z: float) -> void:
	var rows: int = 5
	for row: int in rows:
		var ratio: float = float(row) / (rows - 1)
		var width: float = lerpf(x, x * 0.4, ratio)
		var stones: int = maxi(2, roundi(width / 0.42))
		for index: int in stones:
			_tint = _stone_tint(0.0, false)
			_beam("stone", Vector3(((index + 0.5) / stones - 0.5) * width, ((row + 0.5) / rows - 0.5) * y, lerpf(0.0, -z * 0.14, ratio)),
				Vector3(width / stones - 0.008, y / rows - 0.006, lerpf(z, z * 0.62, ratio)), 0.03, Basis.IDENTITY, 1.0)


## Bulu di pangkal anak panah: tiga helai tipis mengelilingi batangnya.
func _detail_fletch(x: float, _y: float, z: float) -> void:
	for index: int in 3:
		_tint = Color(0.92, 0.88, 0.8) if index > 0 else Color(0.72, 0.24, 0.18)
		var turn: Basis = Basis(Vector3.BACK, TAU * index / 3.0)
		_beam("plain", turn * Vector3(0, x * 0.32, 0), Vector3(0.008, x * 0.42, z), 0.002, turn)
