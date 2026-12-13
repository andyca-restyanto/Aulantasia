extends SceneTree
## Dasar alat pembentuk mesh kapal: permukaan, kotak, balok, dan tiang dikumpulkan per bahan
## (`_get_tool`), lalu disimpan `_save_meshes()`. Dipakai build_ship.gd dan build_warship.gd.

const TEXTURE_UNITS: float = 4.0

var _tools: Dictionary[String, SurfaceTool] = {}


## `output` memuat satu `%s` untuk nama bahannya.
func _save_meshes(output: String) -> void:
	for key: String in _tools:
		_tools[key].generate_tangents()
		var mesh: ArrayMesh = _tools[key].commit()
		var error: Error = ResourceSaver.save(mesh, output % key)
		print("%s: %d titik, %s" % [key, mesh.surface_get_array_len(0), error_string(error)])


func _get_tool(key: String) -> SurfaceTool:
	if not _tools.has(key):
		var tool: SurfaceTool = SurfaceTool.new()
		tool.begin(Mesh.PRIMITIVE_TRIANGLES)
		_tools[key] = tool
	return _tools[key]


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
