extends "res://tools/ship_builder.gd"
## Membentuk mesh kapal perang Zepharion ke `assets/meshes/warship_*.res`, dipakai BlackShip.tscn.
##
##     godot --headless --path . -s tools/build_warship.gd
##
## Haluan menghadap +X, geladak di DECK_Y, garis air di Y 0. Sisi +Z punya papan pendaratan yang
## turun dari geladak ke daratan di LANDING.

const OUTPUT: String = "res://assets/meshes/warship_%s.res"
const STATIONS: int = 48
const RINGS: int = 10
const STERN_X: float = -8.0
const BOW_X: float = 7.4
const HALF_BEAM: float = 2.6
const KEEL_Y: float = -1.6
const DECK_Y: float = 2.2
const BULWARK: float = 0.14
## Batas cat merah (bawah) dan pelat baja (atas), sebagai bagian tinggi lambung.
const RED_LINE: float = 0.52
const CANNON_XS: Array[float] = [-5.2, -3.4, -1.6, 0.2, 2.0]
const CANNON_Y: float = 1.45
const MAIN_MAST_X: float = -1.6
const FORE_MAST_X: float = 3.6
## Bagian lambung (0 buritan, 1 haluan) yang terbuka untuk papan pendaratan.
const GATE_FROM: float = 0.79
const GATE_TO: float = 0.88
const LANDING: Vector3 = Vector3(10.9, 1.36, 2.9)


## Setengah lebar dan setengah tinggi lambang di layar.
const EMBLEM_SIZE: Vector2 = Vector2(1.15, 1.12)

func _initialize() -> void:
	_build_hull()
	_build_deck()
	_build_bulwark()
	_build_ram()
	_build_cannons()
	_build_stern_castle()
	_build_rig()
	_build_gangway()
	_save_meshes(OUTPUT)
	quit()


# --- Bentuk lambung ---

func _half_beam(t: float) -> float:
	if t < 0.5:
		return HALF_BEAM * lerpf(0.8, 1.0, sin(t / 0.5 * PI * 0.5))
	return HALF_BEAM * maxf(0.02, pow(cos((t - 0.5) / 0.5 * PI * 0.5), 0.8))


func _sheer(t: float) -> float:
	var offset: float = (t - 0.45) / 0.55
	return 2.95 + (0.85 if offset > 0.0 else 0.7) * offset * offset


func _keel(t: float) -> float:
	return KEEL_Y + 1.2 * pow(maxf(0.0, (t - 0.75) / 0.25), 2.0)


func _hull_point(t: float, s: float, side: float) -> Vector3:
	var rake: float = 1.3 * s * smoothstep(0.7, 1.0, t) - 0.5 * s * smoothstep(0.15, 0.0, t)
	var width: float = _half_beam(t) * pow(1.0 - pow(1.0 - s, 2.8), 0.7)
	return Vector3(
		lerpf(STERN_X, BOW_X, t) + rake, lerpf(_keel(t), _sheer(t), s), side * width)


func _ring_at_height(t: float, y: float) -> float:
	return clampf(inverse_lerp(_keel(t), _sheer(t), y), 0.0, 1.0)


func _is_gate(t: float, side: float) -> bool:
	return side > 0.0 and t > GATE_FROM and t < GATE_TO


func _get_top(t: float, side: float) -> float:
	return _ring_at_height(t, DECK_Y) if _is_gate(t, side) else 1.0


func _build_hull() -> void:
	for side: float in [1.0, -1.0]:
		_add_grid(_get_tool("belly"), STATIONS, RINGS, func(u: float, v: float) -> Vector3:
			return _hull_point(u, v * RED_LINE, side), side > 0.0)
		_add_grid(_get_tool("hull"), STATIONS, RINGS, func(u: float, v: float) -> Vector3:
			return _hull_point(u, minf(lerpf(RED_LINE, 1.0, v), _get_top(u, side)), side),
			side > 0.0)
		# Sabuk baja di batas cat, dan rusuk tegak tempat pelatnya dipaku.
		var belt: PackedVector3Array = PackedVector3Array()
		for index: int in STATIONS + 1:
			belt.append(_hull_point(float(index) / STATIONS, RED_LINE, side) + Vector3(0, 0, side * 0.04))
		_add_beam_path("iron", belt, Vector2(0.14, 0.2))
		for index: int in range(2, 39, 4):
			var rib: PackedVector3Array = PackedVector3Array()
			for level: int in 5:
				rib.append(_hull_point(float(index) / STATIONS, lerpf(RED_LINE, 0.97, level / 4.0), side)
					+ Vector3(0, 0, side * 0.02))
			for level: int in 4:
				_add_spar("iron", rib[level], rib[level + 1], 0.06, 0.06, 6)
	for part: Array in [["belly", 0.0, RED_LINE], ["hull", RED_LINE, 1.0]]:
		_add_grid(_get_tool(part[0]), 8, RINGS, func(u: float, v: float) -> Vector3:
			var edge: Vector3 = _hull_point(0.0, lerpf(part[1], part[2], v), 1.0)
			return Vector3(edge.x, edge.y, lerpf(-edge.z, edge.z, u)), true)


func _build_deck() -> void:
	_add_grid(_get_tool("deck"), STATIONS, 4, func(u: float, v: float) -> Vector3:
		var edge: Vector3 = _hull_point(u, _ring_at_height(u, DECK_Y), 1.0)
		var width: float = maxf(0.02, edge.z - BULWARK * 0.5)
		return Vector3(edge.x, DECK_Y, lerpf(-width, width, v)), false)
	for side: float in [1.0, -1.0]:
		_add_grid(_get_tool("hull"), STATIONS, 2, func(u: float, v: float) -> Vector3:
			var from: float = _ring_at_height(u, DECK_Y - 0.05)
			var top: float = from if _is_gate(u, side) else 1.0
			var point: Vector3 = _hull_point(u, lerpf(from, top, v), side)
			point.z = side * maxf(0.015, absf(point.z) - BULWARK)
			return point, side < 0.0)


## Tepi atas merah dengan gerigi baja seperti tembok benteng.
func _build_bulwark() -> void:
	for side: float in [1.0, -1.0]:
		for index: int in STATIONS:
			var from: float = float(index) / STATIONS
			var to: float = float(index + 1) / STATIONS
			if _is_gate(from, side) or _is_gate(to, side):
				continue
			var ends: PackedVector3Array = PackedVector3Array()
			for t: float in [from, to]:
				var point: Vector3 = _hull_point(t, 1.0, side)
				point.z = side * maxf(0.0, absf(point.z) - BULWARK * 0.5)
				ends.append(point + Vector3.UP * 0.04)
			_add_beam_path("accent", ends, Vector2(0.26, 0.1))
			if index % 3 == 1 and index < STATIONS - 3:
				_add_box(
					"hull", (ends[0] + ends[1]) * 0.5 + Vector3.UP * 0.21, Vector3(0.36, 0.34, 0.16))


## Taji besi di haluan dan pelat baja yang mengapitnya.
func _build_ram() -> void:
	_add_spar("iron", Vector3(7.0, 0.75, 0), Vector3(10.3, 0.3, 0), 0.5, 0.02, 8)
	_add_spar("accent", Vector3(7.55, 0.68, 0), Vector3(7.85, 0.64, 0), 0.52, 0.48, 8)
	var stem: PackedVector3Array = PackedVector3Array()
	for index: int in 9:
		stem.append(_hull_point(1.0, index / 8.0, 1.0) * Vector3(1, 1, 0) + Vector3(0.06, 0, 0))
	stem.append(stem[8] + Vector3(0.35, 0.75, 0))
	for index: int in stem.size() - 1:
		_add_spar("iron", stem[index], stem[index + 1], 0.14, 0.05 if index == 8 else 0.14, 8)


func _build_cannons() -> void:
	for side: float in [1.0, -1.0]:
		for x: float in CANNON_XS:
			var t: float = inverse_lerp(STERN_X, BOW_X, x)
			var port: Vector3 = _hull_point(t, _ring_at_height(t, CANNON_Y), side)
			_add_box("accent", port + Vector3(0, 0, side * 0.02), Vector3(0.82, 0.74, 0.16))
			_add_box("dark", port + Vector3(0, 0, side * 0.06), Vector3(0.58, 0.5, 0.14))
			# Tutup lubang meriam yang terangkat.
			_add_box(
				"hull", port + Vector3(0, 0.5, side * 0.3), Vector3(0.78, 0.07, 0.52),
				Basis(Vector3.RIGHT, side * -0.35))
			var muzzle: Vector3 = port + Vector3(0, 0.03, side * 0.95)
			_add_spar("iron", port + Vector3(0, 0.0, side * -0.2), muzzle, 0.2, 0.15, 12)
			_add_spar("iron", muzzle - Vector3(0, 0, side * 0.14), muzzle + Vector3(0, 0, side * 0.03), 0.21, 0.21, 12)
			_add_spar("dark", muzzle, muzzle + Vector3(0, 0, side * 0.05), 0.1, 0.1, 10)
	# Meriam sihir besar di geladak depan, mengarah ke sisi +Z.
	_add_box("iron", Vector3(1.2, DECK_Y + 0.22, 1.0), Vector3(1.0, 0.44, 1.1))
	_add_spar("iron", Vector3(1.2, DECK_Y + 0.68, 0.3), Vector3(1.2, DECK_Y + 0.95, 2.75), 0.4, 0.28, 14)
	_add_spar("accent", Vector3(1.2, DECK_Y + 0.78, 1.2), Vector3(1.2, DECK_Y + 0.8, 1.42), 0.43, 0.42, 14)
	_add_spar("glow", Vector3(1.2, DECK_Y + 0.945, 2.7), Vector3(1.2, DECK_Y + 0.96, 2.82), 0.2, 0.2, 14)


func _build_stern_castle() -> void:
	var base: float = DECK_Y
	_add_box("hull", Vector3(-6.1, base + 0.75, 0), Vector3(3.2, 1.5, 3.5))
	_add_box("accent", Vector3(-6.1, base + 1.56, 0), Vector3(3.5, 0.14, 3.8))
	_add_box("hull", Vector3(-6.6, base + 2.13, 0), Vector3(2.0, 1.0, 2.6))
	_add_box("accent", Vector3(-6.6, base + 2.69, 0), Vector3(2.3, 0.14, 2.9))
	for side: float in [1.0, -1.0]:
		for x: float in [-7.0, -6.1, -5.2]:
			_add_box("iron", Vector3(x, base + 0.85, side * 1.77), Vector3(0.52, 0.66, 0.08))
			_add_box("window", Vector3(x, base + 0.85, side * 1.8), Vector3(0.34, 0.48, 0.08))
		_add_box("iron", Vector3(-6.6, base + 2.15, side * 1.32), Vector3(1.2, 0.42, 0.08))
		_add_box("window", Vector3(-6.6, base + 2.15, side * 1.35), Vector3(1.04, 0.26, 0.08))
		for x: float in [-7.64, -4.56]:
			_add_box("iron", Vector3(x, base + 0.74, side * 1.71), Vector3(0.18, 1.46, 0.18))
		# Duri besi di sudut atap.
		for x: float in [-7.6, -4.6]:
			_add_spar(
				"iron", Vector3(x, base + 1.6, side * 1.7), Vector3(x, base + 2.3, side * 1.8), 0.1, 0.01, 6)


## Dua tiang dengan layar hitam persegi berlambang serigala Zepharion, berbeda dari layar segitiga Mistral.
func _build_rig() -> void:
	for mast: Array in [
			[MAIN_MAST_X, 9.6, 2.35, 3.7, 6.5, 1.75, 6.85, 8.7],
			[FORE_MAST_X, 8.7, 1.95, 3.9, 6.3, 1.45, 6.6, 8.1]]:
		var x: float = mast[0]
		_add_spar("iron", Vector3(x, 1.8, 0), Vector3(x, mast[1], 0), 0.22, 0.1, 10)
		_add_spar("iron", Vector3(x, mast[1], 0), Vector3(x, mast[1] + 0.5, 0), 0.1, 0.01, 6)
		_add_square_sail(x, mast[2], mast[3], mast[4], 0.6)
		_add_square_sail(x, mast[5], mast[6], mast[7], 0.4)
		_add_emblem(Vector2(x, lerpf(mast[3], mast[4], 0.52)), mast[2], mast[3], mast[4], 0.6)
		_add_box("accent", Vector3(x - 0.62, mast[1] + 0.12, 0), Vector3(1.1, 0.34, 0.03))
		for side: float in [1.0, -1.0]:
			for offset: float in [-0.7, 0.0, 0.7]:
				var t: float = inverse_lerp(STERN_X, BOW_X, x + offset)
				_add_spar(
					"rope", Vector3(x, mast[4] + 0.1, 0), _hull_point(t, 1.0, side), 0.03, 0.03, 5)


func _get_sail_depth(u: float, v: float, belly: float) -> float:
	return 0.2 + belly * sin(u * PI) * sin(clampf(v * 0.9 + 0.1, 0.0, 1.0) * PI)


func _add_square_sail(x: float, half_width: float, low: float, high: float, belly: float) -> void:
	for y: float in [low, high]:
		_add_spar(
			"iron", Vector3(x - half_width - 0.25, y, 0.18), Vector3(x + half_width + 0.25, y, 0.18),
			0.08, 0.08, 8)
	# Tepi bawah layar sedikit melengkung ke atas.
	_add_grid(_get_tool("sail"), 16, 12, func(u: float, v: float) -> Vector3:
		return Vector3(
			lerpf(x + half_width, x - half_width, u),
			lerpf(low + 0.22 * sin(u * PI), high, v), _get_sail_depth(u, v, belly)), false, true)


## Kepala serigala (`emblem_zepharion.png`), mengikuti lengkung layarnya.
func _add_emblem(
		center: Vector2, half_width: float, low: float, high: float, belly: float) -> void:
	_add_grid(_get_tool("emblem"), 12, 12, func(u: float, v: float) -> Vector3:
		var point: Vector2 = center + Vector2(1.0 - u * 2.0, 1.0 - v * 2.0) * EMBLEM_SIZE
		return Vector3(point.x, point.y, 0.17 + _get_sail_depth(
			inverse_lerp(center.x + half_width, center.x - half_width, point.x),
			inverse_lerp(low, high, point.y), belly)), true, true)


## Papan pendaratan dari pintu lambung ke daratan, dengan bilah pijakan dan rantai penahan.
func _build_gangway() -> void:
	var t: float = (GATE_FROM + GATE_TO) * 0.5
	var start: Vector3 = _hull_point(t, _ring_at_height(t, DECK_Y), 1.0) + Vector3(-0.2, 0.06, -0.25)
	var forward: Vector3 = start.direction_to(LANDING)
	var sideways: Vector3 = forward.cross(Vector3.UP).normalized()
	var turn: Basis = Basis(forward, sideways.cross(forward), sideways)
	var length: float = start.distance_to(LANDING)
	_add_box("plank", (start + LANDING) * 0.5, Vector3(length, 0.1, 1.15), turn)
	for side: float in [1.0, -1.0]:
		_add_box(
			"iron", (start + LANDING) * 0.5 + sideways * side * 0.6, Vector3(length, 0.18, 0.1), turn)
		var tops: PackedVector3Array = PackedVector3Array()
		for step: int in 5:
			var foot: Vector3 = start.lerp(LANDING, 0.06 + step * 0.22) + sideways * side * 0.6
			tops.append(foot + Vector3.UP * 0.72)
			_add_spar("iron", foot, tops[step], 0.05, 0.05, 6)
		for step: int in 4:
			var middle: Vector3 = (tops[step] + tops[step + 1]) * 0.5 - Vector3.UP * 0.12
			_add_spar("rope", tops[step], middle, 0.03, 0.03, 5)
			_add_spar("rope", middle, tops[step + 1], 0.03, 0.03, 5)
	for step: int in 9:
		var place: Vector3 = start.lerp(LANDING, 0.08 + step * 0.105)
		_add_box("iron", place + Vector3.UP * 0.07, Vector3(0.09, 0.06, 1.06), turn)
