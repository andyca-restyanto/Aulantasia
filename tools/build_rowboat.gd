extends "res://tools/ship_builder.gd"
## Membentuk mesh sekoci kayu ke `assets/meshes/rowboat_*.res`, dipakai Rowboat.tscn.
##
##     godot --headless --path . -s tools/build_rowboat.gd
##
## Haluan menghadap +X. Lantainya di FLOOR_Y, di atas garis air (sekitar Y 0), supaya laut tidak
## tembus ke dalam.

const OUTPUT: String = "res://assets/meshes/rowboat_%s.res"
const STATIONS: int = 28
const RINGS: int = 7
const HALF_LENGTH: float = 1.45
const HALF_BEAM: float = 0.52
const THICKNESS: float = 0.05
const FLOOR_Y: float = 0.1
const SEAT_Y: float = 0.33
const SEATS: Array[float] = [-0.82, -0.05, 0.72]
const OARLOCK_X: float = 0.3


func _initialize() -> void:
	_build_hull()
	_build_inside()
	_build_trim()
	for side: float in [1.0, -1.0]:
		_build_oar(side)
	_save_meshes(OUTPUT)
	quit()


# --- Bentuk lambung; `t` 0 = buritan, 1 = haluan ---

## Meruncing di kedua ujung; buritannya sedikit lebih gemuk.
func _half_beam(t: float) -> float:
	var offset: float = absf(t - 0.46) / (0.54 if t > 0.46 else 0.46)
	return HALF_BEAM * maxf(0.02, pow(1.0 - pow(offset, 2.4 if t > 0.46 else 3.2), 0.8))


## Tepi atas naik ke ujung, paling tinggi di haluan.
func _sheer(t: float) -> float:
	var offset: float = t * 2.0 - 1.0
	return 0.42 + (0.4 if offset > 0.0 else 0.28) * pow(absf(offset), 2.6)


func _keel(t: float) -> float:
	return -0.2 + 0.32 * pow(absf(t * 2.0 - 1.0), 4.0)


## Titik di kulit lambung. `s` 0 = lunas, 1 = tepi atas; `side` 1 = +Z.
func _hull_point(t: float, s: float, side: float, inset: float = 0.0) -> Vector3:
	var width: float = _half_beam(t) * pow(1.0 - pow(1.0 - s, 2.0), 0.6)
	# Ujungnya condong ke luar.
	var rake: float = 0.2 * s * (smoothstep(0.7, 1.0, t) - smoothstep(0.3, 0.0, t))
	return Vector3(
		lerpf(-HALF_LENGTH, HALF_LENGTH, t) + rake, lerpf(_keel(t), _sheer(t), s),
		side * maxf(0.0, width - inset))


## Setengah lebar bagian dalam pada ketinggian `y`.
func _inner_width(t: float, y: float) -> float:
	var s: float = clampf(inverse_lerp(_keel(t), _sheer(t), y), 0.0, 1.0)
	return _hull_point(t, s, 1.0, THICKNESS).z


func _station(x: float) -> float:
	return inverse_lerp(-HALF_LENGTH, HALF_LENGTH, x)


func _build_hull() -> void:
	for side: float in [1.0, -1.0]:
		_add_grid(_get_tool("hull"), STATIONS, RINGS, func(u: float, v: float) -> Vector3:
			return _hull_point(u, v, side), side > 0.0)
		_add_grid(_get_tool("inside"), STATIONS, RINGS, func(u: float, v: float) -> Vector3:
			return _hull_point(u, v, side, THICKNESS), side < 0.0)


func _build_inside() -> void:
	_add_grid(_get_tool("inside"), STATIONS, 4, func(u: float, v: float) -> Vector3:
		var t: float = lerpf(0.05, 0.95, u)
		var y: float = maxf(FLOOR_Y, _keel(t) + 0.03)
		var width: float = _inner_width(t, y) + THICKNESS * 0.5
		return Vector3(
			lerpf(-HALF_LENGTH, HALF_LENGTH, t), y, lerpf(width, -width, v)), true)
	for x: float in SEATS:
		var width: float = _inner_width(_station(x), SEAT_Y) + THICKNESS * 0.5
		_add_box("trim", Vector3(x, SEAT_Y, 0.0), Vector3(0.24, 0.05, width * 2.0))
	# Gading-gading di antara bangku.
	for x: float in [-0.45, 0.33, 1.02]:
		for side: float in [1.0, -1.0]:
			var path: PackedVector3Array = PackedVector3Array()
			for index: int in 5:
				path.append(_hull_point(
					_station(x), lerpf(0.42, 0.97, index / 4.0), side, THICKNESS + 0.012))
			_add_beam_path("trim", path, Vector2(0.05, 0.035))


func _build_trim() -> void:
	for side: float in [1.0, -1.0]:
		# Bibir atas, lalu balok di lambung yang menegaskan lekuknya.
		for rail: Vector3 in [Vector3(1.0, 0.1, 0.05), Vector3(0.72, 0.035, 0.05)]:
			var path: PackedVector3Array = PackedVector3Array()
			for index: int in STATIONS + 1:
				var point: Vector3 = _hull_point(float(index) / STATIONS, rail.x, side)
				point.z += side * (-0.02 if rail.x == 1.0 else 0.012)
				path.append(point)
			_add_beam_path("accent" if rail.x < 1.0 else "trim", path, Vector2(rail.y, rail.z))
		_add_box("trim", Vector3(OARLOCK_X, _sheer(_station(OARLOCK_X)) + 0.07,
			side * (_half_beam(_station(OARLOCK_X)) - 0.02)), Vector3(0.14, 0.12, 0.06))
	# Linggi di haluan dan buritan, menjulang sedikit di atas bibir.
	for t: float in [0.0, 1.0]:
		var path: PackedVector3Array = PackedVector3Array()
		for index: int in 6:
			path.append(_hull_point(t, index / 5.0 * 1.18, 0.0))
		_add_beam_path("trim", path, Vector2(0.09, 0.09))


## Dayung disandarkan di bangku, gagangnya ke buritan dan bilahnya keluar di haluan.
func _build_oar(side: float) -> void:
	var grip: Vector3 = Vector3(-1.0, SEAT_Y + 0.06, side * 0.1)
	var neck: Vector3 = Vector3(0.75, SEAT_Y + 0.1, side * 0.2)
	var forward: Vector3 = grip.direction_to(neck)
	_add_spar("oar", grip, neck, 0.022, 0.026, 8)
	var sideways: Vector3 = forward.cross(Vector3.UP).normalized()
	_add_box(
		"oar", neck + forward * 0.2, Vector3(0.44, 0.025, 0.14),
		Basis(forward, sideways.cross(forward), sideways))
