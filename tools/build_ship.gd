extends "res://tools/ship_builder.gd"
## Membentuk mesh kapal layar Mistral (dua tiang) ke `assets/meshes/ship_*.res`, dipakai Ship.tscn.
##
##     godot --headless --path . -s tools/build_ship.gd
##
## Haluan menghadap +X, geladak di DECK_Y, dan garis air sekitar Y -0,4.

const OUTPUT: String = "res://assets/meshes/ship_%s.res"
const STATIONS: int = 44
## Pagar dan tiangnya cukup setengah kerapatan lambung.
const RAIL_STATIONS: int = 22
## Pintu naik di sisi +Z dekat haluan, tanpa dinding dan pagar (indeks RAIL_STATIONS).
const GATE_FROM: int = 17
const GATE_TO: int = 19
const RINGS: int = 9
const STERN_X: float = -4.6
const BOW_X: float = 4.9
const HALF_BEAM: float = 1.7
const DECK_Y: float = 0.95
const BULWARK: float = 0.09
const MAIN_MAST_X: float = -0.6
const FORE_MAST_X: float = 2.4


func _initialize() -> void:
	_build_hull()
	_build_deck()
	_build_railing()
	_build_cabin()
	_build_masts()
	_build_sails()
	_save_meshes(OUTPUT)
	quit()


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
	var rake: float = 1.15 * pow(s, 1.4) * smoothstep(0.65, 1.0, t) - 0.3 * s * smoothstep(0.2, 0.0, t)
	var width: float = _half_beam(t) * pow(1.0 - pow(1.0 - s, 2.3), 0.62)
	return Vector3(
		lerpf(STERN_X, BOW_X, t) + rake, lerpf(_keel(t), _sheer(t), s), side * width)


## `true` bila bagian lambung ini dipotong setinggi geladak untuk pintu naik.
func _is_gate(t: float, side: float) -> bool:
	var index: float = t * RAIL_STATIONS
	return side > 0.0 and index > GATE_FROM - 0.01 and index < GATE_TO + 0.01


func _ring_at_height(t: float, y: float) -> float:
	return clampf(inverse_lerp(_keel(t), _sheer(t), y), 0.0, 1.0)


func _build_hull() -> void:
	var tool: SurfaceTool = _get_tool("hull")
	for side: float in [1.0, -1.0]:
		_add_grid(tool, STATIONS, RINGS, func(u: float, v: float) -> Vector3:
			var top: float = _ring_at_height(u, DECK_Y) if _is_gate(u, side) else 1.0
			return _hull_point(u, minf(v, top), side), side > 0.0)
	# Papan buritan.
	_add_grid(tool, 6, RINGS, func(u: float, v: float) -> Vector3:
		var edge: Vector3 = _hull_point(0.0, v, 1.0)
		return Vector3(edge.x, edge.y, lerpf(-edge.z, edge.z, u)), true)
	# Dua balok memanjang yang menegaskan lekuk lambung.
	for level: float in [0.66, 0.84]:
		for side: float in [1.0, -1.0]:
			var path: PackedVector3Array = PackedVector3Array()
			for index: int in RAIL_STATIONS + 1:
				path.append(_hull_point(float(index) / RAIL_STATIONS, level, side)
					+ Vector3(0, 0, side * 0.03))
			var key: String = "accent" if level > 0.8 else "trim"
			if level > 0.8 and side > 0.0:
				_add_beam_path(key, path.slice(0, GATE_FROM + 1), Vector2(0.1, 0.13))
				path = path.slice(GATE_TO)
			_add_beam_path(key, path, Vector2(0.1, 0.13))
	# Linggi: balok tegak di ujung haluan yang membelah ombak.
	var stem: PackedVector3Array = PackedVector3Array()
	for index: int in 9:
		stem.append(_hull_point(1.0, index / 8.0, 1.0) * Vector3(1, 1, 0) + Vector3(0.05, 0, 0))
	stem.append(stem[8] + Vector3(0.14, 0.3, 0))
	for index: int in stem.size() - 1:
		_add_spar("trim", stem[index], stem[index + 1], 0.09, 0.09, 8)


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
			var top: float = from if _is_gate(u, side) else 1.0
			var point: Vector3 = _hull_point(u, lerpf(from, top, v), side)
			point.z = side * maxf(0.015, absf(point.z) - BULWARK)
			return point, side < 0.0)
	# Palka di tengah geladak.
	_add_box("trim", Vector3(0.9, DECK_Y + 0.1, 0.0), Vector3(1.1, 0.2, 1.0))
	_add_box("deck", Vector3(0.9, DECK_Y + 0.23, 0.0), Vector3(0.94, 0.06, 0.84))


func _build_railing() -> void:
	for side: float in [1.0, -1.0]:
		var cap: PackedVector3Array = PackedVector3Array()
		var rail: PackedVector3Array = PackedVector3Array()
		for index: int in RAIL_STATIONS + 1:
			var t: float = float(index) / RAIL_STATIONS
			var point: Vector3 = _hull_point(t, 1.0, side)
			point.z = side * maxf(0.0, absf(point.z) - BULWARK * 0.5)
			cap.append(point + Vector3.UP * 0.03)
			rail.append(point + Vector3.UP * 0.42)
		var has_gate: bool = side > 0.0
		for line: PackedVector3Array in [cap, rail]:
			var profile: Vector2 = Vector2(0.2 if line == cap else 0.11, 0.08)
			if has_gate:
				_add_beam_path("trim", line.slice(0, GATE_FROM + 1), profile)
				_add_beam_path("trim", line.slice(GATE_TO), profile)
			else:
				_add_beam_path("trim", line, profile)
		for index: int in range(1, RAIL_STATIONS + 1):
			if not has_gate or index <= GATE_FROM or index >= GATE_TO:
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
			[MAIN_MAST_X, 3.2, -4.4, 3.4], [MAIN_MAST_X, 6.5, -3.5, 7.75],
			[FORE_MAST_X, 3.1, -0.15, 3.25], [FORE_MAST_X, 5.6, 0.3, 6.6]]:
		_add_spar(
			"trim", Vector3(spar[0], spar[1], 0.1), Vector3(spar[2], spar[3], 0.1), 0.07, 0.05)
	_add_box("accent", Vector3(MAIN_MAST_X - 0.42, 8.5, 0.0), Vector3(0.74, 0.26, 0.03))
	# Tali-temali.
	var ropes: Array[PackedVector3Array] = [
		PackedVector3Array([Vector3(FORE_MAST_X, 7.35, 0), Vector3(7.0, 2.35, 0)]),
		PackedVector3Array([Vector3(MAIN_MAST_X, 8.2, 0), Vector3(FORE_MAST_X, 7.35, 0)]),
		PackedVector3Array([Vector3(-3.5, 7.75, 0.1), Vector3(MAIN_MAST_X, 8.4, 0)]),
		PackedVector3Array([Vector3(-4.4, 3.4, 0.1), Vector3(-4.85, 1.7, 0)]),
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
	_add_sail(Vector2(-0.78, 3.35), Vector2(-4.3, 3.53), Vector2(-3.42, 7.6), Vector2(-0.78, 6.45), 0.55)
	_add_sail(Vector2(2.24, 3.25), Vector2(-0.05, 3.38), Vector2(0.4, 6.42), Vector2(2.24, 5.55), 0.42)
	_add_sail(Vector2(6.7, 2.55), Vector2(2.75, 3.15), Vector2(2.6, 6.9), Vector2(2.68, 6.95), 0.5)


func _add_sail(low_front: Vector2, low_back: Vector2, top_back: Vector2, top_front: Vector2, belly: float) -> void:
	_add_grid(_get_tool("sail"), 14, 14, func(u: float, v: float) -> Vector3:
		var point: Vector2 = low_front.lerp(low_back, u).lerp(top_front.lerp(top_back, u), v)
		var bulge: float = sin(u * PI) * sin(clampf(v * 0.92 + 0.08, 0.0, 1.0) * PI)
		return Vector3(point.x, point.y, 0.12 + belly * bulge), false, true)
