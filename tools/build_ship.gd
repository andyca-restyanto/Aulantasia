extends SceneTree
## Membentuk mesh kapal layar Mistral (dua tiang) ke `assets/meshes/ship_*.res`, dipakai Ship.tscn.
##
##     godot --headless --path . -s tools/build_ship.gd
##
## Haluan menghadap +X, geladak di DECK_Y, dan garis air sekitar Y -0,4.

const OUTPUT: String = "res://assets/meshes/ship_%s.res"
const TEXTURE_UNITS: float = 4.0
const STATIONS: int = 22
const RINGS: int = 9
const STERN_X: float = -4.6
const BOW_X: float = 4.9
const HALF_BEAM: float = 1.7
const DECK_Y: float = 0.95
const BULWARK: float = 0.09
const MAIN_MAST_X: float = -0.6
const FORE_MAST_X: float = 2.4

var _tools: Dictionary[String, SurfaceTool] = {}


func _initialize() -> void:
	_build_hull()
	_build_deck()
	_build_railing()
	_build_cabin()
	_build_masts()
	_build_sails()
	for key: String in _tools:
		_tools[key].generate_tangents()
		var mesh: ArrayMesh = _tools[key].commit()
		var error: Error = ResourceSaver.save(mesh, OUTPUT % key)
		print("%s: %d titik, %s" % [key, mesh.surface_get_array_len(0), error_string(error)])
	quit()


func _get_tool(key: String) -> SurfaceTool:
	if not _tools.has(key):
		var tool: SurfaceTool = SurfaceTool.new()
		tool.begin(Mesh.PRIMITIVE_TRIANGLES)
		_tools[key] = tool
	return _tools[key]


# --- Bentuk lambung ---

func _half_beam(t: float) -> float:
	if t < 0.45:
		return HALF_BEAM * lerpf(0.74, 1.0, sin(t / 0.45 * PI * 0.5))
	return HALF_BEAM * maxf(0.03, pow(cos((t - 0.45) / 0.55 * PI * 0.5), 0.72))


## Tinggi tepi atas lambung: naik ke haluan dan buritan.
func _sheer(t: float) -> float:
	var offset: float = (t - 0.4) / 0.6
	return 1.22 + (0.62 * offset * offset if offset > 0.0 else 0.5 * offset * offset)


func _keel(t: float) -> float:
	return -1.15 + 0.95 * pow(maxf(0.0, (t - 0.7) / 0.3), 2.0) + 0.5 * pow(maxf(0.0, (0.2 - t) / 0.2), 2.0)


## Titik di kulit lambung. `s` 0 = lunas, 1 = tepi atas; `side` 1 = +Z.
func _hull_point(t: float, s: float, side: float) -> Vector3:
	var rake: float = 0.75 * s * smoothstep(0.65, 1.0, t) - 0.3 * s * smoothstep(0.2, 0.0, t)
	var width: float = _half_beam(t) * pow(1.0 - pow(1.0 - s, 2.3), 0.62)
	return Vector3(
		lerpf(STERN_X, BOW_X, t) + rake, lerpf(_keel(t), _sheer(t), s), side * width)


func _ring_at_height(t: float, y: float) -> float:
	return clampf(inverse_lerp(_keel(t), _sheer(t), y), 0.0, 1.0)


func _build_hull() -> void:
	var tool: SurfaceTool = _get_tool("hull")
	for side: float in [1.0, -1.0]:
		_add_grid(tool, STATIONS, RINGS, func(u: float, v: float) -> Vector3:
			return _hull_point(u, v, side), side > 0.0)
	# Papan buritan.
	_add_grid(tool, 6, RINGS, func(u: float, v: float) -> Vector3:
		var edge: Vector3 = _hull_point(0.0, v, 1.0)
		return Vector3(edge.x, edge.y, lerpf(-edge.z, edge.z, u)), true)
	# Dua balok memanjang yang menegaskan lekuk lambung.
	for level: float in [0.66, 0.84]:
		for side: float in [1.0, -1.0]:
			var path: PackedVector3Array = PackedVector3Array()
			for index: int in STATIONS + 1:
				path.append(
					_hull_point(float(index) / STATIONS, level, side) + Vector3(0, 0, side * 0.03))
			_add_beam_path("accent" if level > 0.8 else "trim", path, Vector2(0.1, 0.13))


func _build_deck() -> void:
	var tool: SurfaceTool = _get_tool("deck")
	var inner: Callable = func(u: float, v: float) -> Vector3:
		var edge: Vector3 = _hull_point(u, _ring_at_height(u, DECK_Y), 1.0)
		var width: float = maxf(0.02, edge.z - BULWARK * 0.5)
		return Vector3(edge.x, DECK_Y, lerpf(-width, width, v))
	_add_grid(tool, STATIONS, 4, inner, false)
	# Sisi dalam dinding lambung di atas geladak.
	for side: float in [1.0, -1.0]:
		_add_grid(_get_tool("hull"), STATIONS, 2, func(u: float, v: float) -> Vector3:
			var from: float = _ring_at_height(u, DECK_Y - 0.05)
			var point: Vector3 = _hull_point(u, lerpf(from, 1.0, v), side)
			point.z = side * maxf(0.015, absf(point.z) - BULWARK)
			return point, side < 0.0)
	# Palka di tengah geladak.
	_add_box("trim", Vector3(0.9, DECK_Y + 0.1, 0.0), Vector3(1.1, 0.2, 1.0))
	_add_box("deck", Vector3(0.9, DECK_Y + 0.23, 0.0), Vector3(0.94, 0.06, 0.84))


func _build_railing() -> void:
	for side: float in [1.0, -1.0]:
		var cap: PackedVector3Array = PackedVector3Array()
		var rail: PackedVector3Array = PackedVector3Array()
		for index: int in STATIONS + 1:
			var t: float = float(index) / STATIONS
			var point: Vector3 = _hull_point(t, 1.0, side)
			point.z = side * maxf(0.0, absf(point.z) - BULWARK * 0.5)
			cap.append(point + Vector3.UP * 0.03)
			rail.append(point + Vector3.UP * 0.42)
		_add_beam_path("trim", cap, Vector2(0.2, 0.08))
		_add_beam_path("trim", rail, Vector2(0.11, 0.08))
		for index: int in range(1, STATIONS + 1):
			_add_box("trim", cap[index] + Vector3.UP * 0.2, Vector3(0.08, 0.34, 0.08))
	# Pagar buritan.
	var corner: Vector3 = _hull_point(0.0, 1.0, 1.0)
	for height: float in [0.03, 0.42]:
		_add_box(
			"trim", Vector3(corner.x, corner.y + height, 0.0), Vector3(0.12, 0.08, corner.z * 2.0))
	for index: int in 5:
		_add_box(
			"trim", Vector3(corner.x, corner.y + 0.22, lerpf(-0.8, 0.8, index / 4.0)),
			Vector3(0.08, 0.34, 0.08))


func _build_cabin() -> void:
	_add_box("hull", Vector3(-3.35, DECK_Y + 0.5, 0.0), Vector3(1.9, 1.0, 1.9))
	_add_box("trim", Vector3(-3.35, DECK_Y + 1.05, 0.0), Vector3(2.15, 0.11, 2.15))
	for x: float in [-4.27, -2.43]:
		for z: float in [-0.92, 0.92]:
			_add_box("trim", Vector3(x, DECK_Y + 0.5, z), Vector3(0.14, 0.98, 0.14))
	for x: float in [-3.85, -2.95]:
		for side: float in [1.0, -1.0]:
			_add_box("trim", Vector3(x, DECK_Y + 0.6, side * 0.96), Vector3(0.5, 0.46, 0.08))
			_add_box("window", Vector3(x, DECK_Y + 0.6, side * 0.985), Vector3(0.36, 0.32, 0.08))
	_add_box("trim", Vector3(-2.38, DECK_Y + 0.4, 0.0), Vector3(0.08, 0.78, 0.6))
	# Roda kemudi.
	_add_box("trim", Vector3(-1.75, DECK_Y + 0.25, 0.0), Vector3(0.16, 0.5, 0.2))
	for index: int in 4:
		var turn: Basis = Basis(Vector3.RIGHT, index * PI / 4.0)
		_add_box(
			"trim", Vector3(-1.64, DECK_Y + 0.58, 0.0), Vector3(0.05, 0.66, 0.05), turn)
	for index: int in 8:
		var angle: float = (index + 0.5) * PI / 4.0
		_add_box(
			"trim", Vector3(-1.64, DECK_Y + 0.58 + cos(angle) * 0.24, sin(angle) * 0.24),
			Vector3(0.07, 0.07, 0.21), Basis(Vector3.RIGHT, angle))


func _build_masts() -> void:
	_add_spar("trim", Vector3(MAIN_MAST_X, 0.4, 0), Vector3(MAIN_MAST_X, 8.7, 0), 0.15, 0.08)
	_add_spar("trim", Vector3(FORE_MAST_X, 0.4, 0), Vector3(FORE_MAST_X, 7.5, 0), 0.13, 0.07)
	_add_spar("trim", Vector3(4.2, 1.35, 0), Vector3(7.1, 2.35, 0), 0.11, 0.06)
	# Boom dan gaff penahan layar.
	for spar: Array in [
			[MAIN_MAST_X, 2.75, -4.4, 2.95], [MAIN_MAST_X, 6.5, -3.5, 7.75],
			[FORE_MAST_X, 2.6, -0.15, 2.75], [FORE_MAST_X, 5.6, 0.3, 6.6]]:
		_add_spar(
			"trim", Vector3(spar[0], spar[1], 0.1), Vector3(spar[2], spar[3], 0.1), 0.07, 0.05)
	_add_box("accent", Vector3(MAIN_MAST_X - 0.42, 8.5, 0.0), Vector3(0.74, 0.26, 0.03))
	# Tali-temali.
	var ropes: Array[PackedVector3Array] = [
		PackedVector3Array([Vector3(FORE_MAST_X, 7.35, 0), Vector3(7.0, 2.35, 0)]),
		PackedVector3Array([Vector3(MAIN_MAST_X, 8.2, 0), Vector3(FORE_MAST_X, 7.35, 0)]),
		PackedVector3Array([Vector3(-3.5, 7.75, 0.1), Vector3(MAIN_MAST_X, 8.4, 0)]),
		PackedVector3Array([Vector3(-4.4, 2.95, 0.1), Vector3(-4.85, 1.7, 0)]),
	]
	for mast: Vector2 in [Vector2(MAIN_MAST_X, 6.9), Vector2(FORE_MAST_X, 6.0)]:
		for side: float in [1.0, -1.0]:
			for offset: float in [-0.45, 0.0, 0.45]:
				var t: float = inverse_lerp(STERN_X, BOW_X, mast.x + offset)
				ropes.append(PackedVector3Array([
					Vector3(mast.x, mast.y, 0), _hull_point(t, 1.0, side)]))
	for rope: PackedVector3Array in ropes:
		_add_spar("rope", rope[0], rope[1], 0.022, 0.022, 5)


func _build_sails() -> void:
	# Urut: bawah-depan, bawah-belakang, atas-belakang, atas-depan.
	_add_sail(Vector2(-0.78, 2.9), Vector2(-4.3, 3.08), Vector2(-3.42, 7.6), Vector2(-0.78, 6.45), 0.55)
	_add_sail(Vector2(2.24, 2.75), Vector2(-0.05, 2.88), Vector2(0.4, 6.42), Vector2(2.24, 5.55), 0.42)
	_add_sail(Vector2(6.7, 2.55), Vector2(2.75, 2.55), Vector2(2.6, 6.9), Vector2(2.68, 6.95), 0.5)


func _add_sail(low_front: Vector2, low_back: Vector2, top_back: Vector2, top_front: Vector2, belly: float) -> void:
	_add_grid(_get_tool("sail"), 14, 14, func(u: float, v: float) -> Vector3:
		var point: Vector2 = low_front.lerp(low_back, u).lerp(top_front.lerp(top_back, u), v)
		var bulge: float = sin(u * PI) * sin(clampf(v * 0.92 + 0.08, 0.0, 1.0) * PI)
		return Vector3(point.x, point.y, 0.12 + belly * bulge), false, true)


# --- Penyusun mesh ---

## Permukaan dari `point_at(u, v)`. UV mengikuti panjang sebenarnya, kecuali `is_unit_uv`.
func _add_grid(
		tool: SurfaceTool, columns: int, rows: int, point_at: Callable, is_flipped: bool,
		is_unit_uv: bool = false) -> void:
	var points: Array[PackedVector3Array] = []
	var uvs: Array[PackedVector2Array] = []
	for row: int in rows + 1:
		var line: PackedVector3Array = PackedVector3Array()
		var uv_line: PackedVector2Array = PackedVector2Array()
		for column: int in columns + 1:
			var point: Vector3 = point_at.call(float(column) / columns, float(row) / rows)
			line.append(point)
			if is_unit_uv:
				uv_line.append(Vector2(float(column) / columns, float(row) / rows))
				continue
			var along: float = (
				0.0 if column == 0
				else uv_line[column - 1].x + point.distance_to(line[column - 1]) / TEXTURE_UNITS)
			var across: float = (
				0.0 if row == 0
				else uvs[row - 1][column].y + point.distance_to(points[row - 1][column]) / TEXTURE_UNITS)
			uv_line.append(Vector2(along, across))
		points.append(line)
		uvs.append(uv_line)
	var normal_of: Callable = func(column: int, row: int) -> Vector3:
		var tangent: Vector3 = (
			points[row][mini(column + 1, columns)] - points[row][maxi(column - 1, 0)])
		var up: Vector3 = points[mini(row + 1, rows)][column] - points[maxi(row - 1, 0)][column]
		var normal: Vector3 = tangent.cross(up).normalized()
		return normal if is_flipped else -normal
	for row: int in rows:
		for column: int in columns:
			var corners: Array[Vector2i] = [
				Vector2i(column, row), Vector2i(column, row + 1), Vector2i(column + 1, row + 1),
				Vector2i(column, row), Vector2i(column + 1, row + 1), Vector2i(column + 1, row)]
			if not is_flipped:
				corners.reverse()
			for corner: Vector2i in corners:
				tool.set_normal(normal_of.call(corner.x, corner.y))
				tool.set_uv(uvs[corner.y][corner.x])
				tool.add_vertex(points[corner.y][corner.x])


func _add_box(
		key: String, center: Vector3, size: Vector3, turn: Basis = Basis.IDENTITY) -> void:
	var tool: SurfaceTool = _get_tool(key)
	for axis: int in 3:
		for direction: float in [1.0, -1.0]:
			var normal: Vector3 = Vector3.ZERO
			normal[axis] = direction
			# Serat kayu (U) mengikuti sisi yang lebih panjang.
			var first: int = (axis + 1) % 3
			var second: int = (axis + 2) % 3
			if size[second] > size[first]:
				var swap: int = first
				first = second
				second = swap
			var u_axis: Vector3 = Vector3.ZERO
			var v_axis: Vector3 = Vector3.ZERO
			u_axis[first] = size[first] * 0.5
			v_axis[second] = size[second] * 0.5
			if u_axis.cross(v_axis).dot(normal) > 0.0:
				v_axis = -v_axis
			var middle: Vector3 = normal * size[axis] * 0.5
			for corner: Vector2 in [
					Vector2(-1, -1), Vector2(1, -1), Vector2(1, 1),
					Vector2(-1, -1), Vector2(1, 1), Vector2(-1, 1)]:
				tool.set_normal(turn * normal)
				tool.set_uv(
					corner * Vector2(size[first], size[second]) * 0.5 / TEXTURE_UNITS
					+ Vector2(center.x + center.z, center.y) * 0.37)
				tool.add_vertex(center + turn * (middle + u_axis * corner.x + v_axis * corner.y))


## Balok yang mengikuti garis. `profile` = tebal mendatar dan tinggi.
func _add_beam_path(key: String, path: PackedVector3Array, profile: Vector2) -> void:
	for index: int in path.size() - 1:
		var step: Vector3 = path[index + 1] - path[index]
		var forward: Vector3 = step.normalized()
		var sideways: Vector3 = forward.cross(Vector3.UP).normalized()
		var turn: Basis = Basis(forward, sideways.cross(forward), sideways)
		_add_box(
			key, (path[index] + path[index + 1]) * 0.5,
			Vector3(step.length() + profile.x * 0.25, profile.y, profile.x), turn)


func _add_spar(
		key: String, from: Vector3, to: Vector3, bottom: float, top: float,
		segments: int = 10) -> void:
	var cylinder: CylinderMesh = CylinderMesh.new()
	cylinder.bottom_radius = bottom
	cylinder.top_radius = top
	cylinder.height = from.distance_to(to)
	cylinder.radial_segments = segments
	cylinder.rings = 1
	var up: Vector3 = from.direction_to(to)
	var side: Vector3 = up.cross(Vector3.BACK).normalized()
	var place: Transform3D = Transform3D(Basis(side, up, side.cross(up)), (from + to) * 0.5)
	# Tidak memakai `append_from`: mesh berindeks membuang titik yang ditambahkan tanpa indeks.
	var arrays: Array = cylinder.surface_get_arrays(0)
	var points: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var normals: PackedVector3Array = arrays[Mesh.ARRAY_NORMAL]
	var uvs: PackedVector2Array = arrays[Mesh.ARRAY_TEX_UV]
	var indices: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
	var tool: SurfaceTool = _get_tool(key)
	for index: int in indices:
		tool.set_normal(place.basis * normals[index])
		tool.set_uv(uvs[index])
		tool.add_vertex(place * points[index])
