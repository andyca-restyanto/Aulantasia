extends "res://tools/ship_builder.gd"
## Membentuk mesh ikatan jerami dan orang-orangan latihan ke `assets/meshes/`, dipakai HayBale.tscn,
## HaySheaf.tscn, dan TrainingDummy.tscn.
##
##     godot --headless --path . -s tools/build_farm_props.gd
##
## Semua materialnya memakai UV, jadi boleh diperkecil.

const BALE_HALF: Vector3 = Vector3(0.52, 0.3, 0.33)
const BALE_TWINES: Array[float] = [-0.25, 0.25]
const SHEAF_WAIST: float = 0.52
const ARM_Y: float = 1.16

var _random: RandomNumberGenerator = RandomNumberGenerator.new()


func _initialize() -> void:
	_random.seed = 7
	_build_bale()
	_save_part("hay_bale_%s")
	_build_sheaf()
	_save_part("hay_sheaf_%s")
	_build_dummy()
	_save_part("training_dummy_%s")
	quit()


func _save_part(file: String) -> void:
	_save_meshes("res://assets/meshes/%s.res" % file)
	_tools.clear()


# --- Bentuk dasar ---

## Penampang kotak bersudut bulat; `power` besar = makin kotak.
func _rounded(angle: float, half: Vector2, power: float) -> Vector2:
	var direction: Vector2 = Vector2(cos(angle), sin(angle))
	return Vector2(
		signf(direction.x) * pow(absf(direction.x), 2.0 / power) * half.x,
		signf(direction.y) * pow(absf(direction.y), 2.0 / power) * half.y)


## Benda putar tegak. `profile` berisi (jari-jari, tinggi) dari bawah ke atas; `depth` memipihkannya.
func _add_lathe(
		key: String, profile: PackedVector2Array, depth: float = 1.0, power: float = 2.0,
		columns: int = 16) -> void:
	_add_grid(_get_tool(key), columns, profile.size() - 1, func(u: float, v: float) -> Vector3:
		var ring: Vector2 = profile[roundi(v * (profile.size() - 1))]
		# Sambungannya di belakang.
		var edge: Vector2 = _rounded(
			u * TAU - PI * 0.5, Vector2(ring.x, ring.x * depth), power)
		return Vector3(edge.x, ring.y, edge.y), false)


## Tali melingkar. `point_at(sudut)` mengembalikan titik di permukaan benda.
func _add_twine(point_at: Callable, thickness: float, segments: int = 20) -> void:
	for index: int in segments:
		_add_spar(
			"rope", point_at.call(TAU * index / segments), point_at.call(TAU * (index + 1) / segments),
			thickness, thickness, 5)


## Sebatang jerami tipis dari `from` ke arah `direction`.
func _add_strand(from: Vector3, direction: Vector3, length: float, width: float = 0.014) -> void:
	var forward: Vector3 = direction.normalized()
	var sideways: Vector3 = forward.cross(Vector3.UP if absf(forward.y) < 0.9 else Vector3.RIGHT)
	sideways = sideways.normalized()
	_add_box(
		"straw_loose", from + forward * length * 0.5, Vector3(length, width, width),
		Basis(forward, sideways.cross(forward), sideways))


func _jitter(amount: float) -> Vector3:
	return Vector3(
		_random.randf_range(-amount, amount), _random.randf_range(-amount, amount),
		_random.randf_range(-amount, amount))


# --- Ikatan jerami rebah ---

## Titik di kulit ikatan pada `x`; mencekung di bawah tali dan mekar di kedua ujung.
func _bale_point(x: float, angle: float, extra: float = 0.0) -> Vector3:
	var squeeze: float = 1.0
	for twine: float in BALE_TWINES:
		squeeze -= 0.15 * exp(-pow((x - twine) / 0.065, 2.0))
	squeeze += 0.05 * smoothstep(0.38, 0.52, absf(x))
	var wobble: float = 0.014 * sin(angle * 5.0 + x * 9.0) + 0.01 * sin(angle * 11.0 - x * 23.0)
	var edge: Vector2 = _rounded(
		angle, Vector2(BALE_HALF.z, BALE_HALF.y) * squeeze + Vector2.ONE * (wobble + extra), 3.2)
	# Alasnya tetap rata di tanah.
	return Vector3(x, maxf(0.004, edge.y + BALE_HALF.y), edge.x)


func _build_bale() -> void:
	_add_grid(_get_tool("straw"), 30, 28, func(u: float, v: float) -> Vector3:
		return _bale_point(lerpf(-BALE_HALF.x, BALE_HALF.x, u), v * TAU - PI * 0.5), true)
	for side: float in [-1.0, 1.0]:
		# Ujungnya penuh potongan batang yang menonjol tidak sama panjang.
		_add_grid(_get_tool("straw_end"), 28, 4, func(u: float, v: float) -> Vector3:
			var point: Vector3 = _bale_point(side * BALE_HALF.x, u * TAU - PI * 0.5)
			var middle: Vector3 = Vector3(side * (BALE_HALF.x + 0.035), BALE_HALF.y, 0.0)
			return point.lerp(middle, v * 0.998), side > 0.0)
		for index: int in 110:
			var spread: float = sqrt(_random.randf())
			var rim: Vector3 = _bale_point(side * BALE_HALF.x, _random.randf() * TAU)
			var start: Vector3 = Vector3(side * BALE_HALF.x, BALE_HALF.y, 0.0).lerp(rim, spread * 0.97)
			var outward: Vector3 = (
				Vector3(side, 0.0, 0.0) + (rim - Vector3(rim.x, BALE_HALF.y, 0.0)) * spread * 0.9
				+ _jitter(0.16))
			outward.y = maxf(outward.y, -start.y * 2.0)
			_add_strand(start, outward, _random.randf_range(0.05, 0.14), 0.02)
	# Helai lepas di punggung dan sisi.
	for index: int in 46:
		var x: float = _random.randf_range(-0.46, 0.46)
		var start: Vector3 = _bale_point(x, _random.randf_range(-0.5, PI + 0.5), -0.006)
		_add_strand(
			start, Vector3(signf(_random.randf() - 0.5), _random.randf_range(0.1, 0.4), 0.0)
			+ _jitter(0.3), _random.randf_range(0.07, 0.15), 0.013)
	for twine: float in BALE_TWINES:
		for offset: float in [-0.016, 0.016]:
			_add_twine(func(angle: float) -> Vector3:
				return _bale_point(twine + offset, angle, 0.008), 0.015, 24)
		# Simpul di atas dengan dua ujung tali.
		var knot: Vector3 = _bale_point(twine, PI * 0.5, 0.02)
		_add_box("rope", knot, Vector3(0.07, 0.05, 0.06), Basis(Vector3.UP, 0.5))
		_add_spar("rope", knot, knot + Vector3(0.07, 0.015, 0.11), 0.011, 0.008, 5)
		_add_spar("rope", knot, knot + Vector3(-0.08, 0.02, 0.08), 0.011, 0.008, 5)


# --- Berkas jerami berdiri ---

func _build_sheaf() -> void:
	var profile: Curve = Curve.new()
	profile.max_value = 1.1
	for point: Vector2 in [
			Vector2(0.0, 0.3), Vector2(0.14, 0.25), Vector2(0.36, 0.17), Vector2(SHEAF_WAIST, 0.125),
			Vector2(0.66, 0.16), Vector2(0.84, 0.24), Vector2(0.94, 0.24), Vector2(1.0, 0.002)]:
		profile.add_point(point, 0.0, 0.0, Curve.TANGENT_LINEAR, Curve.TANGENT_LINEAR)
	# U mengikuti tinggi, jadi batangnya tegak.
	_add_grid(_get_tool("straw"), 16, 16, func(u: float, v: float) -> Vector3:
		var radius: float = profile.sample(u) * (1.0 + 0.05 * sin(v * TAU * 6.0))
		return Vector3(cos(v * TAU - PI) * radius, u, sin(v * TAU - PI) * radius), true)
	for index: int in 90:
		var angle: float = TAU * index / 90.0 + _random.randf_range(-0.05, 0.05)
		var out: Vector3 = Vector3(cos(angle), 0.0, sin(angle))
		var reach: float = _random.randf_range(0.35, 1.0)
		# Bulirnya mekar di atas, pangkal batangnya menyebar di bawah.
		var tip: Vector3 = out * 0.23 * reach + Vector3.UP * (0.88 + 0.1 * (1.0 - reach))
		_add_strand(
			tip, out * reach * 0.6 + Vector3.UP + _jitter(0.15), _random.randf_range(0.1, 0.24), 0.026)
		if index % 2 == 0:
			_add_strand(
				out * 0.2 + Vector3.UP * 0.24, out * 0.5 + Vector3.DOWN + _jitter(0.06), 0.24, 0.022)
	for y: float in [SHEAF_WAIST - 0.025, SHEAF_WAIST + 0.01, SHEAF_WAIST + 0.045]:
		_add_twine(func(angle: float) -> Vector3:
			return Vector3(cos(angle) * 0.14, y, sin(angle) * 0.14), 0.018, 16)
	_add_box("rope", Vector3(0.02, SHEAF_WAIST + 0.01, 0.155), Vector3(0.07, 0.07, 0.05))
	_add_spar(
		"rope", Vector3(0.02, SHEAF_WAIST, 0.16), Vector3(0.09, SHEAF_WAIST - 0.17, 0.22), 0.013, 0.01, 5)
	_add_spar(
		"rope", Vector3(0.01, SHEAF_WAIST, 0.16), Vector3(-0.06, SHEAF_WAIST - 0.14, 0.23), 0.013, 0.01, 5)


# --- Orang-orangan latihan ---

func _build_dummy() -> void:
	# Penyangga: palang silang di tanah, tiang, dan empat penopang miring.
	_add_box("wood", Vector3(0.0, 0.045, 0.0), Vector3(0.92, 0.09, 0.13))
	_add_box("wood", Vector3(0.0, 0.06, 0.0), Vector3(0.13, 0.1, 0.72))
	_add_spar("wood", Vector3.ZERO, Vector3.UP * 1.45, 0.06, 0.05, 8)
	for foot: Vector3 in [
			Vector3(0.38, 0.08, 0.0), Vector3(-0.38, 0.08, 0.0),
			Vector3(0.0, 0.1, 0.3), Vector3(0.0, 0.1, -0.3)]:
		_add_spar("wood", foot, Vector3(0.0, 0.46, 0.0) + foot.normalized() * 0.03, 0.03, 0.03, 6)
	# Badan: karung goni berisi jerami, bahunya lebar dan pinggangnya terikat.
	_add_lathe("burlap", PackedVector2Array([
		Vector2(0.17, 0.58), Vector2(0.215, 0.66), Vector2(0.2, 0.75), Vector2(0.168, 0.81),
		Vector2(0.2, 0.88), Vector2(0.25, 1.0), Vector2(0.27, 1.12), Vector2(0.235, 1.23),
		Vector2(0.13, 1.295), Vector2(0.075, 1.32)]), 0.76, 2.4, 18)
	_add_twine(func(angle: float) -> Vector3:
		return Vector3(cos(angle) * 0.182, 0.81, sin(angle) * 0.142), 0.02, 16)
	# Jerami menyembul dari bawah badan.
	for index: int in 44:
		var angle: float = TAU * index / 44.0
		var out: Vector3 = Vector3(cos(angle), 0.0, sin(angle) * 0.76)
		_add_strand(
			out * _random.randf_range(0.1, 0.17) + Vector3.UP * 0.62,
			out * 0.45 + Vector3.DOWN + _jitter(0.15), _random.randf_range(0.12, 0.2), 0.02)
	# Lengan: palang kayu berlengan goni, diikat di bahu dan pergelangan.
	_add_box("wood", Vector3(0.0, ARM_Y, 0.0), Vector3(1.34, 0.075, 0.075))
	for side: float in [-1.0, 1.0]:
		_add_grid(_get_tool("burlap"), 12, 6, func(u: float, v: float) -> Vector3:
			var radius: float = [0.12, 0.112, 0.1, 0.095, 0.092, 0.07, 0.088][roundi(v * 6.0)]
			var angle: float = u * TAU - PI * 0.5
			return Vector3(
				side * lerpf(0.2, 0.57, v), ARM_Y + sin(angle) * radius, cos(angle) * radius),
			side < 0.0)
		_add_twine(func(angle: float) -> Vector3:
			return Vector3(side * 0.508, ARM_Y + sin(angle) * 0.078, cos(angle) * 0.078), 0.016, 12)
		for index: int in 26:
			var angle: float = TAU * index / 26.0
			var out: Vector3 = Vector3(0.0, sin(angle), cos(angle))
			_add_strand(
				Vector3(side * 0.53, ARM_Y, 0.0) + out * 0.06,
				Vector3(side, 0.0, 0.0) + out * 0.5 + _jitter(0.12),
				_random.randf_range(0.1, 0.17), 0.018)
	# Kepala: karung bulat yang diikat di leher.
	var head: PackedVector2Array = PackedVector2Array([
		Vector2(0.13, 1.27), Vector2(0.085, 1.325), Vector2(0.12, 1.37)])
	for index: int in range(2, 11):
		var angle: float = lerpf(-0.9, PI * 0.5, (index - 1) / 9.0)
		head.append(Vector2(maxf(0.002, cos(angle) * 0.2), 1.545 + sin(angle) * 0.2))
	_add_lathe("burlap_head", head, 0.95, 2.0, 18)
	for y: float in [1.315, 1.345]:
		_add_twine(func(angle: float) -> Vector3:
			return Vector3(cos(angle) * 0.1, y, sin(angle) * 0.095), 0.018, 14)
	for index: int in 22:
		_add_strand(
			Vector3(0.0, 1.72, 0.0) + _jitter(0.035),
			Vector3.UP + _jitter(0.75), _random.randf_range(0.1, 0.19), 0.02)
	# Mata silang dan mulut jahitan.
	for side: float in [-1.0, 1.0]:
		for turn: float in [-0.8, 0.8]:
			_add_box(
				"ink", Vector3(side * 0.078, 1.575, 0.178), Vector3(0.075, 0.02, 0.02),
				Basis(Vector3.BACK, turn))
	for index: int in 5:
		var x: float = (index - 2) * 0.034
		_add_box(
			"ink", Vector3(x, 1.478 + x * x * 5.0, 0.181 - absf(x) * 0.2), Vector3(0.037, 0.016, 0.02))
	# Sasaran di dada: tiga lapis bundar, makin ke tengah makin menonjol.
	for ring: Array in [["paint_red", 0.165], ["paint_white", 0.112], ["paint_red", 0.056]]:
		var radius: float = ring[1]
		var front: float = 0.232 - radius * 0.16
		_add_spar(
			ring[0], Vector3(0.0, 1.04, front - 0.07), Vector3(0.0, 1.045, front), radius, radius, 16)
