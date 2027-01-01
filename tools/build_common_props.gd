extends "res://tools/build_farm_props.gd"
## Membentuk mesh benda sehari-hari ke `assets/meshes/prop_*.res`: lonceng, tong, peti kayu, karung, peti harta,
## patung kuda, bangku, kayu gelondongan, tunggul, paron, dudukan zirah, gelas, kurungan dan gagak, palem, karang, dan bendera.
##
##     godot --headless --path . -s tools/build_common_props.gd
##
## Tiap benda satu mesh dengan satu permukaan per bahan. Bahannya (`assets/textures/mat_prop_*.tres`) memakai UV, jadi
## boleh diperkecil dan diputar; warnanya dari warna titik (`_tint`), supaya satu bahan cukup untuk semua benda.

const MATERIAL: String = "res://assets/textures/mat_prop_%s.tres"
const STEEL: Color = Color(0.62, 0.66, 0.74)
const IRON: Color = Color(0.34, 0.36, 0.41)
const DARK: Color = Color(0.1, 0.09, 0.1)
const BRONZE: Color = Color(0.8, 0.57, 0.27)

var _tint: Color = Color.WHITE


func _initialize() -> void:
	# Nama setelah `--` membatasi mesh yang ditulis.
	var only: PackedStringArray = OS.get_cmdline_user_args()
	_random.seed = 11
	for entry: Array in [
			["bell", _build_bell], ["bell_frame", _build_bell_frame], ["barrel", _build_barrel],
			["crate", _build_crate], ["sack", _build_sack], ["chest_body", _build_chest_body],
			["chest_lid", _build_chest_lid], ["stool", _build_stool], ["log_pile", _build_log_pile],
			["stump", _build_stump], ["anvil", _build_anvil], ["armor_stand", _build_armor_stand],
			["mug_pair", _build_mug_pair], ["tableware", _build_tableware],
			["raven_cage", _build_raven_cage], ["raven", _build_raven],
			["coral", _build_coral], ["flag_black", _build_flag_black],
			["flag_patchwork", _build_flag_patchwork], ["flag_liberation", _build_flag_liberation],
			["flag_stand", _build_flag_stand],
			["palm_trunk", _build_palm_trunk], ["palm_crown", _build_palm_crown], ["cook_pot", _build_cook_pot],
			["stone_horse_white", _build_stone_horse.bind(Color(0.86, 0.85, 0.82), Color(0.3, 0.42, 0.66))],
			["stone_horse_black", _build_stone_horse.bind(Color(0.2, 0.2, 0.25), Color(0.72, 0.58, 0.3))],
			["stone_horse_red", _build_stone_horse.bind(Color(0.66, 0.25, 0.19), Color(0.84, 0.78, 0.66))]]:
		entry[1].call()
		if only.is_empty() or only.has(entry[0]):
			_save_prop(entry[0])
		_tools.clear()
	quit()


func _save_prop(file: String) -> void:
	var mesh: ArrayMesh = ArrayMesh.new()
	var triangles: int = 0
	for key: String in _tools:
		var tool: SurfaceTool = _tools[key]
		tool.index()
		tool.generate_tangents()
		tool.commit(mesh)
		var surface: int = mesh.get_surface_count() - 1
		mesh.surface_set_material(surface, load(MATERIAL % key))
		triangles += mesh.surface_get_array_index_len(surface) / 3
	_tools.clear()
	var error: Error = ResourceSaver.save(mesh, "res://assets/meshes/prop_%s.res" % file)
	print("%s: %d segitiga, %s" % [file, triangles, error_string(error)])


func _get_tool(key: String) -> SurfaceTool:
	var tool: SurfaceTool = super(key)
	tool.set_color(_tint)
	return tool


# --- Bentuk dasar ---

func _shade(base: Color, spread: float) -> Color:
	var factor: float = 1.0 + _random.randf_range(-spread, spread)
	return Color(base.r * factor, base.g * factor, base.b * factor)


func _at(x: float, y: float, z: float, turn: Basis = Basis.IDENTITY) -> Transform3D:
	return Transform3D(turn, Vector3(x, y, z))


## Benda putar di `place`. `profile` (jari-jari, tinggi) dari bawah ke atas; `lumps(sudut)` mengalikan jari-jarinya.
## `is_grain_up` membuat serat teksturnya tegak.
func _turned(
		key: String, place: Transform3D, profile: Array, columns: int = 16, depth: float = 1.0,
		is_grain_up: bool = false, lumps: Callable = Callable()) -> void:
	var last: int = profile.size() - 1
	var point_at: Callable = func(around: float, along: float) -> Vector3:
		var ring: Vector2 = profile[roundi(along * last)]
		var angle: float = around * TAU - PI * 0.5
		var radius: float = ring.x * (lumps.call(angle) if lumps.is_valid() else 1.0)
		return place * Vector3(cos(angle) * radius, ring.y, sin(angle) * radius * depth)
	if is_grain_up:
		_add_grid(_get_tool(key), last, columns, func(u: float, v: float) -> Vector3:
			return point_at.call(v, u), true)
	else:
		_add_grid(_get_tool(key), columns, last, point_at, false)


func _ball(key: String, place: Transform3D, columns: int = 12, rows: int = 7) -> void:
	var profile: Array = []
	for index: int in rows + 1:
		var angle: float = lerpf(-PI * 0.5, PI * 0.5, float(index) / rows)
		profile.append(Vector2(maxf(0.002, cos(angle)), sin(angle)))
	_turned(key, place, profile, columns)


## Batang mengikuti `path` dengan jari-jari tiap titik, kedua ujungnya tertutup membulat.
func _tube(key: String, path: Array, radii: Array, segments: int = 8) -> void:
	var first: Vector3 = path[0]
	var last: Vector3 = path[-1]
	var start: Vector3 = (first - path[1]).normalized()
	var finish: Vector3 = (last - path[-2]).normalized()
	var points: Array = [first + start * radii[0] * 0.35] + path + [last + finish * radii[-1] * 0.35]
	var sizes: Array = [0.001] + radii + [0.001]
	var whole: Vector3 = (last - first).normalized().abs()
	var reference: Vector3 = Vector3.UP if whole.y < 0.7 else Vector3.BACK
	var end: int = points.size() - 1
	_add_grid(_get_tool(key), end, segments, func(u: float, v: float) -> Vector3:
		var index: int = roundi(u * end)
		var forward: Vector3 = (points[mini(index + 1, end)] - points[maxi(index - 1, 0)]).normalized()
		var side: Vector3 = forward.cross(reference).normalized()
		var up: Vector3 = side.cross(forward)
		return points[index] + (side * cos(v * TAU) + up * sin(v * TAU)) * sizes[index], true)


func _rod(key: String, from: Vector3, to: Vector3, bottom: float, top: float, segments: int = 8) -> void:
	_tube(key, [from, to], [bottom, top], segments)


## Cincin rebah di `place`.
func _ring(key: String, place: Transform3D, radius: float, thickness: float, columns: int = 20) -> void:
	_add_grid(_get_tool(key), columns, 6, func(u: float, v: float) -> Vector3:
		var reach: float = radius + cos(v * TAU) * thickness
		return place * Vector3(cos(u * TAU) * reach, sin(v * TAU) * thickness, sin(u * TAU) * reach), false)


## Gelang logam pipih: tingginya `height`, tebalnya `thickness`.
func _hoop(
		key: String, y: float, height: float, bottom: float, top: float, thickness: float,
		columns: int = 24, place: Transform3D = Transform3D.IDENTITY) -> void:
	_turned(key, place, [Vector2(bottom, y + height * 0.12), Vector2(bottom + thickness, y),
		Vector2(top + thickness, y + height), Vector2(top, y + height * 0.88)], columns)


## Tumpukan penampang kotak bersudut bulat: tiap irisan (tinggi, setengah lebar, setengah tebal, geseran X).
func _loft(key: String, sections: Array, power: float = 8.0, columns: int = 32) -> void:
	_add_grid(_get_tool(key), columns, sections.size() - 1, func(u: float, v: float) -> Vector3:
		var section: Vector4 = sections[roundi(v * (sections.size() - 1))]
		var edge: Vector2 = _rounded(u * TAU - PI * 0.5, Vector2(section.y, section.z), power)
		return Vector3(edge.x + section.w, section.x, edge.y), false)


## Lingkaran menghadap +Y dengan UV satu gambar penuh, untuk lingkar tahun.
func _disc(key: String, place: Transform3D, radius: float, columns: int = 16, lumps: Callable = Callable()) -> void:
	var tool: SurfaceTool = _get_tool(key)
	var normal: Vector3 = (place.basis * Vector3.UP).normalized()
	for index: int in columns:
		for corner: int in [-1, index, index + 1]:
			var angle: float = TAU * corner / columns
			var reach: float = 0.0
			if corner >= 0:
				reach = radius * (lumps.call(angle) if lumps.is_valid() else 1.0)
			tool.set_normal(normal)
			tool.set_uv(Vector2(0.5, 0.5) + Vector2(cos(angle), sin(angle)) * (reach / radius) * 0.47)
			tool.add_vertex(place * Vector3(cos(angle) * reach, 0.0, sin(angle) * reach))


## Papan sejajar X yang dipotong bundar, dengan celah gelap di antaranya. Permukaannya di Y nol.
func _plank_disc(place: Transform3D, radius: float, planks: int, base: Color, thickness: float = 0.02) -> void:
	_tint = base * 0.3
	_disc("plain", place * _at(0.0, -0.012, 0.0), radius, 20)
	var width: float = radius * 2.0 / planks
	for index: int in planks:
		_tint = _shade(base, 0.13)
		var low: float = -radius + index * width + 0.006
		var high: float = low + width - 0.012
		_add_grid(_get_tool("wood"), 1, 4, func(u: float, v: float) -> Vector3:
			var z: float = lerpf(low, high, v)
			var reach: float = sqrt(maxf(0.0001, radius * radius - z * z))
			return place * Vector3(lerpf(-reach, reach, u), 0.0, z), false)
	_tint = base * 0.8
	_turned("wood", place, [Vector2(radius, -thickness), Vector2(radius, 0.0)], 20)


## Titik paku kecil.
func _nail(position: Vector3, size: float = 0.026) -> void:
	_add_box("iron", position, Vector3.ONE * size)


# --- Lonceng ---

## Setinggi 1 unit dan bermulut 1 unit, digantung di titik nolnya.
func _build_bell() -> void:
	var outer: Array = []
	for point: Vector2 in [
			Vector2(0.5, 0.0), Vector2(0.505, 0.03), Vector2(0.485, 0.07), Vector2(0.445, 0.13), Vector2(0.415, 0.18),
			Vector2(0.424, 0.195), Vector2(0.424, 0.215), Vector2(0.395, 0.23), Vector2(0.36, 0.31), Vector2(0.333, 0.41),
			Vector2(0.317, 0.52), Vector2(0.31, 0.6), Vector2(0.324, 0.612), Vector2(0.324, 0.632), Vector2(0.304, 0.645),
			Vector2(0.299, 0.68), Vector2(0.312, 0.692), Vector2(0.312, 0.712), Vector2(0.291, 0.725), Vector2(0.27, 0.775),
			Vector2(0.225, 0.815), Vector2(0.15, 0.836), Vector2(0.002, 0.845)]:
		outer.append(point - Vector2(0.0, 1.0))
	_tint = BRONZE
	_turned("bronze", Transform3D.IDENTITY, outer, 28)
	# Bagian dalamnya gelap, dan bibirnya tebal.
	_tint = BRONZE * 0.92
	_turned("bronze", Transform3D.IDENTITY, [Vector2(0.44, -0.985), Vector2(0.5, -1.0)], 28)
	_tint = BRONZE * 0.38
	_turned("bronze", Transform3D.IDENTITY, [
		Vector2(0.002, -0.2), Vector2(0.22, -0.23), Vector2(0.265, -0.4), Vector2(0.3, -0.62), Vector2(0.37, -0.85),
		Vector2(0.44, -0.985)], 28)
	# Telinga gantungan: satu lengkung besar dan dua yang bersilang.
	_tint = BRONZE * 0.86
	for turn: float in [0.0, PI / 3.0, -PI / 3.0]:
		var path: Array = []
		for index: int in 9:
			var angle: float = PI * index / 8.0
			path.append(Vector3(cos(angle) * 0.11, -0.17 + sin(angle) * 0.15, 0.0).rotated(Vector3.UP, turn))
		_tube("bronze", path, [0.028, 0.028, 0.028, 0.028, 0.028, 0.028, 0.028, 0.028, 0.028], 6)
	# Pemukul.
	_tint = IRON
	_rod("iron", Vector3(0.0, -0.22, 0.0), Vector3(0.0, -0.94, 0.0), 0.02, 0.026, 6)
	_ball("iron", _at(0.0, -0.97, 0.0, Basis.from_scale(Vector3(0.085, 0.095, 0.085))), 12, 6)
	_rod("iron", Vector3(0.0, -1.03, 0.0), Vector3(0.0, -1.1, 0.0), 0.035, 0.028, 6)


## Tiang, penopang miring, dan balok gantungan FogBell.
func _build_bell_frame() -> void:
	var wood: Color = Color(0.92, 0.82, 0.72)
	for side: float in [-1.0, 1.0]:
		_tint = _shade(wood, 0.08)
		_add_box("wood", Vector3(side * 0.62, 1.25, 0.0), Vector3(0.16, 2.5, 0.16))
		_tint = wood * 0.8
		_add_box("wood", Vector3(side * 0.62, 0.06, 0.0), Vector3(0.24, 0.12, 0.46))
		for front: float in [-1.0, 1.0]:
			_rod(
				"wood", Vector3(side * 0.62, 0.1, front * 0.18), Vector3(side * 0.62, 0.62, front * 0.06), 0.045, 0.045, 6)
		_rod("wood", Vector3(side * 0.58, 1.98, 0.0), Vector3(side * 0.27, 2.42, 0.0), 0.045, 0.045, 6)
	_tint = wood
	_add_box("wood", Vector3(0.0, 2.48, 0.0), Vector3(1.62, 0.18, 0.2))
	_add_box("wood", Vector3(0.0, 2.98, 0.0), Vector3(1.94, 0.1, 0.12))
	for side: float in [-1.0, 1.0]:
		_add_box("wood", Vector3(side * 0.62, 2.76, 0.0), Vector3(0.12, 0.42, 0.12))
	# Balok ayun lonceng dan pengikatnya.
	_tint = wood * 0.7
	_add_box("wood", Vector3(0.0, 2.335, 0.0), Vector3(0.44, 0.13, 0.15))
	_tint = IRON
	for x: float in [-0.13, 0.13]:
		_add_box("iron", Vector3(x, 2.42, 0.0), Vector3(0.05, 0.36, 0.23))
	# Tali penarik dari pemukul.
	_tint = Color(0.82, 0.7, 0.5)
	_tube("rope", [
		Vector3(0.0, 1.62, 0.0), Vector3(0.02, 1.4, 0.03), Vector3(0.0, 1.15, 0.05), Vector3(0.02, 0.95, 0.05)],
		[0.014, 0.014, 0.014, 0.014], 5)
	_ball("rope", _at(0.02, 0.93, 0.05, Basis.from_scale(Vector3(0.032, 0.045, 0.032))), 8, 5)


# --- Wadah ---

## Lengkung perut tong pada bagian `ratio` tingginya.
func _barrel_radius(ratio: float) -> float:
	return 0.268 + 0.072 * sin(PI * clampf(ratio, 0.0, 1.0))


func _build_barrel() -> void:
	var height: float = 0.87
	var staves: int = 15
	var step: float = TAU / staves
	for index: int in staves:
		_tint = _shade(Color(1.0, 0.9, 0.78), 0.14)
		_add_grid(_get_tool("wood"), 10, 4, func(u: float, v: float) -> Vector3:
			# Tepi tiap bilah tenggelam sedikit, jadi sambungannya tampak sebagai garis gelap.
			var sink: float = 0.014 if is_zero_approx(v) or is_equal_approx(v, 1.0) else 0.0
			var angle: float = index * step + lerpf(0.004, step - 0.004, v)
			var radius: float = _barrel_radius(u) - sink
			return Vector3(cos(angle) * radius, u * height, sin(angle) * radius), true)
	# Bibir atas, dinding dalamnya, dan tutup yang masuk ke dalam.
	_tint = Color(0.86, 0.72, 0.58)
	_turned("wood", Transform3D.IDENTITY, [Vector2(0.262, height), Vector2(0.232, height)], 30)
	_tint = Color(0.5, 0.4, 0.32)
	_turned("wood", Transform3D.IDENTITY, [Vector2(0.232, height), Vector2(0.236, height - 0.06)], 30)
	_plank_disc(_at(0.0, height - 0.045, 0.0, Basis(Vector3.UP, 0.4)), 0.236, 5, Color(0.94, 0.82, 0.68))
	# Gelang besi: dua di tiap ujung dan sepasang di dekat perut.
	for hoop: Vector2 in [Vector2(0.02, 0.06), Vector2(0.24, 0.05), Vector2(0.58, 0.05), Vector2(0.79, 0.06)]:
		_tint = _shade(IRON, 0.08)
		_hoop(
			"iron", hoop.x, hoop.y, _barrel_radius(hoop.x / height) - 0.006,
			_barrel_radius((hoop.x + hoop.y) / height) - 0.006, 0.02, 30)
	for hoop: float in [0.05, 0.265, 0.605, 0.82]:
		_tint = STEEL * 0.8
		var reach: float = _barrel_radius(hoop / height) + 0.014
		_nail(Vector3(sin(0.5) * reach, hoop, cos(0.5) * reach), 0.022)
	# Sumbat di perut.
	_tint = Color(0.6, 0.45, 0.32)
	_rod("wood", Vector3(-0.1, 0.44, 0.31), Vector3(-0.112, 0.44, 0.352), 0.032, 0.028, 8)


## Peti papan berbingkai di atas tanah: tiang sudut, pelipit, dan palang miring di tiap sisi.
func _add_crate(size: Vector3, base: Color, boards: int = 5, is_braced: bool = true) -> void:
	var half: Vector3 = size * 0.5
	_tint = base * 0.25
	_add_box("plain", Vector3(0.0, half.y, 0.0), size - Vector3.ONE * 0.09)
	for turn: int in 4:
		var facing: Basis = Basis(Vector3.UP, turn * PI * 0.5)
		var wide: float = half.x if turn % 2 == 0 else half.z
		var deep: float = half.z if turn % 2 == 0 else half.x
		var board: float = (size.y - 0.06) / boards
		for index: int in boards:
			_tint = _shade(base, 0.13)
			_add_box(
				"wood", facing * Vector3(0.0, 0.03 + board * (index + 0.5), deep - 0.035),
				Vector3(wide * 2.0 - 0.06, board - 0.012, 0.03), facing)
		_tint = _shade(base * 0.84, 0.06)
		for y: float in [0.06, size.y - 0.065]:
			_add_box("wood", facing * Vector3(0.0, y, deep - 0.02), Vector3(wide * 2.0 - 0.18, 0.1, 0.05), facing)
		if is_braced:
			var span: Vector2 = Vector2(wide * 2.0 - 0.2, size.y - 0.22)
			_tint = _shade(base * 0.8, 0.06)
			_add_box(
				"wood", facing * Vector3(0.0, half.y, deep - 0.015), Vector3(span.length() - 0.03, 0.085, 0.032),
				facing * Basis(Vector3.BACK, atan2(span.y, span.x)))
		_tint = base * 0.88
		_add_box(
			"wood", facing * Vector3(wide - 0.05, half.y - 0.004, deep - 0.05),
			Vector3(0.105, size.y - 0.008, 0.105), facing)
		_tint = IRON * 0.8
		for y: float in [0.06, size.y - 0.065]:
			for x: float in [-1.0, 1.0]:
				_nail(facing * Vector3(x * (wide - 0.05), y, deep - 0.003), 0.024)
	# Tutup: papan di dalam bingkai.
	for index: int in boards:
		var strip: float = (size.z - 0.1) / boards
		_tint = _shade(base * 1.04, 0.12)
		_add_box(
			"wood", Vector3(0.0, size.y - 0.045, -half.z + 0.05 + strip * (index + 0.5)),
			Vector3(size.x - 0.1, 0.03, strip - 0.012))
	_tint = _shade(base * 0.86, 0.05)
	for side: float in [-1.0, 1.0]:
		_add_box("wood", Vector3(side * (half.x - 0.05), size.y - 0.025, 0.0), Vector3(0.09, 0.04, size.z - 0.2))
		_add_box("wood", Vector3(0.0, size.y - 0.025, side * (half.z - 0.05)), Vector3(size.x - 0.2, 0.04, 0.09))


func _build_crate() -> void:
	_add_crate(Vector3(0.82, 0.8, 0.82), Color(1.04, 0.94, 0.8))


## Karung goni yang duduk melorot: perutnya lebar, lehernya terikat, dan mulutnya berkerut.
func _build_sack() -> void:
	var profile: Array = []
	for point: Vector2 in [
			Vector2(0.2, 0.004), Vector2(0.29, 0.02), Vector2(0.335, 0.09), Vector2(0.345, 0.18), Vector2(0.33, 0.28),
			Vector2(0.295, 0.38), Vector2(0.24, 0.47), Vector2(0.165, 0.545), Vector2(0.1, 0.595), Vector2(0.074, 0.625),
			Vector2(0.082, 0.655), Vector2(0.12, 0.7), Vector2(0.15, 0.745), Vector2(0.142, 0.75), Vector2(0.07, 0.69),
			Vector2(0.002, 0.67)]:
		profile.append(point)
	_tint = Color(1.08, 1.0, 0.9)
	var last: int = profile.size() - 1
	_add_grid(_get_tool("burlap"), 40, last, func(u: float, v: float) -> Vector3:
		var ring: Vector2 = profile[roundi(v * last)]
		var angle: float = u * TAU - PI * 0.5
		# Kerutan makin dalam mendekati ikatan; perutnya hanya bergelombang lebar.
		var crease: float = smoothstep(0.3, 0.6, ring.y) * 0.13 * cos(angle * 10.0)
		var slump: float = (0.045 * sin(angle * 3.0 + 0.6) + 0.03 * sin(angle * 2.0 + 2.0)) * (1.0 - smoothstep(0.3, 0.6, ring.y))
		var radius: float = ring.x * (1.0 + crease + slump)
		var lean: float = 0.05 * smoothstep(0.1, 0.75, ring.y)
		return Vector3(cos(angle) * radius + lean, ring.y + (0.02 * cos(angle * 5.0) if ring.y > 0.72 else 0.0),
			sin(angle) * radius * 0.94), false)
	_tint = Color(0.62, 0.46, 0.3)
	for y: float in [0.61, 0.635]:
		_ring("rope", _at(0.042, y, 0.0), 0.084, 0.014, 16)
	_tube("rope", [Vector3(0.05, 0.62, 0.09), Vector3(0.08, 0.57, 0.15), Vector3(0.1, 0.47, 0.215)], [0.013, 0.012, 0.01], 5)
	_tube("rope", [Vector3(0.03, 0.62, 0.09), Vector3(0.0, 0.58, 0.14), Vector3(-0.02, 0.52, 0.18)], [0.013, 0.012, 0.01], 5)


# --- Peti harta ---

const CHEST_HALF: Vector2 = Vector2(0.45, 0.3)
const CHEST_WALL: float = 0.46


func _build_chest_body() -> void:
	var base: Color = Color(0.98, 0.78, 0.6)
	for side: float in [-1.0, 1.0]:
		for board: int in 3:
			_tint = _shade(base, 0.11)
			_add_box(
				"wood", Vector3(0.0, 0.085 + board * 0.143, side * (CHEST_HALF.y - 0.03)),
				Vector3(CHEST_HALF.x * 2.0 - 0.02, 0.136, 0.05))
			_tint = _shade(base * 0.92, 0.1)
			_add_box(
				"wood", Vector3(side * (CHEST_HALF.x - 0.035), 0.085 + board * 0.143, 0.0),
				Vector3(0.05, 0.132, CHEST_HALF.y * 2.0 - 0.1))
		_tint = base * 0.7
		_add_box("wood", Vector3(0.0, 0.03, side * (CHEST_HALF.y - 0.015)), Vector3(CHEST_HALF.x * 2.0 + 0.02, 0.06, 0.06))
		# Pegangan cincin di samping.
		_tint = IRON
		_ring("iron", _at(side * (CHEST_HALF.x + 0.012), 0.27, 0.0, Basis(Vector3.BACK, PI * 0.5)), 0.065, 0.014, 14)
		_add_box("iron", Vector3(side * (CHEST_HALF.x - 0.002), 0.335, 0.0), Vector3(0.03, 0.05, 0.09))
	_tint = Color(0.12, 0.08, 0.07)
	_add_box("plain", Vector3(0.0, 0.16, 0.0), Vector3(0.8, 0.3, 0.48))
	# Besi sudut dan dua pita tegak dengan paku.
	for x: float in [-0.44, -0.27, 0.27, 0.44]:
		for side: float in [-1.0, 1.0]:
			_tint = _shade(IRON, 0.06)
			_add_box(
				"iron", Vector3(x, CHEST_WALL * 0.5, side * (CHEST_HALF.y - 0.012)), Vector3(0.07, CHEST_WALL - 0.01, 0.05))
			_tint = STEEL * 0.9
			for y: float in [0.1, 0.24, 0.38]:
				_nail(Vector3(x, y, side * (CHEST_HALF.y + 0.014)), 0.022)
	_tint = Color(0.9, 0.7, 0.3)
	_add_box("bronze", Vector3(0.0, 0.36, CHEST_HALF.y + 0.002), Vector3(0.19, 0.16, 0.03))
	_tint = DARK
	_add_box("plain", Vector3(0.0, 0.335, CHEST_HALF.y + 0.016), Vector3(0.026, 0.055, 0.012))
	_ball("plain", _at(0.0, 0.37, CHEST_HALF.y + 0.014, Basis.from_scale(Vector3(0.022, 0.022, 0.01))), 8, 4)


## Titik pada lengkung tutup: `ratio` 0 di engsel belakang, 1 di tepi depan. Titik nolnya di engsel.
func _lid_point(x: float, ratio: float, extra: float = 0.0) -> Vector3:
	var angle: float = PI * (1.0 - ratio)
	return Vector3(
		x, 0.045 + sin(angle) * (0.2 + extra), CHEST_HALF.y + cos(angle) * (CHEST_HALF.y + 0.01 + extra))


func _build_chest_lid() -> void:
	var base: Color = Color(1.02, 0.82, 0.63)
	var slats: int = 7
	for index: int in slats:
		_tint = _shade(base, 0.12)
		_add_grid(_get_tool("wood"), 2, 3, func(u: float, v: float) -> Vector3:
			var sink: float = -0.012 if is_zero_approx(v) or is_equal_approx(v, 1.0) else 0.0
			return _lid_point(lerpf(-0.45, 0.45, u), (index + lerpf(0.02, 0.98, v)) / slats, sink), false)
	# Bagian dalam tutup, terlihat saat petinya terbuka.
	_tint = base * 0.5
	_add_grid(_get_tool("wood"), 1, 12, func(u: float, v: float) -> Vector3:
		return _lid_point(lerpf(-0.45, 0.45, u), v, -0.03), true)
	for side: float in [-1.0, 1.0]:
		_tint = base * 0.88
		for face: float in [-1.0, 1.0]:
			_add_grid(_get_tool("wood"), 12, 1, func(u: float, v: float) -> Vector3:
				var rim: Vector3 = _lid_point(side * 0.45 + face * side * 0.0 - side * (0.0 if face > 0.0 else 0.03), u, -0.004)
				return Vector3(rim.x, lerpf(0.045, rim.y, v), rim.z), side * face > 0.0)
		_tint = base * 0.72
		_add_box("wood", Vector3(side * 0.445, 0.025, CHEST_HALF.y), Vector3(0.05, 0.05, 0.62))
		_add_box("wood", Vector3(0.0, 0.025, CHEST_HALF.y + side * 0.3), Vector3(0.94, 0.05, 0.05))
	for x: float in [-0.44, -0.27, 0.27, 0.44]:
		_tint = _shade(IRON, 0.06)
		for edge: float in [-1.0, 1.0]:
			_add_grid(_get_tool("iron"), 1, 14, func(u: float, v: float) -> Vector3:
				return _lid_point(x + edge * 0.036, v, lerpf(-0.01, 0.02, u)), edge > 0.0)
		_add_grid(_get_tool("iron"), 1, 14, func(u: float, v: float) -> Vector3:
			return _lid_point(lerpf(x - 0.036, x + 0.036, u), v, 0.02), false)
		_tint = STEEL * 0.9
		for ratio: float in [0.2, 0.42, 0.64, 0.86]:
			_nail(_lid_point(x, ratio, 0.02), 0.024)
	# Lidah kunci yang menggantung di depan.
	_tint = Color(0.93, 0.73, 0.32)
	_add_box("bronze", Vector3(0.0, 0.02, CHEST_HALF.y * 2.0 + 0.04), Vector3(0.12, 0.13, 0.03))
	_ring("bronze", _at(0.0, -0.045, CHEST_HALF.y * 2.0 + 0.05, Basis(Vector3.RIGHT, PI * 0.5)), 0.026, 0.009, 10)


# --- Perabot dan kayu ---

func _build_stool() -> void:
	var base: Color = Color(1.0, 0.87, 0.72)
	_plank_disc(_at(0.0, 0.46, 0.0), 0.225, 3, base, 0.02)
	_tint = base * 0.85
	_turned("wood", Transform3D.IDENTITY, [
		Vector2(0.002, 0.39), Vector2(0.2, 0.39), Vector2(0.235, 0.405), Vector2(0.24, 0.44), Vector2(0.225, 0.459)], 20)
	var feet: Array[Vector3] = []
	for index: int in 3:
		var out: Vector3 = Vector3.BACK.rotated(Vector3.UP, TAU * index / 3.0 + 0.35)
		feet.append(out)
		_tint = _shade(base * 0.8, 0.07)
		_tube("wood", [out * 0.12 + Vector3.UP * 0.4, out * 0.165 + Vector3.UP * 0.2, out * 0.215 + Vector3.UP * 0.008],
			[0.03, 0.037, 0.026], 8)
	_tint = base * 0.72
	for index: int in 3:
		_rod("wood", feet[index] * 0.17 + Vector3.UP * 0.18, feet[(index + 1) % 3] * 0.17 + Vector3.UP * 0.18, 0.016, 0.016, 6)


## Gelondong kayu di sepanjang sumbu Y `place`: kulit kayu yang tidak bulat sempurna dan lingkar tahun di ujungnya.
func _add_log(place: Transform3D, length: float, radius: float, phase: float, is_lower_open: bool = true) -> void:
	var lumps: Callable = func(angle: float) -> float:
		return 1.0 + 0.035 * sin(angle * 3.0 + phase) + 0.02 * sin(angle * 7.0 - phase)
	_tint = _shade(Color(1.12, 1.02, 0.95), 0.1)
	_turned("bark", place, [
		Vector2(radius * 0.88, 0.0), Vector2(radius * 0.99, 0.004), Vector2(radius * 1.02, length * 0.3),
		Vector2(radius * 0.98, length * 0.7), Vector2(radius, length - 0.004), Vector2(radius * 0.88, length)], 18, 1.0, false, lumps)
	_tint = _shade(Color.WHITE, 0.08)
	_disc("log_end", place * _at(0.0, length - 0.003, 0.0, Basis(Vector3.UP, phase)), radius * 0.9, 18)
	if is_lower_open:
		_disc("log_end", place * _at(0.0, 0.003, 0.0, Basis(Vector3.RIGHT, PI)), radius * 0.9, 18)


func _build_log_pile() -> void:
	var along: Basis = Basis(Vector3.RIGHT, PI * 0.5)
	for entry: Array in [
			[-0.36, 0.175, 0.172, 0.03], [0.0, 0.17, 0.168, -0.04], [0.36, 0.178, 0.175, 0.0],
			[-0.185, 0.475, 0.168, -0.02], [0.175, 0.472, 0.165, 0.05]]:
		var length: float = 1.56 + entry[3]
		_add_log(_at(entry[0], entry[1], -length * 0.5 + entry[3], along * Basis(Vector3.UP, entry[0] * 5.0)), length, entry[2], entry[0] * 9.0)
	# Pangkal dahan yang dipotong.
	_tint = Color(1.0, 0.9, 0.84)
	_rod("bark", Vector3(0.2, 0.55, 0.3), Vector3(0.3, 0.69, 0.33), 0.05, 0.042, 9)
	_tint = Color.WHITE
	_disc("log_end", _at(0.3085, 0.7025, 0.3325, Basis(Vector3.BACK, -0.62)), 0.034, 10)


func _build_stump() -> void:
	# Akar pangkalnya melebar tidak rata.
	var profile: Array = [
		Vector2(0.352, 0.0), Vector2(0.338, 0.05), Vector2(0.322, 0.13), Vector2(0.31, 0.26), Vector2(0.302, 0.4),
		Vector2(0.298, 0.445), Vector2(0.262, 0.452)]
	_tint = Color(1.12, 1.02, 0.95)
	_add_grid(_get_tool("bark"), 36, profile.size() - 1, func(u: float, v: float) -> Vector3:
		var ring: Vector2 = profile[roundi(v * (profile.size() - 1))]
		var angle: float = u * TAU - PI * 0.5
		var root: float = (1.0 - smoothstep(0.0, 0.2, ring.y)) * 0.08 * cos(angle * 5.0 + 0.7)
		var radius: float = ring.x * (1.0 + root + 0.03 * sin(angle * 3.0) + 0.018 * sin(angle * 9.0))
		return Vector3(cos(angle) * radius, ring.y, sin(angle) * radius), false)
	_tint = Color.WHITE
	_disc("log_end", _at(0.0, 0.45, 0.0), 0.272, 24)
	# Kapak yang tertancap: gagang melengkung dan kepala besi yang menipis ke mata.
	_tint = Color(1.0, 0.82, 0.62)
	_tube("wood", [
		Vector3(0.02, 0.6, 0.0), Vector3(0.14, 0.76, 0.0), Vector3(0.24, 0.92, 0.0), Vector3(0.31, 1.06, 0.0),
		Vector3(0.36, 1.13, 0.0)], [0.026, 0.024, 0.023, 0.025, 0.033], 8)
	var tilt: Transform3D = _at(0.03, 0.61, 0.0, Basis(Vector3.BACK, -0.68))
	for piece: Array in [[IRON, 0.05, -0.05, 0.036, 0.032, 0.05, 0.05], [STEEL, -0.045, -0.19, 0.032, 0.005, 0.05, 0.1]]:
		_tint = piece[0]
		_add_axe_part(tilt, piece[1], piece[2], piece[3], piece[4], piece[5], piece[6])


## Baji kepala kapak dari `x_from` ke `x_to` (arah mata = -Y benda), menipis dan melebar.
func _add_axe_part(
		place: Transform3D, y_from: float, y_to: float, thick_from: float, thick_to: float, wide_from: float,
		wide_to: float) -> void:
	_add_grid(_get_tool("iron"), 4, 3, func(u: float, v: float) -> Vector3:
		var ends: float = 0.0 if roundi(v * 3.0) in [0, 3] else 1.0
		var ratio: float = 0.0 if roundi(v * 3.0) <= 1 else 1.0
		var corner: Vector2 = [Vector2(-1, -1), Vector2(1, -1), Vector2(1, 1), Vector2(-1, 1), Vector2(-1, -1)][roundi(u * 4.0)]
		return place * Vector3(
			corner.x * lerpf(wide_from, wide_to, ratio) * ends, lerpf(y_from, y_to, ratio),
			corner.y * lerpf(thick_from, thick_to, ratio) * ends), true)


func _build_anvil() -> void:
	# Balok kayu berikat besi.
	_tint = Color(0.95, 0.82, 0.68)
	_turned("wood", Transform3D.IDENTITY, [
		Vector2(0.35, 0.0), Vector2(0.335, 0.05), Vector2(0.315, 0.3), Vector2(0.305, 0.47), Vector2(0.29, 0.49)],
		20, 1.0, true)
	_tint = Color.WHITE
	_disc("log_end", _at(0.0, 0.489, 0.0), 0.292, 20)
	_tint = IRON * 0.85
	_hoop("iron", 0.07, 0.06, 0.332, 0.328, 0.014, 20)
	_hoop("iron", 0.36, 0.06, 0.31, 0.306, 0.014, 20)
	# Kaki, pinggang, dan badan paron, ditutup muka yang mengilap.
	_tint = IRON * 1.05
	_loft("iron", [
		Vector4(0.488, 0.27, 0.16, 0.04), Vector4(0.535, 0.27, 0.16, 0.04), Vector4(0.56, 0.2, 0.12, 0.04),
		Vector4(0.6, 0.15, 0.09, 0.04), Vector4(0.635, 0.17, 0.095, 0.04), Vector4(0.67, 0.29, 0.13, 0.07),
		Vector4(0.7, 0.38, 0.145, 0.07), Vector4(0.77, 0.385, 0.145, 0.07)])
	_tint = STEEL
	_loft("iron", [
		Vector4(0.768, 0.385, 0.148, 0.07), Vector4(0.785, 0.38, 0.142, 0.07), Vector4(0.786, 0.001, 0.001, 0.07)])
	# Tanduk: tebal di pangkal, melengkung naik ke ujung.
	_tint = IRON * 1.2
	_tube("iron", [
		Vector3(-0.27, 0.695, 0.0), Vector3(-0.38, 0.7, 0.0), Vector3(-0.5, 0.715, 0.0), Vector3(-0.62, 0.737, 0.0),
		Vector3(-0.72, 0.757, 0.0), Vector3(-0.77, 0.766, 0.0)], [0.085, 0.083, 0.068, 0.045, 0.022, 0.01], 14)
	# Palu bersandar di balok.
	_tint = Color(0.9, 0.74, 0.56)
	_rod("wood", Vector3(0.44, 0.03, 0.24), Vector3(0.36, 0.44, 0.18), 0.02, 0.018, 7)
	_tint = IRON * 1.15
	_add_box("iron", Vector3(0.44, 0.045, 0.24), Vector3(0.18, 0.085, 0.085), Basis(Vector3.UP, 0.5))


# --- Dudukan zirah ---

func _build_armor_stand() -> void:
	var wood: Color = Color(0.92, 0.8, 0.66)
	_tint = wood * 0.85
	_add_box("wood", Vector3(0.0, 0.04, 0.0), Vector3(0.6, 0.08, 0.1), Basis(Vector3.UP, 0.78))
	_add_box("wood", Vector3(0.0, 0.045, 0.0), Vector3(0.6, 0.08, 0.1), Basis(Vector3.UP, -0.78))
	_tint = wood
	_rod("wood", Vector3(0.0, 0.05, 0.0), Vector3(0.0, 1.42, 0.0), 0.045, 0.04, 8)
	_rod("wood", Vector3(-0.34, 1.21, 0.0), Vector3(0.34, 1.21, 0.0), 0.03, 0.03, 7)
	# Rok kulit berlapis pelat, lalu pelat dada dengan lekuk pinggang.
	_tint = Color(0.42, 0.27, 0.18)
	_turned("cloth", Transform3D.IDENTITY, [Vector2(0.27, 0.62), Vector2(0.25, 0.7), Vector2(0.19, 0.85)], 20, 0.76)
	for layer: int in 3:
		_tint = _shade(STEEL * 0.88, 0.04)
		var y: float = 0.69 + layer * 0.052
		_turned("iron", Transform3D.IDENTITY, [
			Vector2(0.262 - layer * 0.021, y), Vector2(0.264 - layer * 0.021, y + 0.012), Vector2(0.222 - layer * 0.016, y + 0.068)],
			20, 0.78)
	_tint = STEEL
	_turned("iron", Transform3D.IDENTITY, [
		Vector2(0.19, 0.83), Vector2(0.185, 0.87), Vector2(0.215, 0.95), Vector2(0.262, 1.06), Vector2(0.278, 1.14),
		Vector2(0.262, 1.22), Vector2(0.2, 1.29), Vector2(0.13, 1.315)], 24, 0.74, false,
		# Rusuk tegak di tengah dada.
		func(angle: float) -> float: return 1.0 + 0.08 * exp(-pow((angle - PI * 0.5) / 0.16, 2.0)))
	_tint = Color(0.86, 0.66, 0.3)
	_ring("bronze", Transform3D(Basis.from_scale(Vector3(1.0, 1.0, 0.74)), Vector3(0.0, 0.865, 0.0)), 0.192, 0.016)
	_ring("bronze", Transform3D(Basis.from_scale(Vector3(1.0, 1.0, 0.8)), Vector3(0.0, 1.315, 0.0)), 0.125, 0.015)
	# Pelindung bahu bertumpuk.
	for side: float in [-1.0, 1.0]:
		for layer: int in 3:
			_tint = _shade(STEEL * (0.98 - layer * 0.06), 0.03)
			var turn: Basis = Basis(Vector3.BACK, -side * (0.5 + layer * 0.32))
			var size: float = 0.125 - layer * 0.008
			_turned("iron", _at(side * (0.27 + layer * 0.035), 1.225 - layer * 0.05, 0.0, turn), [
				Vector2(size, 0.0), Vector2(size * 1.02, 0.012), Vector2(size * 0.9, 0.055), Vector2(size * 0.6, 0.09),
				Vector2(0.002, 0.105)], 14)
	# Helm bercelah mata dengan jambul.
	_tint = STEEL * 1.02
	_turned("iron", Transform3D.IDENTITY, [
		Vector2(0.15, 1.37), Vector2(0.135, 1.4), Vector2(0.14, 1.47), Vector2(0.148, 1.54), Vector2(0.142, 1.6),
		Vector2(0.115, 1.66), Vector2(0.065, 1.7), Vector2(0.002, 1.712)], 20, 1.08)
	_tint = DARK
	for side: float in [-1.0, 1.0]:
		var slit: Array = []
		for index: int in 4:
			var angle: float = PI * 0.5 + side * lerpf(0.12, 0.75, index / 3.0)
			slit.append(Vector3(cos(angle) * 0.142, 1.545 + index * 0.004, sin(angle) * 0.154))
		_tube("plain", slit, [0.013, 0.015, 0.015, 0.011], 6)
		for index: int in 3:
			_ball("plain", _at(side * (0.035 + index * 0.028), 1.45, 0.146 - index * 0.008, Basis.from_scale(Vector3.ONE * 0.009)), 6, 4)
	_tint = Color(0.86, 0.66, 0.3)
	_tube("bronze", [Vector3(0.0, 1.4, 0.15), Vector3(0.0, 1.5, 0.162), Vector3(0.0, 1.6, 0.155), Vector3(0.0, 1.68, 0.1), Vector3(0.0, 1.715, 0.0)],
		[0.012, 0.014, 0.014, 0.013, 0.012], 6)
	_tint = Color(0.72, 0.17, 0.16)
	_tube("cloth", [
		Vector3(0.0, 1.71, 0.06), Vector3(0.0, 1.775, 0.0), Vector3(0.0, 1.76, -0.09), Vector3(0.0, 1.68, -0.17),
		Vector3(0.0, 1.56, -0.21)], [0.02, 0.042, 0.05, 0.042, 0.012], 8)
	# Perisai kayu berbingkai besi, bersandar di depan tiang.
	var lean: Transform3D = _at(0.38, 0.35, 0.24, Basis(Vector3.RIGHT, PI * 0.5 - 0.24))
	_plank_disc(lean, 0.31, 5, Color(0.86, 0.5, 0.4), 0.035)
	_tint = IRON * 1.2
	_ring("iron", lean * _at(0.0, -0.01, 0.0), 0.315, 0.026, 24)
	_tint = STEEL * 0.95
	_turned("iron", lean, [
		Vector2(0.105, 0.002), Vector2(0.098, 0.018), Vector2(0.075, 0.022), Vector2(0.062, 0.055), Vector2(0.03, 0.078),
		Vector2(0.002, 0.082)], 14)
	for index: int in 8:
		var angle: float = TAU * index / 8.0
		_nail(lean * Vector3(cos(angle) * 0.26, 0.004, sin(angle) * 0.26), 0.022)


## Gelas kayu berikat besi di `place`; gagangnya diputar `turn`.
func _add_mug(place: Transform3D, turn: float, has_foam: bool) -> void:
	var staves: int = 9
	for index: int in staves:
		_tint = _shade(Color(1.0, 0.84, 0.66), 0.13)
		_add_grid(_get_tool("wood"), 2, 2, func(u: float, v: float) -> Vector3:
			var angle: float = TAU * (index + lerpf(0.03, 0.97, v)) / staves
			var radius: float = lerpf(0.086, 0.074, u) - (0.0 if is_equal_approx(v, 0.5) else 0.003)
			return place * Vector3(cos(angle) * radius, u * 0.175, sin(angle) * radius), true)
	_tint = IRON
	_hoop("iron", 0.03, 0.022, 0.082, 0.08, 0.008, 16, place)
	_hoop("iron", 0.128, 0.02, 0.075, 0.074, 0.008, 16, place)
	# Busa yang meluap di bibirnya, atau rongga gelas kosong.
	if has_foam:
		_tint = Color(0.98, 0.95, 0.86)
		_ball("plain", place * _at(0.0, 0.172, 0.0, Basis.from_scale(Vector3(0.074, 0.03, 0.074))), 12, 6)
		_ball("plain", place * _at(0.03, 0.186, 0.02, Basis.from_scale(Vector3(0.036, 0.022, 0.034))), 8, 5)
		_ball("plain", place * _at(-0.025, 0.184, 0.028, Basis.from_scale(Vector3(0.03, 0.02, 0.03))), 8, 5)
	else:
		_tint = Color(0.3, 0.2, 0.14)
		_turned("wood", place, [Vector2(0.074, 0.175), Vector2(0.062, 0.175), Vector2(0.06, 0.1), Vector2(0.002, 0.095)], 14)
	_tint = Color(0.86, 0.7, 0.54)
	var handle: Array = []
	for index: int in 7:
		var angle: float = lerpf(-PI * 0.5, PI * 0.5, index / 6.0)
		handle.append(place * Vector3(0.072 + cos(angle) * 0.058, 0.09 + sin(angle) * 0.05, 0.0).rotated(Vector3.UP, turn))
	_tube("wood", handle, [0.013, 0.013, 0.014, 0.014, 0.014, 0.013, 0.013], 6)


func _build_mug_pair() -> void:
	_add_mug(_at(-0.16, 0.0, 0.04), PI, true)
	_add_mug(_at(0.16, 0.0, -0.05), 0.0, true)


## Di atas Table.tscn (permukaannya Y nol): piring berbibir berisi roti, dan segelas minuman.
func _build_tableware() -> void:
	var plate: Transform3D = _at(-0.35, 0.0, 0.1)
	_tint = Color(0.9, 0.87, 0.8)
	_turned("plain", plate, [
		Vector2(0.1, 0.0), Vector2(0.115, 0.008), Vector2(0.17, 0.03), Vector2(0.172, 0.036), Vector2(0.12, 0.02), Vector2(0.002, 0.016)], 24)
	_tint = Color(0.36, 0.5, 0.66)
	_ring("plain", plate * _at(0.0, 0.034, 0.0), 0.163, 0.004, 24)
	_tint = Color(0.78, 0.52, 0.27)
	_ball("plain", plate * _at(0.0, 0.05, 0.0, Basis(Vector3.UP, 0.5) * Basis.from_scale(Vector3(0.105, 0.05, 0.062))), 14, 7)
	_tint = Color(0.93, 0.76, 0.5)
	for offset: float in [-0.05, 0.0, 0.05]:
		_ball("plain", plate * Transform3D(
			Basis(Vector3.UP, 1.3) * Basis.from_scale(Vector3(0.04, 0.012, 0.009)),
			Vector3(offset * 0.88, 0.098 - absf(offset) * 0.14, -offset * 0.48)), 8, 5)
	_add_mug(_at(0.3, 0.0, -0.1), -0.6, false)


# --- Gagak pos dan kurungannya ---

func _build_raven_cage() -> void:
	_add_crate(Vector3(0.9, 0.6, 0.72), Color(0.94, 0.8, 0.66), 4, false)
	_tint = IRON * 0.8
	_turned("iron", Transform3D.IDENTITY, [
		Vector2(0.4, 0.6), Vector2(0.425, 0.615), Vector2(0.425, 0.65), Vector2(0.4, 0.66), Vector2(0.002, 0.655)], 24, 0.84)
	# Jeruji yang melengkung menjadi kubah.
	_tint = IRON * 1.1
	for index: int in 16:
		var out: Vector3 = Vector3(cos(TAU * index / 16.0), 0.0, sin(TAU * index / 16.0) * 0.84)
		_tube("iron", [
			out * 0.4 + Vector3.UP * 0.65, out * 0.4 + Vector3.UP * 1.22, out * 0.365 + Vector3.UP * 1.36,
			out * 0.26 + Vector3.UP * 1.48, out * 0.12 + Vector3.UP * 1.555, out * 0.02 + Vector3.UP * 1.58],
			[0.012, 0.012, 0.012, 0.012, 0.011, 0.01], 5)
	var oval: Basis = Basis.from_scale(Vector3(1.0, 1.0, 0.84))
	for y: float in [0.95, 1.22]:
		_ring("iron", Transform3D(oval, Vector3(0.0, y, 0.0)), 0.405, 0.016, 28)
	_ball("iron", _at(0.0, 1.585, 0.0, Basis.from_scale(Vector3(0.05, 0.035, 0.05))), 10, 5)
	_ring("iron", _at(0.0, 1.66, 0.0, Basis(Vector3.RIGHT, PI * 0.5)), 0.05, 0.012, 14)
	# Tenggeran.
	_tint = Color(0.8, 0.64, 0.5)
	_rod("wood", Vector3(0.0, 0.76, -0.32), Vector3(0.0, 0.76, 0.32), 0.02, 0.02, 7)


## Menghadap kiri, kakinya di tenggeran kurungan (Y 0,78).
func _build_raven() -> void:
	var black: Color = Color(0.13, 0.13, 0.19)
	_tint = black
	_turned("plain", _at(0.1, 0.83, 0.0, Basis(Vector3.BACK, 0.62)), [
		Vector2(0.002, -0.03), Vector2(0.055, 0.0), Vector2(0.09, 0.07), Vector2(0.105, 0.15), Vector2(0.097, 0.23),
		Vector2(0.074, 0.3), Vector2(0.062, 0.35), Vector2(0.05, 0.4)], 14, 0.92)
	_ball("plain", _at(-0.135, 1.115, 0.0, Basis.from_scale(Vector3(0.078, 0.07, 0.066))), 14, 8)
	# Sayap terlipat dengan tiga lapis bulu terbang.
	for side: float in [-1.0, 1.0]:
		_tint = black * 1.35
		_ball("plain", Transform3D(
			Basis(Vector3.BACK, 0.72) * Basis.from_scale(Vector3(0.072, 0.17, 0.028)), Vector3(0.045, 0.945, side * 0.088)), 12, 8)
		for layer: int in 3:
			_tint = black * (1.15 - layer * 0.15)
			_ball("plain", Transform3D(
				Basis(Vector3.BACK, 0.82 + layer * 0.07) * Basis.from_scale(Vector3(0.03, 0.15, 0.014)),
				Vector3(0.135 + layer * 0.022, 0.865 - layer * 0.022, side * (0.078 - layer * 0.012))), 8, 6)
		_tint = Color(0.96, 0.84, 0.42)
		_ball("plain", _at(-0.158, 1.128, side * 0.056, Basis.from_scale(Vector3(0.015, 0.015, 0.012))), 8, 5)
		_tint = Color(0.03, 0.03, 0.04)
		_ball("plain", _at(-0.161, 1.129, side * 0.066, Basis.from_scale(Vector3(0.008, 0.009, 0.006))), 6, 4)
		# Kaki dan cakarnya.
		_tint = Color(0.3, 0.28, 0.3)
		_rod("plain", Vector3(0.03, 0.87, side * 0.04), Vector3(0.0, 0.785, side * 0.045), 0.011, 0.009, 5)
		for toe: float in [-0.018, 0.0, 0.018]:
			_tube("plain", [
				Vector3(0.0, 0.79, side * 0.045 + toe * 0.5), Vector3(-0.028, 0.787, side * 0.045 + toe),
				Vector3(-0.042, 0.765, side * 0.045 + toe)], [0.008, 0.007, 0.004], 5)
	# Ekor kipas.
	for feather: int in 5:
		_tint = black * (0.9 + 0.12 * (feather % 2))
		var spread: float = (feather - 2) * 0.13
		_add_box(
			"plain", Vector3(0.235, 0.725 - absf(spread) * 0.05, spread * 0.17), Vector3(0.24, 0.012, 0.036),
			Basis(Vector3.UP, -spread) * Basis(Vector3.BACK, -0.75))
	_tint = Color(0.26, 0.25, 0.28)
	_tube("plain", [Vector3(-0.195, 1.115, 0.0), Vector3(-0.245, 1.112, 0.0), Vector3(-0.29, 1.095, 0.0), Vector3(-0.305, 1.075, 0.0)],
		[0.034, 0.028, 0.015, 0.004], 8)


# --- Tumbuhan pesisir ---

## Helai daun berbentuk wajik pipih dari `from` ke `to`.
func _leaf(from: Vector3, to: Vector3, width: Vector3, normal: Vector3) -> void:
	var tool: SurfaceTool = _get_tool("cloth")
	var middle: Vector3 = from.lerp(to, 0.35)
	for point: Vector3 in [from, middle + width, to, from, to, middle - width]:
		tool.set_normal(normal)
		tool.set_uv(Vector2(point.x, point.z))
		tool.add_vertex(point)


func _palm_spine(ratio: float) -> Vector3:
	return Vector3(0.62 * ratio * ratio, ratio * 3.86, 0.0)


## Batang melengkung beruas: tiap ruas sedikit melebar ke atas dan berakhir di cincin bekas pelepah.
func _build_palm_trunk() -> void:
	var rings: int = 24
	for index: int in rings:
		var low: float = float(index) / rings
		var high: float = float(index + 1) / rings
		var radius: float = lerpf(0.18, 0.105, low) + 0.11 * exp(-low * 13.0)
		_tint = _shade(Color(1.45, 1.35, 1.2), 0.07)
		_add_grid(_get_tool("wood"), 3, 14, func(v: float, u: float) -> Vector3:
			var angle: float = u * TAU
			var step: int = roundi(v * 3.0)
			var reach: float = radius * [0.95, 0.99, 1.05, 0.93][step]
			var notch: float = 0.012 * sin(angle * 3.0 + index * 1.9) * float(step == 2)
			return _palm_spine(lerpf(low, high, [0.0, 0.5, 0.94, 1.02][step])) + Vector3(cos(angle) * reach, notch, sin(angle) * reach), true)


func _build_palm_crown() -> void:
	var spine: Callable = _palm_spine
	var crown: Vector3 = spine.call(1.0) + Vector3.UP * 0.04
	_tint = Color(0.5, 0.42, 0.24)
	_ball("plain", _at(crown.x, crown.y - 0.02, 0.0, Basis.from_scale(Vector3(0.15, 0.2, 0.15))), 10, 6)
	for index: int in 14:
		var is_upper: bool = index % 2 == 0
		var yaw: float = TAU * index / 14.0 + _random.randf_range(-0.12, 0.12)
		var out: Vector3 = Vector3(cos(yaw), 0.0, sin(yaw))
		var side: Vector3 = Vector3(-out.z, 0.0, out.x)
		var reach: float = _random.randf_range(1.45, 1.75) * (0.9 if is_upper else 1.0)
		var rise: float = _random.randf_range(0.95, 1.2) if is_upper else _random.randf_range(0.45, 0.62)
		var drop: float = 1.35 if is_upper else 1.3
		var rib: Callable = func(ratio: float) -> Vector3:
			return crown + out * reach * (ratio - 0.12 * ratio * ratio) + Vector3.UP * (rise * ratio - drop * ratio * ratio)
		var green: Color = Color(0.25, 0.46, 0.17) if is_upper else Color(0.17, 0.35, 0.14)
		_tint = Color(0.5, 0.55, 0.26)
		var path: Array = []
		for point: int in 7:
			path.append(rib.call(point / 6.0))
		_tube("plain", path, [0.03, 0.024, 0.02, 0.016, 0.012, 0.008, 0.004], 5)
		# Anak daun berpasangan, makin pendek ke pangkal dan ujung, terkulai di kedua sisi tulangnya.
		var pairs: int = 17
		for pair: int in pairs:
			var ratio: float = lerpf(0.12, 0.98, float(pair) / (pairs - 1))
			var length: float = 0.46 * sin(PI * clampf(ratio * 0.82 + 0.14, 0.0, 1.0)) + 0.08
			var base: Vector3 = rib.call(ratio)
			var forward: Vector3 = (rib.call(ratio + 0.02) - base).normalized()
			for flank: float in [-1.0, 1.0]:
				_tint = _shade(green, 0.16)
				var tip: Vector3 = base + (side * flank * 0.8 + forward * 0.62 + Vector3.DOWN * 0.34) * length
				_leaf(base, tip, forward * 0.036, (Vector3.UP + side * flank * 0.45 + out * 0.2).normalized())
	for offset: Vector3 in [Vector3(0.17, -0.2, 0.13), Vector3(-0.15, -0.2, 0.15), Vector3(0.02, -0.22, -0.19), Vector3(0.02, -0.25, 0.2)]:
		_tint = _shade(Color(0.42, 0.27, 0.15), 0.12)
		_ball("plain", Transform3D(Basis.from_scale(Vector3(0.11, 0.13, 0.11)), crown + offset), 12, 7)


## Kuali bubur di atas api: dua tiang bercabang, palang, rantai, panci besi berperut, dan sendok kayu.
func _build_cook_pot() -> void:
	for side: float in [-1.0, 1.0]:
		_tint = _shade(Color(0.72, 0.6, 0.5), 0.05)
		var foot: Vector3 = Vector3(side * 0.56, 0.0, 0.0)
		var fork: Vector3 = Vector3(side * 0.5, 0.9, 0.0)
		_tube("wood", [foot, foot.lerp(fork, 0.5) + Vector3(0, 0, 0.012), fork], [0.036, 0.031, 0.028], 8)
		for prong: float in [-1.0, 1.0]:
			_rod("wood", fork - Vector3(0, 0.02, 0), fork + Vector3(0, 0.13, prong * 0.075), 0.026, 0.017, 7)
		# Batu penahan di kaki tiangnya.
		for index: int in 3:
			_tint = _shade(Color(0.52, 0.52, 0.56), 0.1)
			var angle: float = TAU * index / 3.0 + side
			_ball("tile", Transform3D(Basis.from_scale(Vector3(0.07, 0.05, 0.06)), foot + Vector3(cos(angle) * 0.08, 0.02, sin(angle) * 0.08)), 7, 4)
	_tint = Color(0.66, 0.54, 0.45)
	_rod("wood", Vector3(-0.66, 0.945, 0.0), Vector3(0.66, 0.955, 0.0), 0.028, 0.024, 8)
	# Rantai penggantung.
	_tint = IRON
	for index: int in 4:
		var turn: Basis = Basis(Vector3.UP, PI * 0.5 * (index % 2)) * Basis(Vector3.RIGHT, PI * 0.5)
		_ring("iron", _at(0.0, 0.9 - index * 0.036, 0.0, turn), 0.022, 0.006, 10)
	var bail: Array = []
	for step: int in 11:
		var angle: float = PI * step / 10.0
		bail.append(Vector3(cos(angle) * 0.265, 0.6 + sin(angle) * 0.175, 0.0))
	_tube("iron", bail, [0.011, 0.011, 0.011, 0.011, 0.011, 0.011, 0.011, 0.011, 0.011, 0.011, 0.011], 6)
	# Panci: perut membulat, leher menyempit, bibir tebal, dan bagian dalam yang terlihat.
	_tint = Color(0.23, 0.23, 0.26)
	_turned("plain", Transform3D.IDENTITY, [
		Vector2(0.002, 0.3), Vector2(0.12, 0.305), Vector2(0.21, 0.35), Vector2(0.262, 0.42), Vector2(0.27, 0.49), Vector2(0.245, 0.565),
		Vector2(0.238, 0.59), Vector2(0.272, 0.605), Vector2(0.274, 0.628), Vector2(0.25, 0.632), Vector2(0.222, 0.6), Vector2(0.22, 0.56)], 28)
	_tint = Color(0.32, 0.32, 0.36)
	_ring("iron", _at(0.0, 0.5, 0.0), 0.268, 0.008, 28)
	for side: float in [-1.0, 1.0]:
		_ring("iron", _at(side * 0.268, 0.595, 0.0, Basis(Vector3.RIGHT, PI * 0.5)), 0.026, 0.009, 10)
	for index: int in 3:
		var angle: float = TAU * index / 3.0 + 0.5
		var out: Vector3 = Vector3(cos(angle), 0.0, sin(angle))
		_rod("iron", out * 0.15 + Vector3.UP * 0.33, out * 0.18 + Vector3.UP * 0.25, 0.024, 0.014, 6)
	_tint = Color(0.82, 0.5, 0.2)
	_disc("plain", _at(0.0, 0.595, 0.0), 0.225, 24)
	for index: int in 9:
		var angle: float = index * 2.4
		var place: Vector3 = Vector3(cos(angle), 0.0, sin(angle)) * (0.05 + 0.016 * index) + Vector3.UP * 0.596
		_tint = [Color(0.9, 0.36, 0.14), Color(0.42, 0.6, 0.2), Color(0.95, 0.85, 0.58)][index % 3]
		_ball("plain", Transform3D(Basis.from_scale(Vector3(0.026, 0.013, 0.022)), place), 7, 4)
	_tint = Color(0.86, 0.68, 0.5)
	_rod("wood", Vector3(0.06, 0.58, 0.08), Vector3(0.24, 0.8, 0.14), 0.012, 0.014, 7)


## Cabang karang yang bercabang lagi, ujungnya membulat lebih terang.
func _add_coral_branch(from: Vector3, direction: Vector3, length: float, radius: float, paint: Color, forks: int) -> void:
	var bend: Vector3 = _jitter(0.16)
	var middle: Vector3 = from + (direction + bend).normalized() * length * 0.55
	var tip: Vector3 = middle + (direction - bend * 0.6 + Vector3.UP * 0.25).normalized() * length * 0.45
	_tint = _shade(paint, 0.07)
	_tube("plain", [from, from.lerp(middle, 0.5), middle, tip], [radius * 1.15, radius, radius * 0.88, radius * 0.72], 8)
	if forks == 0:
		_tint = paint.lerp(Color(1.0, 0.94, 0.86), 0.55)
		_ball("plain", Transform3D(Basis.from_scale(Vector3.ONE * radius * 0.86), tip), 8, 5)
		return
	var side: Vector3 = direction.cross(Vector3.UP + _jitter(0.7)).normalized()
	for flank: float in [-1.0, 1.0]:
		_add_coral_branch(
			tip, (direction + side * flank * _random.randf_range(0.5, 0.75)).normalized(), length * 0.62, radius * 0.74, paint, forks - 1)
	if forks > 1:
		_add_coral_branch(middle, (direction * 0.5 + side + Vector3.UP * 0.4).normalized(), length * 0.42, radius * 0.6, paint, 0)


func _build_coral() -> void:
	_tint = Color(0.95, 0.97, 1.02)
	_turned("rock", Transform3D.IDENTITY, [
		Vector2(0.72, -0.02), Vector2(0.7, 0.12), Vector2(0.58, 0.27), Vector2(0.36, 0.38), Vector2(0.002, 0.42)], 18, 0.92, false,
		func(angle: float) -> float: return 1.0 + 0.08 * sin(angle * 4.0 + 1.0) + 0.06 * sin(angle * 7.0))
	var pink: Color = Color(0.88, 0.38, 0.44)
	var orange: Color = Color(0.94, 0.56, 0.28)
	var violet: Color = Color(0.58, 0.4, 0.7)
	_add_coral_branch(Vector3(0.0, 0.32, -0.02), Vector3(0.05, 1.0, 0.0), 0.7, 0.11, pink, 2)
	_add_coral_branch(Vector3(-0.24, 0.26, 0.04), Vector3(-0.42, 1.0, 0.12).normalized(), 0.56, 0.09, pink, 2)
	_add_coral_branch(Vector3(0.3, 0.24, 0.1), Vector3(0.45, 1.0, 0.2).normalized(), 0.5, 0.085, orange, 2)
	_add_coral_branch(Vector3(0.02, 0.26, 0.34), Vector3(-0.1, 1.0, 0.5).normalized(), 0.32, 0.07, orange, 1)
	_add_coral_branch(Vector3(0.12, 0.3, -0.3), Vector3(0.2, 1.0, -0.35).normalized(), 0.5, 0.08, violet, 2)
	# Karang tabung di kakinya.
	for index: int in 6:
		var angle: float = 2.1 + index * 0.23
		var foot: Vector3 = Vector3(cos(angle) * 0.5, 0.2, sin(angle) * 0.46)
		var height: float = _random.randf_range(0.16, 0.3)
		_tint = _shade(violet, 0.1)
		_turned("plain", _at(foot.x, foot.y, foot.z), [
			Vector2(0.04, 0.0), Vector2(0.044, height * 0.7), Vector2(0.056, height), Vector2(0.034, height), Vector2(0.03, height - 0.05)], 9)
		_tint = violet * 0.35
		_disc("plain", _at(foot.x, foot.y + height - 0.03, foot.z), 0.034, 8)


# --- Bendera ---

## Titik kain yang berkibar; `x` dan `y` dari ujung atas tiang. Dekat tiang kainnya diam.
func _flag_point(x: float, y: float, lift: float = 0.0) -> Vector3:
	var free: float = clampf(x / 2.2, 0.0, 1.0)
	var wave: float = sin(x * 4.2 + y * 0.9) * 0.15 * free + sin(x * 8.0 - y * 2.0) * 0.03 * free
	return Vector3(x, y - 0.1 * free * free, wave + lift)


func _add_cloth(from: Vector2, to: Vector2, lift: float, columns: int = 24, rows: int = 8) -> void:
	_add_grid(_get_tool("cloth"), columns, rows, func(u: float, v: float) -> Vector3:
		return _flag_point(lerpf(from.x, to.x, u), lerpf(from.y, to.y, v), lift), true)


## Pita miring di atas kain, di kedua mukanya.
func _add_stripe(from: Vector2, to: Vector2, width: float) -> void:
	var side: Vector2 = (to - from).normalized().orthogonal() * width * 0.5
	for lift: float in [-0.012, 0.012]:
		_add_grid(_get_tool("cloth"), 12, 2, func(u: float, v: float) -> Vector3:
			var point: Vector2 = from.lerp(to, u) + side * lerpf(-1.0, 1.0, v)
			return _flag_point(point.x, point.y, lift), false)


func _add_flag_ties() -> void:
	_tint = Color(0.8, 0.7, 0.52)
	for y: float in [2.55, 3.1, 3.65]:
		_ring("rope", _at(0.0, y, 0.0), 0.105, 0.014, 12)


## Kain bergambar penuh dari `mat_prop_flag_*.tres` (tools/build_flag_textures.py).
func _add_printed_flag(key: String) -> void:
	_tint = Color.WHITE
	_add_grid(_get_tool(key), 32, 10, func(u: float, v: float) -> Vector3:
		return _flag_point(lerpf(0.06, 2.22, u), lerpf(3.77, 2.42, v)), false, true)
	_add_flag_ties()


## Serigala jingga Zepharion.
func _build_flag_black() -> void:
	_add_printed_flag("flag_zepharion")


## Bintang pasukan pembebasan.
func _build_flag_liberation() -> void:
	_add_printed_flag("flag_liberation")


## Tiang besi berujung tombak untuk bendera yang berdiri sendiri di tanah.
func _build_flag_stand() -> void:
	_tint = DARK * 2.0
	_turned("iron", _at(0.0, 0.0, 0.0), [Vector2(0.24, 0.0), Vector2(0.24, 0.06), Vector2(0.1, 0.13), Vector2(0.05, 0.16)], 12)
	_rod("iron", Vector3(0.0, 0.1, 0.0), Vector3(0.0, 3.16, 0.0), 0.05, 0.045, 10)
	_tint = IRON
	for y: float in [1.72, 3.08]:
		_hoop("iron", y, 0.07, 0.05, 0.05, 0.025, 12)
	_turned("iron", _at(0.0, 3.16, 0.0), [Vector2(0.05, 0.0), Vector2(0.1, 0.1), Vector2(0.004, 0.42)], 4)


## Tujuh kain: spanduk gerbang, celemek, layar, tenda, sarung tangan, lap palu, dan bendera Drusk.
func _build_flag_patchwork() -> void:
	for patch: Array in [
			[0.1, 3.06, 0.8, 3.76, Color(0.93, 0.88, 0.72)], [0.78, 3.04, 1.5, 3.76, Color(0.86, 0.6, 0.22)],
			[1.48, 3.06, 2.18, 3.75, Color(0.52, 0.74, 0.82)], [0.1, 2.42, 0.66, 3.08, Color(0.4, 0.34, 0.66)],
			[0.64, 2.43, 1.22, 3.06, Color(0.66, 0.34, 0.22)], [1.2, 2.41, 1.82, 3.08, Color(0.56, 0.58, 0.62)],
			[1.8, 2.44, 2.32, 3.09, Color(0.95, 0.95, 0.96)]]:
		_tint = patch[4]
		_add_cloth(Vector2(patch[0], patch[1]), Vector2(patch[2], patch[3]), 0.006 * (roundi(patch[0] * 10.0) % 3), 10, 6)
	# Jahitan putus-putus di sambungannya.
	_tint = Color(0.3, 0.2, 0.16)
	for seam: Array in [
			[Vector2(0.12, 3.07), Vector2(2.2, 3.07)], [Vector2(0.79, 3.1), Vector2(0.79, 3.72)], [Vector2(1.49, 3.1), Vector2(1.49, 3.72)],
			[Vector2(0.65, 2.46), Vector2(0.65, 3.04)], [Vector2(1.21, 2.46), Vector2(1.21, 3.04)], [Vector2(1.81, 2.46), Vector2(1.81, 3.04)]]:
		var from: Vector2 = seam[0]
		var to: Vector2 = seam[1]
		var stitches: int = roundi(from.distance_to(to) / 0.1)
		for index: int in stitches:
			var center: Vector2 = from.lerp(to, (index + 0.5) / stitches)
			var along: Vector2 = (to - from).normalized() * 0.03
			_add_stripe_stitch(center - along, center + along)
	_add_flag_ties()


func _add_stripe_stitch(from: Vector2, to: Vector2) -> void:
	for lift: float in [-0.022, 0.026]:
		_rod("plain", _flag_point(from.x, from.y, lift), _flag_point(to.x, to.y, lift), 0.009, 0.009, 4)


# --- Patung kuda makam ---

## Badan hewan di bidang XY: tiap irisan di `path` berbentuk elips (`sizes`: setengah lebar ke Z, setengah tebal).
func _limb(path: Array, sizes: Array, segments: int = 14, offset: float = 0.0) -> void:
	# Ujungnya ditutup membulat, dan irisannya dihaluskan dengan lengkung Catmull-Rom.
	var curve: Array[Vector2] = []
	var widths: Array[Vector2] = []
	var end: int = path.size() - 1
	for index: int in end:
		for step: int in 4:
			var ratio: float = step * 0.25
			curve.append((path[index] as Vector2).cubic_interpolate(path[index + 1], path[maxi(index - 1, 0)], path[mini(index + 2, end)], ratio))
			widths.append((sizes[index] as Vector2).cubic_interpolate(sizes[index + 1], sizes[maxi(index - 1, 0)], sizes[mini(index + 2, end)], ratio))
	curve.append(path[end])
	widths.append(sizes[end])
	for is_tail: bool in [false, true]:
		var tip: int = curve.size() - 1 if is_tail else 0
		var outward: Vector2 = (curve[tip] - curve[tip - 1 if is_tail else 1]).normalized()
		var size: Vector2 = widths[tip]
		for cap: Vector2 in [Vector2(0.45, 0.8), Vector2(0.7, 0.01)]:
			var at: Vector2 = path[end if is_tail else 0] + outward * size.y * cap.x
			if is_tail:
				curve.append(at)
				widths.append(size * cap.y)
			else:
				curve.push_front(at)
				widths.push_front(size * cap.y)
	var last: int = curve.size() - 1
	_add_grid(_get_tool("plain"), last, segments, func(u: float, v: float) -> Vector3:
		var index: int = roundi(u * last)
		var forward: Vector2 = (curve[mini(index + 1, last)] - curve[maxi(index - 1, 0)]).normalized()
		var across: Vector2 = Vector2(-forward.y, forward.x)
		var point: Vector2 = curve[index] + across * cos(v * TAU) * widths[index].y
		return Vector3(point.x, point.y, offset + sin(v * TAU) * widths[index].x), true)


## Kuda batu menghadap +X, kaki depannya terangkat supaya arahnya terbaca dari jauh. Tapaknya di y 0,38 (atas alas).
func _build_stone_horse(stone: Color, cloth: Color) -> void:
	_tint = stone
	_limb([Vector2(-0.56, 1.1), Vector2(-0.46, 1.1), Vector2(-0.32, 1.08), Vector2(-0.1, 1.05), Vector2(0.1, 1.05), Vector2(0.26, 1.08), Vector2(0.35, 1.09)],
		[Vector2(0.09, 0.09), Vector2(0.16, 0.18), Vector2(0.19, 0.215), Vector2(0.19, 0.185), Vector2(0.19, 0.2), Vector2(0.17, 0.21), Vector2(0.12, 0.15)], 20)
	_limb([Vector2(0.14, 1.12), Vector2(0.28, 1.27), Vector2(0.38, 1.45), Vector2(0.43, 1.62)],
		[Vector2(0.12, 0.17), Vector2(0.095, 0.155), Vector2(0.075, 0.12), Vector2(0.06, 0.09)], 16)
	_limb([Vector2(0.42, 1.66), Vector2(0.5, 1.62), Vector2(0.6, 1.5), Vector2(0.69, 1.37), Vector2(0.73, 1.31)],
		[Vector2(0.055, 0.07), Vector2(0.075, 0.105), Vector2(0.058, 0.078), Vector2(0.045, 0.055), Vector2(0.046, 0.052)], 16)
	for side: float in [-1.0, 1.0]:
		_tint = stone
		_limb([Vector2(0.4, 1.7), Vector2(0.395, 1.77), Vector2(0.415, 1.85)], [Vector2(0.022, 0.03), Vector2(0.022, 0.032), Vector2(0.006, 0.008)], 8, side * 0.045)
		# Kaki belakang: paha, lutut, tumit, lalu kuku.
		_limb([Vector2(-0.4, 1.06), Vector2(-0.34, 0.86), Vector2(-0.45, 0.68), Vector2(-0.44, 0.52), Vector2(-0.41, 0.45)],
			[Vector2(0.075, 0.15), Vector2(0.062, 0.1), Vector2(0.036, 0.05), Vector2(0.03, 0.034), Vector2(0.036, 0.04)], 12, side * 0.11)
		_add_hoof(Vector3(-0.4, 0.38, side * 0.11), 0.0, stone)
		_tint = stone.darkened(0.75)
		_ball("plain", _at(0.535, 1.625, side * 0.07, Basis.from_scale(Vector3(0.018, 0.016, 0.01))), 8, 5)
		_ball("plain", _at(0.735, 1.335, side * 0.036, Basis.from_scale(Vector3(0.013, 0.016, 0.01))), 8, 5)
	_tint = stone
	_limb([Vector2(0.2, 1.06), Vector2(0.22, 0.86), Vector2(0.225, 0.7), Vector2(0.215, 0.53), Vector2(0.235, 0.45)],
		[Vector2(0.07, 0.1), Vector2(0.048, 0.06), Vector2(0.04, 0.046), Vector2(0.029, 0.032), Vector2(0.036, 0.038)], 12, 0.1)
	_add_hoof(Vector3(0.245, 0.38, 0.1), 0.0, stone)
	_limb([Vector2(0.22, 1.05), Vector2(0.36, 0.94), Vector2(0.47, 0.86), Vector2(0.43, 0.71), Vector2(0.37, 0.66)],
		[Vector2(0.07, 0.1), Vector2(0.05, 0.062), Vector2(0.042, 0.048), Vector2(0.029, 0.032), Vector2(0.034, 0.036)], 12, -0.1)
	_add_hoof(Vector3(0.325, 0.6, -0.1), -0.9, stone)
	# Surai, jambul, dan ekor diukir lebih gelap supaya lehernya tidak menyatu.
	var hair: Color = stone.darkened(0.38) if stone.v > 0.4 else stone.lightened(0.16)
	for lock: int in 9:
		var along: float = lock / 8.0
		var root: Vector2 = Vector2(0.37, 1.72).lerp(Vector2(0.02, 1.27), along) + Vector2(-0.03, 0.035) * sin(along * PI)
		_tint = _shade(hair, 0.08)
		for side: float in [-1.0, 1.0]:
			_tube("plain", [
				Vector3(root.x, root.y, side * 0.012), Vector3(root.x - 0.015, root.y - 0.03, side * 0.06),
				Vector3(root.x - 0.005, root.y - 0.13, side * (0.088 + along * 0.02)), Vector3(root.x - 0.035, root.y - 0.21, side * (0.1 + along * 0.022))],
				[0.036, 0.038, 0.028, 0.006], 7)
	_tint = hair
	_tube("plain", [Vector3(0.4, 1.74, 0.0), Vector3(0.48, 1.74, 0.0), Vector3(0.55, 1.66, 0.0), Vector3(0.585, 1.58, 0.0)], [0.03, 0.035, 0.025, 0.006], 8)
	for strand: int in 3:
		_tint = _shade(hair, 0.08)
		var spread: float = (strand - 1) * 0.035
		_tube("plain", [
			Vector3(-0.57, 1.18, 0.0), Vector3(-0.66, 1.17, spread * 0.5), Vector3(-0.73, 1.0, spread), Vector3(-0.745, 0.78, spread * 1.2),
			Vector3(-0.71, 0.58, spread * 0.8)], [0.035, 0.045, 0.05, 0.042, 0.008], 8)
	# Kain pelana dengan tepi emas, memeluk punggung sampai setengah perut.
	for layer: int in 2:
		_tint = Color(0.86, 0.68, 0.3) if layer == 0 else cloth
		var reach: float = 0.19 if layer == 0 else 0.165
		var drop: float = 1.95 if layer == 0 else 1.83
		for flip: float in [-1.0, 1.0]:
			_add_grid(_get_tool("plain"), 6, 20, func(u: float, v: float) -> Vector3:
				var angle: float = (v * 2.0 - 1.0) * drop * flip
				var lift: float = 0.014 + layer * 0.008
				return Vector3(-0.06 + (u * 2.0 - 1.0) * reach, 1.05 + cos(angle) * (0.196 + lift), sin(angle) * (0.19 + lift)), false)
	# Tali kekang.
	_tint = Color(0.86, 0.68, 0.3)
	for ring: Array in [[Vector2(0.645, 1.435), Vector2(0.055, 0.072)], [Vector2(0.47, 1.635), Vector2(0.073, 0.098)]]:
		var turn: Basis = Basis(Vector3.BACK, -2.2)
		var middle: Vector2 = ring[0]
		var size: Vector2 = ring[1]
		_add_grid(_get_tool("plain"), 18, 6, func(u: float, v: float) -> Vector3:
			var bulge: float = 1.0 + cos(v * TAU) * 0.1
			return Vector3(middle.x, middle.y, 0.0) + turn * Vector3(
				sin(v * TAU) * 0.012, cos(u * TAU) * size.y * bulge, sin(u * TAU) * size.x * bulge), false)


func _add_hoof(place: Vector3, tilt: float, stone: Color) -> void:
	_tint = stone.darkened(0.55)
	_turned("plain", Transform3D(Basis(Vector3.BACK, tilt), place), [
		Vector2(0.002, 0.0), Vector2(0.056, 0.0), Vector2(0.05, 0.045), Vector2(0.038, 0.08), Vector2(0.002, 0.082)], 12)
