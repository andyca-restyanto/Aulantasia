class_name SpellVfxMoves
extends SpellVfxParts
## Gerakan khusus sihir Rune, satu fungsi untuk tiap `vfx_type`. Gerakan dasarnya ada di SpellVfx.
##
## Tiap fungsi selesai tepat saat sihirnya mengenai target. `points` = posisi kaki para target dan
## `from` = tangan perapal. Angkanya dari `spell_vfx` dan `spell_anims` di `battle_effects.json`.

const GOLDEN_ANGLE: float = 2.399963
const SERPENT_SEGMENTS: int = 11
## Awan petir punya ukuran sendiri; `size`-nya adalah tebal petir.
const CLOUD_WIDTH: float = 0.75
const STORM_CLOUD: Color = Color(0.3, 0.33, 0.45)


## `false` bila `vfx_type`-nya bukan salah satu gerakan di sini.
func _play_move(from: Vector3, points: Array[Vector3]) -> bool:
	match _vfx_type:
		"meteor":
			await _play_meteor(points)
		"orbit":
			await _play_orbit(points)
		"geyser":
			await _play_geyser(points)
		"storm":
			await _play_storm(from, points)
		"cage":
			await _play_cage(points)
		"cross":
			await _play_cross(points)
		"sigil":
			await _play_sigil(points)
		"boomerang":
			await _play_boomerang(from, points)
		"gate":
			await _play_gate(from, points)
		"serpent":
			await _play_serpent(from, points)
		"jaws":
			await _play_jaws(points)
		"hammer":
			await _play_hammer(points)
		"eclipse":
			await _play_eclipse(points)
		"shatter":
			await _play_shatter(points)
		"sweep":
			await _play_sweep(points)
		"hover":
			await _play_hover(points)
		"grasp":
			await _play_grasp(points)
		"ripple":
			await _play_ripple(points)
		"twister":
			await _play_twister(from, points)
		"constellation":
			await _play_constellation(points)
		"implosion":
			await _play_implosion(points)
		"bombard":
			await _play_bombard(from, points)
		"crescent":
			await _play_crescent(from, points)
		"fissure":
			await _play_fissure(from, points)
		"swoop":
			await _play_swoop(from, points)
		"curtain":
			await _play_curtain(points)
		"press":
			await _play_press(points)
		"prism":
			await _play_prism(from, points)
		"thundercloud":
			await _play_thundercloud(points)
		"heal_feathers":
			await _play_heal_feathers(points)
		"heal_bloom":
			await _play_heal_bloom(points)
		"heal_orbit":
			await _play_heal_orbit(points)
		"heal_tide":
			await _play_heal_tide(from, points)
		"heal_link":
			await _play_heal_link(from, points)
		"heal_halo":
			await _play_heal_halo(points)
		"heal_wings":
			await _play_heal_wings(points)
		"heal_pool":
			await _play_heal_pool(points)
		"heal_lantern":
			await _play_heal_lantern(points)
		"heal_phoenix":
			await _play_heal_phoenix(points)
		_:
			return false
	return true


# --- Serangan ---

## Benda besar jatuh miring dari langit, lalu tanah di sekelilingnya terangkat.
func _play_meteor(points: Array[Vector3]) -> void:
	var seconds: float = _get_seconds()
	for spot: Vector3 in _get_spots(points):
		for index: int in _get_count():
			var landing: Vector3 = spot + (
				Vector3.ZERO if index == 0 else _get_scatter(0.8, 0.5))
			var rock: Sprite3D = _add_sprite(
				_get_texture(), _color, _get_size(), landing + Vector3(1.9, _get_height(), 0.0))
			_leave_trail(rock, _accent, seconds)
			_fly(rock, landing + Vector3.UP * 0.2, seconds, index * 0.16, Tween.EASE_IN)
			_after(seconds + index * 0.16, _add_crater.bind(landing, _get_size() * 0.55))
	await _wait(seconds + (_get_count() - 1) * 0.16)


## Benda mengitari target makin rapat, lalu menghantamnya serempak.
func _play_orbit(points: Array[Vector3]) -> void:
	var seconds: float = _get_seconds()
	var count: int = _get_count()
	for spot: Vector3 in _get_spots(points):
		for index: int in count:
			var sprite: Sprite3D = _add_sprite(
				_get_texture(), _color if index % 2 == 0 else _accent, _get_size(), spot)
			_electrify(sprite, seconds)
			var tween: Tween = create_tween()
			tween.tween_method(func(progress: float) -> void:
				var angle: float = index * TAU / count + progress * TAU * 1.5
				var radius: float = 1.15 * (1.0 - pow(progress, 3.0)) + 0.05
				sprite.global_position = spot + Vector3(
					cos(angle) * radius, BODY_HEIGHT + sin(angle * 2.0) * 0.18, sin(angle) * radius),
				0.0, 1.0, seconds)
			tween.tween_callback(sprite.queue_free)
		_add_ring(spot, _accent, 1.4, 0.3, seconds)
	await _wait(seconds)
	for spot: Vector3 in _get_spots(points):
		_add_sparks(spot, _accent, 16, 0.3, 3.0)
		_add_light(spot, 5.0)


## Semburan dari tanah; isinya terlempar tinggi lalu jatuh lagi.
func _play_geyser(points: Array[Vector3]) -> void:
	for spot: Vector3 in _get_spots(points):
		_add_ring(spot, _accent, 0.2, 0.9 * _get_soft_scale(), 0.3)
	await _wait(0.25)
	for spot: Vector3 in _get_spots(points):
		_add_column(spot, 0.3 * _get_soft_scale(), _get_height(), _color, 0.14, 0.5)
		_add_column(spot, 0.14 * _get_soft_scale(), _get_height() * 1.25, _accent, 0.12, 0.45)
		_add_light(spot, 5.0)
		for index: int in _get_count():
			var drop: Sprite3D = _add_sprite(
				_get_texture(), _color if index % 2 == 0 else _accent, _get_size(),
				spot + Vector3.UP * 0.2)
			_fly(
				drop, spot + _get_scatter(1.3, 0.8), randf_range(0.5, 0.8), index * 0.025,
				Tween.EASE_IN_OUT, _get_height() * randf_range(0.7, 1.1))
		await _wait(STAGGER_SECONDS)
	await _wait(0.4)


## Badai benda kecil yang melintasi semua target dari arah perapal.
func _play_storm(from: Vector3, points: Array[Vector3]) -> void:
	var center: Vector3 = _get_center(points)
	var direction: Vector3 = _get_direction(from, center)
	var side: Vector3 = direction.cross(Vector3.UP)
	var width: float = _get_spread(points, center) + 0.7
	var seconds: float = _get_seconds()
	for index: int in _get_count():
		var sprite: Sprite3D = _add_turned(
			_get_texture(), _color if index % 3 > 0 else _accent, _get_size() * randf_range(0.7, 1.2),
			from, randf() * TAU)
		var lane: Vector3 = side * randf_range(-width, width)
		var start: Vector3 = Vector3(from.x, 0.0, from.z) + lane * 0.5
		var end: Vector3 = center + lane + direction * randf_range(1.2, 2.2)
		var lift: float = randf_range(0.2, 1.4)
		var phase: float = randf() * TAU
		sprite.hide()
		var tween: Tween = create_tween()
		tween.tween_interval(randf() * seconds * 0.55)
		tween.tween_callback(sprite.show)
		tween.tween_method(func(progress: float) -> void:
			sprite.global_position = start.lerp(end, progress) + Vector3.UP * (
				lift + sin(phase + progress * TAU * 1.5) * 0.28)
			_turn(sprite, phase + progress * TAU * 1.2),
			0.0, 1.0, seconds * 0.6)
		tween.parallel().tween_property(
			sprite, "modulate:a", 0.0, 0.15).set_delay(seconds * 0.45)
		tween.tween_callback(sprite.queue_free)
	await _wait(seconds * 0.85)


## Tiang atau duri muncul melingkari target, lalu lingkaran kedua menutup di dalamnya.
func _play_cage(points: Array[Vector3]) -> void:
	var is_solid: bool = DataManager.read_bool(_config, "solid", false)
	var count: int = _get_count()
	for spot: Vector3 in _get_spots(points):
		for index: int in count:
			var angle: float = index * TAU / count
			_after(index * 0.035, func() -> void:
				var foot: Vector3 = spot + Vector3(cos(angle), 0.0, sin(angle)) * 0.85
				if _is_electric:
					_add_lightning(foot + Vector3.UP * _get_height(), foot)
					return
				_add_column(
					foot, _get_size(), _get_height(),
					_color if index % 2 == 0 else _accent, 0.1, 0.7, is_solid)
				_add_flare(spot + Vector3(cos(angle), 0.35, sin(angle)) * Vector3(0.85, 1.0, 0.85)))
	await _wait(count * 0.035 + 0.22)
	for spot: Vector3 in _get_spots(points):
		_add_ring(spot, _accent, 1.3, 0.2, 0.25)
		if _is_electric:
			_add_sky_strike(spot, _get_size() * BOLT_GLOW * 1.5)
			continue
		_add_column(spot, _get_size() * 2.2, _get_height() * 1.5, _color, 0.1, 0.4)
		_add_light(spot, 6.0)
	await _wait(0.15)


## Dua sinar raksasa bersilang di badan target.
func _play_cross(points: Array[Vector3]) -> void:
	for spot: Vector3 in points:
		var center: Vector3 = spot + Vector3.UP * BODY_HEIGHT
		for side: float in [-1.0, 1.0]:
			var reach: Vector3 = Vector3(side * 1.7, _get_height(), 0.0)
			_add_beam(center + reach, center - reach * 0.28, _get_size(), _color, _get_seconds())
			_add_beam(center + reach, center - reach * 0.28, _get_size() * 0.4, _accent, _get_seconds())
			await _wait(0.09)
		_add_flare(center, 1.7)
		_add_light(spot, 5.0)
	await _wait(0.12)


## Garis cahaya melukis bintang di tanah, lalu bintangnya menyala ke atas.
func _play_sigil(points: Array[Vector3]) -> void:
	var center: Vector3 = _get_center(points) + Vector3.UP * GROUND_HEIGHT
	var radius: float = _get_spread(points, center) + 0.9
	var corners: int = maxi(3, _get_count())
	# Bintang ditarik dengan melompati sudut di sebelahnya; segitiga ditarik biasa.
	var skip: int = 1 if corners < 5 else 2
	for index: int in corners:
		var start: float = index * skip * TAU / corners - PI * 0.5
		var end: float = (index + 1) * skip * TAU / corners - PI * 0.5
		_add_beam(
			center + Vector3(cos(start), 0.0, sin(start)) * radius,
			center + Vector3(cos(end), 0.0, sin(end)) * radius, _get_size(),
			_color if index % 2 == 0 else _accent, 0.7)
		_add_flare(center + Vector3(cos(end), 0.1, sin(end)) * radius)
		await _wait(0.075)
	_add_ring(center, _accent, radius * 0.95, radius * 1.15, 0.5)
	for point: Vector3 in points:
		_add_column(point, 0.28 * _get_soft_scale(), _get_height(), _color, 0.12, 0.45)
		_add_sparks(point, _accent, 12, 0.35, 3.2)
	_add_light(center, 7.0)
	await _wait(0.15)


## Benda berputar menembus semua target, lalu kembali ke perapal.
func _play_boomerang(from: Vector3, points: Array[Vector3]) -> void:
	var direction: Vector3 = _get_direction(from, _get_center(points))
	var path: Array[Vector3] = [from]
	for point: Vector3 in points:
		path.append(point + Vector3.UP * BODY_HEIGHT)
	path.append(path.back() + direction * 1.1 + Vector3.UP * 0.35)
	var sprite: Sprite3D = _add_turned(_get_texture(), _color, _get_size(), from, 0.0)
	_leave_trail(sprite, _accent, _get_seconds() * 2.0)
	_electrify(sprite, _get_seconds() * 2.0)
	if _is_electric:
		# Bola listriknya menyambar target berikutnya setiap kali lewat.
		for index: int in points.size():
			_after(
				_get_seconds() * index / (path.size() - 1),
				_add_lightning.bind(path[index], path[index + 1], 0.16))
	var tween: Tween = create_tween()
	tween.tween_method(func(progress: float) -> void:
		sprite.global_position = _sample(path, progress)
		_turn(sprite, progress * TAU * 3.0), 0.0, 1.0, _get_seconds())
	tween.tween_method(func(progress: float) -> void:
		sprite.global_position = (path.back() as Vector3).lerp(from, progress) + (
			Vector3.UP * sin(progress * PI) * 0.8)
		_turn(sprite, -progress * TAU * 3.0), 0.0, 1.0, _get_seconds())
	tween.tween_callback(sprite.queue_free)
	await _wait(_get_seconds() * 1.35)


## Gerbang bercahaya terbuka di atas perapal dan memuntahkan benda ke semua target.
func _play_gate(from: Vector3, points: Array[Vector3]) -> void:
	var direction: Vector3 = _get_direction(from, _get_center(points))
	var gate: Vector3 = from - direction * 0.5 + Vector3.UP * 1.15
	for index: int in 3:
		var circle: Sprite3D = _add_sprite(
			CIRCLE_TEXTURE, _accent if index == 1 else _color, 1.7 - index * 0.45, gate)
		circle.scale = Vector3.ONE * 0.05
		var tween: Tween = create_tween()
		tween.tween_property(circle, "scale", Vector3.ONE, 0.3).set_trans(Tween.TRANS_BACK).set_ease(
			Tween.EASE_OUT)
		tween.tween_interval(_get_count() * 0.09)
		tween.tween_property(circle, "scale", Vector3.ONE * 0.05, 0.25)
		tween.tween_callback(circle.queue_free)
	_add_light(gate, 4.0)
	await _wait(0.32)
	var seconds: float = _get_seconds()
	for index: int in _get_count():
		var point: Vector3 = points[index % points.size()]
		var target: Vector3 = point + Vector3(0.0, BODY_HEIGHT, 0.0) + _get_scatter(0.25, 0.2)
		var sprite: Sprite3D = _add_turned(
			_get_texture(), _color if index % 2 == 0 else _accent, _get_size(),
			gate + _get_scatter(0.4, 0.1) + Vector3.UP * randf_range(-0.3, 0.3),
			_get_screen_angle(gate, target) if DataManager.read_bool(_config, "aimed", false) else 0.0)
		_fly(sprite, target, seconds, 0.0, Tween.EASE_IN, 0.5)
		_after(seconds, _add_sparks.bind(point, _accent, 4, 0.3, 2.0))
		await _wait(0.08)
	await _wait(seconds)


## Ular tenaga meliuk dari perapal dan melewati target satu per satu.
func _play_serpent(from: Vector3, points: Array[Vector3]) -> void:
	var path: Array[Vector3] = [from]
	for point: Vector3 in points:
		path.append(point + Vector3.UP * BODY_HEIGHT)
	path.append(path.back() + _get_direction(from, _get_center(points)) * 1.6 + Vector3.UP * 1.2)
	var is_left: bool = _is_leftward(from, points[0])
	var seconds: float = _get_seconds()
	for index: int in SERPENT_SEGMENTS:
		var is_head: bool = index == 0
		var part: Sprite3D = _add_sprite(
			_get_texture() if is_head else ORB_TEXTURE, _accent if index % 3 == 1 else _color,
			_get_size() * (1.5 if is_head else 0.85 * (1.0 - index * 0.06)), from)
		part.flip_h = is_head and is_left
		part.render_priority = 3 if is_head else 2
		part.hide()
		var tween: Tween = create_tween()
		tween.tween_interval(index * 0.035)
		tween.tween_callback(part.show)
		tween.tween_method(func(progress: float) -> void:
			part.global_position = _sample(path, progress) + Vector3(
				0.0, sin(progress * TAU * 2.0) * 0.32, cos(progress * TAU * 2.0) * 0.22),
			0.0, 1.0, seconds)
		tween.tween_property(part, "modulate:a", 0.0, 0.12)
		tween.tween_callback(part.queue_free)
	await _wait(seconds * 0.8)


## Rahang atas dan bawah menutup di badan target.
func _play_jaws(points: Array[Vector3]) -> void:
	var seconds: float = _get_seconds()
	for spot: Vector3 in points:
		var center: Vector3 = spot + Vector3.UP * BODY_HEIGHT
		for side: float in [1.0, -1.0]:
			var jaw: Sprite3D = _add_turned(
				_get_texture(), _color if side > 0.0 else _accent, _get_size(),
				center + Vector3.UP * side * 1.35, 0.0 if side > 0.0 else PI)
			var tween: Tween = create_tween()
			tween.tween_property(
				jaw, "global_position", center + Vector3.UP * side * 1.05, seconds * 0.55)
			tween.tween_property(
				jaw, "global_position", center + Vector3.UP * side * _get_size() * 0.3, seconds * 0.2
				).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
			tween.tween_interval(0.18)
			tween.tween_property(jaw, "modulate:a", 0.0, 0.2)
			tween.tween_callback(jaw.queue_free)
		_after(seconds * 0.75, _add_sparks.bind(spot, _accent, 14, 0.4, 2.6))
	await _wait(seconds * 0.75)


## Palu raksasa mengayun dan menghantam tanah di tengah target.
func _play_hammer(points: Array[Vector3]) -> void:
	var center: Vector3 = _get_center(points)
	var seconds: float = _get_seconds()
	var length: float = _get_size()
	var pivot: Vector3 = center + Vector3(length * 0.75, 0.25, 0.0)
	var hammer: Sprite3D = _add_turned(_get_texture(), _color, length, pivot, 0.0)
	var tween: Tween = create_tween()
	# Gagangnya berputar pada `pivot`: diangkat sebentar, lalu dijatuhkan.
	var swing: Callable = func(angle: float) -> void:
		_turn(hammer, angle)
		hammer.global_position = pivot + hammer.global_basis.y.normalized() * length * 0.5
	swing.call(-0.5)
	tween.tween_method(swing, -0.5, -0.95, seconds * 0.55).set_trans(Tween.TRANS_SINE)
	tween.tween_method(swing, -0.95, 1.45, seconds * 0.45).set_trans(Tween.TRANS_QUAD).set_ease(
		Tween.EASE_IN)
	tween.tween_interval(0.2)
	tween.tween_property(hammer, "modulate:a", 0.0, 0.25)
	tween.tween_callback(hammer.queue_free)
	await _wait(seconds)
	var radius: float = _get_spread(points, center) + 0.9
	for index: int in _get_count():
		_add_ring(center, _accent if index % 2 == 0 else _color, 0.3, radius + index * 0.45, 0.45, index * 0.07)
	_add_crater(center, radius * 0.75)


## Cakram gelap menutupi matahari atau bulan di atas target, lalu cahayanya runtuh ke bawah.
func _play_eclipse(points: Array[Vector3]) -> void:
	var center: Vector3 = _get_center(points)
	var sky: Vector3 = center + Vector3.UP * _get_height()
	var seconds: float = _get_seconds()
	var disc: Sprite3D = _add_sprite(_get_texture(), _color, _get_size(), sky)
	disc.scale = Vector3.ONE * 0.1
	var shade: Sprite3D = _add_sprite(
		ORB_TEXTURE, Color(0.05, 0.03, 0.09), _get_size() * 0.72, sky + Vector3.RIGHT * _get_size())
	shade.render_priority = 3
	shade.modulate.a = 0.0
	var tween: Tween = create_tween().set_parallel()
	tween.tween_property(disc, "scale", Vector3.ONE, seconds * 0.45).set_trans(Tween.TRANS_BACK).set_ease(
		Tween.EASE_OUT)
	tween.tween_property(shade, "modulate:a", 1.0, seconds * 0.3).set_delay(seconds * 0.25)
	tween.tween_property(shade, "global_position", sky, seconds * 0.6).set_delay(seconds * 0.3)
	_add_ring(center, _accent, _get_spread(points, center) + 1.4, 0.4, seconds)
	await _wait(seconds)
	for point: Vector3 in points:
		_add_beam(sky, point, 0.2 * _get_soft_scale(), _color, 0.3)
		_add_beam(sky, point, 0.08 * _get_soft_scale(), _accent, 0.3)
		_add_light(point, 5.0)
	var ending: Tween = create_tween().set_parallel()
	for sprite: Sprite3D in [disc, shade]:
		ending.tween_property(sprite, "scale", Vector3.ONE * 1.5, 0.35)
		ending.tween_property(sprite, "modulate:a", 0.0, 0.35)
		ending.tween_callback(sprite.queue_free).set_delay(0.36)
	await _wait(0.16)


## Bongkahan tumbuh mengurung target, retak, lalu pecah ke segala arah.
func _play_shatter(points: Array[Vector3]) -> void:
	var seconds: float = _get_seconds()
	var blocks: Array[Sprite3D] = []
	for point: Vector3 in points:
		var block: Sprite3D = _add_sprite(
			_get_texture(), Color(_color, 0.85), _get_size(), point + Vector3.UP * _get_size() * 0.45)
		block.scale = Vector3(1.0, 0.05, 1.0)
		var tween: Tween = create_tween()
		tween.tween_property(block, "scale", Vector3.ONE, seconds * 0.5).set_trans(
			Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		for shake: int in 4:
			tween.tween_property(
				block, "global_position:x", point.x + (0.05 if shake % 2 == 0 else -0.05), seconds * 0.1)
		blocks.append(block)
		_add_ring(point, _accent, 0.3, 1.0, seconds * 0.6)
		await _wait(0.06)
	await _wait(seconds)
	for index: int in points.size():
		blocks[index].queue_free()
		for shard: int in _get_count():
			var angle: float = shard * TAU / _get_count()
			var piece: Sprite3D = _add_turned(
				_get_texture(), _accent if shard % 2 == 0 else _color, _get_size() * 0.28,
				points[index] + Vector3.UP * 0.6, angle)
			_fly(
				piece, points[index] + Vector3(cos(angle) * 1.5, 0.1, sin(angle) * 0.9), 0.45, 0.0,
				Tween.EASE_OUT, 0.6)
		_add_light(points[index], 5.0)


## Sinar tegak dari langit menyapu semua target dari satu sisi ke sisi lain.
func _play_sweep(points: Array[Vector3]) -> void:
	var center: Vector3 = _get_center(points)
	var radius: float = _get_spread(points, center) + 1.0
	var sky: Vector3 = center + Vector3.UP * _get_height()
	var seconds: float = _get_seconds()
	_add_flare(sky, 2.2, seconds)
	for index: int in _get_count():
		var side: float = -1.0 if index % 2 == 0 else 1.0
		var start: Vector3 = center + Vector3(side * 0.6, 0.0, radius * side)
		var end: Vector3 = center - Vector3(side * 0.6, 0.0, radius * side)
		for layer: int in 2:
			var beam: MeshInstance3D = _add_segment(
				sky, start, _get_size() * (1.0 if layer == 0 else 0.4), _color if layer == 0 else _accent)
			var tween: Tween = create_tween()
			tween.tween_method(func(progress: float) -> void:
				_stretch(beam, sky, start.lerp(end, progress)), 0.0, 1.0, seconds).set_trans(
				Tween.TRANS_SINE)
			_fade_mesh(tween, beam, 0.15)
		for step: int in 7:
			_after(seconds * step / 7.0, _add_sparks.bind(
				start.lerp(end, step / 6.0), _accent, 5, 0.25, 2.4))
		await _wait(seconds)


## Senjata tenaga melayang berjajar di atas target, lalu jatuh satu per satu.
func _play_hover(points: Array[Vector3]) -> void:
	var count: int = _get_count()
	var angle: float = deg_to_rad(DataManager.read_float(_config, "angle", 0.0))
	for index: int in count:
		for point: Vector3 in points:
			var ratio: float = 0.0 if count == 1 else index * 2.0 / (count - 1) - 1.0
			var start: Vector3 = point + Vector3(
				ratio * 0.75, _get_height() - ratio * ratio * 0.35, 0.0)
			var blade: Sprite3D = _add_turned(
				_get_texture(), _color if index % 2 == 0 else _accent, _get_size(), start, angle)
			_electrify(blade, 0.8)
			var full: Vector3 = blade.scale
			blade.scale = full * 0.05
			var tween: Tween = create_tween()
			tween.tween_property(blade, "scale", full, 0.16).set_trans(Tween.TRANS_BACK).set_ease(
				Tween.EASE_OUT)
			tween.tween_interval((count - 1 - index) * 0.06 + 0.18 + index * 0.08)
			tween.tween_property(
				blade, "global_position", point + Vector3(ratio * 0.25, _get_size() * 0.4, 0.0), 0.11
				).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
			tween.tween_callback(_add_sparks.bind(point, _accent, 8, 0.25, 2.4))
			tween.tween_callback(_add_ring.bind(point, _color, 0.2, 0.9, 0.25))
			if _is_electric:
				tween.tween_callback(_add_sky_strike.bind(
					point + Vector3(ratio * 0.25, 0.0, 0.0), 0.22))
			tween.tween_interval(0.12)
			tween.tween_property(blade, "modulate:a", 0.0, 0.18)
			tween.tween_callback(blade.queue_free)
		await _wait(0.06)
	await _wait(0.45 + count * 0.08)


## Sulur tumbuh melengkung dari tanah dan memeluk target.
func _play_grasp(points: Array[Vector3]) -> void:
	var count: int = _get_count()
	var steps: int = 6
	for step: int in steps:
		for spot: Vector3 in points:
			for index: int in count:
				var from: Vector3 = _get_tendril_point(spot, index, count, float(step) / steps)
				var to: Vector3 = _get_tendril_point(spot, index, count, float(step + 1) / steps)
				var part: MeshInstance3D = _add_segment(
					from, to, _get_size() * (1.0 - step * 0.12), _color if index % 2 == 0 else _accent)
				var tween: Tween = create_tween()
				tween.tween_interval(0.75 - step * 0.05)
				_fade_mesh(tween, part, 0.25)
				if step % 2 == 1:
					_add_flare(to, 0.7, 0.6)
		await _wait(0.07)
	for spot: Vector3 in points:
		_add_ring(spot, _accent, 1.1, 0.25, 0.25)
	await _wait(0.2)


func _get_tendril_point(spot: Vector3, index: int, count: int, progress: float) -> Vector3:
	var angle: float = index * TAU / count + progress * 2.2
	var radius: float = lerpf(1.05, 0.22, progress)
	return spot + Vector3(
		cos(angle) * radius, sin(progress * PI * 0.62) * _get_height(), sin(angle) * radius * 0.8)


## Riak melebar di kaki target, dan tiap riak melontarkan percikan ke atas.
func _play_ripple(points: Array[Vector3]) -> void:
	for index: int in _get_count():
		for point: Vector3 in points:
			var drop: Sprite3D = _add_sprite(
				_get_texture(), _color, _get_size(), point + Vector3.UP * _get_height())
			_fly(drop, point + Vector3.UP * 0.1, 0.22, 0.0, Tween.EASE_IN)
			_after(0.22, func() -> void:
				for ring: int in 3:
					_add_ring(point, _accent if ring == 1 else _color, 0.1, 0.6 + ring * 0.35, 0.5, ring * 0.07)
				for splash: int in 6:
					var angle: float = splash * TAU / 6.0
					var bead: Sprite3D = _add_sprite(
						_get_texture(), _accent, _get_size() * 0.4, point + Vector3.UP * 0.1)
					_fly(
						bead, point + Vector3(cos(angle) * 0.7, 0.05, sin(angle) * 0.5), 0.35, 0.0,
						Tween.EASE_OUT, 0.7))
		await _wait(0.24)
	await _wait(0.05)


## Angin puyuh kecil yang berjalan dari perapal menuju target.
func _play_twister(from: Vector3, points: Array[Vector3]) -> void:
	var center: Vector3 = _get_center(points)
	var start: Vector3 = Vector3(from.x, 0.0, from.z)
	var radius: float = _get_spread(points, center) * 0.6 + 0.55
	var color: Color = STORM_CLOUD.lightened(0.1) if _is_electric else _color
	var seconds: float = _get_seconds()
	var count: int = _get_count()
	for index: int in count:
		var sprite: Sprite3D = _add_sprite(
			_get_texture(), color if index % 3 > 0 else _accent, _get_size(), start)
		var ratio: float = float(index) / count
		var tween: Tween = create_tween()
		tween.tween_method(func(progress: float) -> void:
			var turn: float = ratio * TAU * 4.0 + progress * TAU * 3.0
			var reach: float = lerpf(0.12, radius, ratio) * (0.6 + progress * 0.6)
			var sway: Vector3 = Vector3(0.0, 0.0, sin(progress * TAU) * 0.35)
			sprite.global_position = start.lerp(center, minf(1.0, progress * 1.25)) + sway + Vector3(
				cos(turn) * reach, 0.1 + ratio * _get_height(), sin(turn) * reach),
			0.0, 1.0, seconds)
		tween.tween_property(sprite, "modulate:a", 0.0, 0.2)
		tween.tween_callback(sprite.queue_free)
	for step: int in 5:
		_add_ring(start.lerp(center, step / 4.0), _accent, 0.7, 0.2, 0.35)
		if _is_electric:
			for index: int in 2:
				var foot: Vector3 = start.lerp(center, step / 4.0) + _get_scatter(radius, 0.4)
				_add_lightning(
					foot + Vector3(randf_range(-0.4, 0.4), _get_height() + 0.6, 0.0), foot, 0.17)
			_add_light(start.lerp(center, step / 4.0), 5.0)
		await _wait(seconds * 0.18)


## Bintang menyala satu per satu di langit, terhubung garis, lalu menembak ke bawah.
func _play_constellation(points: Array[Vector3]) -> void:
	var center: Vector3 = _get_center(points)
	var radius: float = _get_spread(points, center) + 1.0
	var stars: Array[Vector3] = []
	for index: int in _get_count():
		var ratio: float = index * 2.0 / maxi(1, _get_count() - 1) - 1.0
		stars.append(center + Vector3(
			ratio * radius, _get_height() + (0.32 if index % 2 == 0 else -0.2), -absf(ratio) * 0.5))
		_add_flare(stars.back(), 1.6, 1.1)
		if index > 0:
			_add_beam(stars[index - 1], stars[index], _get_size(), _accent, 0.6)
		await _wait(0.085)
	await _wait(0.1)
	for index: int in stars.size():
		var point: Vector3 = points[index % points.size()]
		_add_beam(stars[index], point + Vector3.UP * 0.2, _get_size() * 1.6, _color, 0.22)
		_add_sparks(point, _accent, 6, 0.3, 2.6)
		_add_light(point, 3.5)
		await _wait(0.05)
	await _wait(0.1)


## Tenaga di sekeliling target tersedot ke satu titik, lalu meletus.
func _play_implosion(points: Array[Vector3]) -> void:
	var seconds: float = _get_seconds()
	var spots: Array[Vector3] = _get_spots(points)
	for spot: Vector3 in spots:
		var core: Vector3 = spot + Vector3.UP * 0.6
		for index: int in _get_count():
			var angle: float = index * GOLDEN_ANGLE
			var start: Vector3 = core + Vector3(
				cos(angle) * 1.7, randf_range(-0.4, 1.2), sin(angle) * 1.1)
			var mote: Sprite3D = _add_sprite(
				_get_texture(), _color if index % 2 == 0 else _accent, _get_size(), start)
			_fly(mote, core, seconds * 0.55, seconds * 0.4 * index / _get_count(), Tween.EASE_IN)
		var orb: Sprite3D = _add_sprite(ORB_TEXTURE, Color(_accent.darkened(0.75), 1.0), 0.8 * _scale, core)
		orb.scale = Vector3.ONE * 0.05
		_electrify(orb, seconds)
		var tween: Tween = create_tween()
		tween.tween_property(orb, "scale", Vector3.ONE, seconds * 0.9)
		tween.tween_property(orb, "scale", Vector3.ONE * 0.05, seconds * 0.1)
		tween.tween_callback(orb.queue_free)
	await _wait(seconds)
	for spot: Vector3 in spots:
		_add_dome(spot, 0.9 * _get_soft_scale() + _get_spread(points, spot), _color, 0.35)
		_add_ring(spot, _accent, 0.2, 1.7 * _get_soft_scale(), 0.4)
		_add_sparks(spot, _accent, 20, 0.3, 3.6)
		_add_light(spot, 7.0)


## Lemparan melengkung beruntun; tiap yang jatuh meledak kecil.
func _play_bombard(from: Vector3, points: Array[Vector3]) -> void:
	var seconds: float = _get_seconds()
	for index: int in _get_count():
		var landing: Vector3 = points[index % points.size()] + (
			Vector3.ZERO if index < points.size() else _get_scatter(0.6, 0.4))
		var shell: Sprite3D = _add_sprite(
			_get_texture(), _color if index % 2 == 0 else _accent, _get_size(), from)
		_leave_trail(shell, _accent, seconds)
		_fly(shell, landing + Vector3.UP * 0.15, seconds, 0.0, Tween.EASE_IN_OUT, _get_height())
		_after(seconds, _add_crater.bind(landing, 0.42 * _get_soft_scale()))
		await _wait(0.13)
	await _wait(seconds)


## Sabit besar meluncur menembus barisan target dan meninggalkan bayangan.
func _play_crescent(from: Vector3, points: Array[Vector3]) -> void:
	var center: Vector3 = _get_center(points) + Vector3.UP * BODY_HEIGHT
	var direction: Vector3 = _get_direction(from, center)
	var is_left: bool = _is_leftward(from, center)
	var seconds: float = _get_seconds()
	for index: int in _get_count():
		for ghost: int in 4:
			var blade: Sprite3D = _add_sprite(
				_get_texture(), Color(_color if ghost == 0 else _accent, 1.0 - ghost * 0.24),
				_get_size() * (1.0 - ghost * 0.08), from)
			# Punggung sabitnya menghadap arah terbang.
			blade.flip_h = not is_left
			blade.scale.y = 1.35
			_fly(
				blade, center + direction * 1.6 + Vector3.UP * (index * 0.25), seconds,
				ghost * 0.045 + index * 0.2, Tween.EASE_IN)
	await _wait(seconds * 0.85 + (_get_count() - 1) * 0.2)
	for point: Vector3 in points:
		_add_sparks(point, _accent, 10, 0.4, 2.4)


## Retakan menyala menjalar di tanah, lalu isinya menyembur sepanjang retakan itu.
func _play_fissure(from: Vector3, points: Array[Vector3]) -> void:
	var start: Vector3 = Vector3(from.x, GROUND_HEIGHT, from.z)
	var steps: int = maxi(3, _get_count())
	for step: int in steps:
		for index: int in points.size():
			var end: Vector3 = points[index] + Vector3.UP * GROUND_HEIGHT
			_add_segment_for(
				_get_crack_point(start, end, step, steps, index),
				_get_crack_point(start, end, step + 1, steps, index), _get_size(), _accent, 0.8)
		await _wait(0.05)
	for step: int in range(maxi(1, steps - 4), steps + 1):
		for index: int in points.size():
			var place: Vector3 = _get_crack_point(
				start, points[index] + Vector3.UP * GROUND_HEIGHT, step, steps, index)
			var burst: Sprite3D = _add_sprite(
				_get_texture(), _color, _get_size() * 7.0, place + Vector3.UP * 0.15)
			_fly(
				burst, place + Vector3(randf_range(-0.2, 0.2), _get_height(), 0.0), 0.35, 0.0,
				Tween.EASE_OUT)
			_add_column(place, _get_size() * 1.8, _get_height() * 0.7, _color, 0.08, 0.35)
		await _wait(0.06)
	for point: Vector3 in points:
		_add_light(point, 5.0)


func _get_crack_point(
		start: Vector3, end: Vector3, step: int, steps: int, seed_value: int) -> Vector3:
	var place: Vector3 = start.lerp(end, float(step) / steps)
	if step > 0 and step < steps:
		place.z += (0.2 if (step + seed_value) % 2 == 0 else -0.2)
	return place


## Burung atau tombak tenaga naik tinggi, lalu menukik menembus target.
func _play_swoop(from: Vector3, points: Array[Vector3]) -> void:
	var center: Vector3 = _get_center(points) + Vector3.UP * 0.35
	var direction: Vector3 = _get_direction(from, center)
	var top: Vector3 = from.lerp(center, 0.35) + Vector3.UP * _get_height()
	var end: Vector3 = center + direction * 1.2 + Vector3.UP * 0.9
	var seconds: float = _get_seconds()
	var is_aimed: bool = DataManager.read_bool(_config, "aimed", false)
	var bird: Sprite3D = _add_turned(
		_get_texture(), _color, _get_size(), from, _get_screen_angle(from, top) if is_aimed else 0.0)
	_leave_trail(bird, _accent, seconds * 1.5)
	_electrify(bird, seconds)
	var tween: Tween = create_tween()
	tween.tween_property(bird, "global_position", top, seconds * 0.5).set_trans(Tween.TRANS_QUAD).set_ease(
		Tween.EASE_OUT)
	if is_aimed:
		tween.tween_callback(func() -> void: _turn(bird, _get_screen_angle(top, center)))
	tween.tween_property(bird, "global_position", center, seconds * 0.4).set_trans(Tween.TRANS_QUAD).set_ease(
		Tween.EASE_IN)
	tween.tween_property(bird, "global_position", end, seconds * 0.3)
	tween.parallel().tween_property(bird, "modulate:a", 0.0, seconds * 0.3)
	tween.tween_callback(bird.queue_free)
	await _wait(seconds * 0.9)
	for point: Vector3 in points:
		_add_crater(point, 0.5 * _get_soft_scale())
		if _is_electric:
			_add_sky_strike(point, 0.28)
	for index: int in _get_count():
		_add_ring(center, _accent, 0.3, 1.2 + index * 0.6, 0.4, index * 0.07)


## Tirai tegak menyala berurutan di sepanjang barisan target dan berkibar.
func _play_curtain(points: Array[Vector3]) -> void:
	var center: Vector3 = _get_center(points)
	var radius: float = _get_spread(points, center) + 0.8
	var count: int = _get_count()
	for index: int in count:
		var ratio: float = index * 2.0 / maxi(1, count - 1) - 1.0
		var place: Vector3 = center + Vector3(sin(ratio * 3.0) * 0.18, 0.0, ratio * radius)
		var height: float = _get_height() * (0.75 + 0.25 * cos(index * 1.7))
		_add_column(place, 0.17 * _get_soft_scale(), height, _color, 0.12, 0.7)
		var flame: Sprite3D = _add_sprite(
			_get_texture(), _accent if index % 2 == 0 else _color, _get_size(), place + Vector3.UP * 0.2)
		_fly(flame, place + Vector3.UP * height, 0.55, 0.0, Tween.EASE_OUT)
		await _wait(0.045)
	for point: Vector3 in points:
		_add_light(point, 4.0)
	await _wait(0.2)


## Dua benda besar menghimpit target dari kiri dan kanan sambil berputar.
func _play_press(points: Array[Vector3]) -> void:
	var center: Vector3 = _get_center(points) + Vector3.UP * 0.6
	var seconds: float = _get_seconds()
	var spin: float = DataManager.read_float(_config, "spins_per_second", 0.0) * TAU * seconds
	for side: float in [-1.0, 1.0]:
		var block: Sprite3D = _add_turned(
			_get_texture(), _color if side < 0.0 else _accent, _get_size(),
			center + Vector3(side * 2.4, 0.0, 0.0), 0.0)
		_electrify(block, seconds)
		var tween: Tween = create_tween()
		tween.tween_method(func(progress: float) -> void:
			block.global_position = center + Vector3(
				side * lerpf(2.4, _get_size() * 0.36, pow(progress, 3.0)), 0.0, 0.0)
			_turn(block, side * spin * progress), 0.0, 1.0, seconds)
		tween.tween_interval(0.12)
		tween.tween_property(block, "modulate:a", 0.0, 0.2)
		tween.tween_callback(block.queue_free)
	if _is_electric:
		_after(seconds * 0.45, _add_lightning.bind(
			center + Vector3.LEFT * 2.0, center + Vector3.RIGHT * 2.0, 0.16))
	await _wait(seconds)
	for index: int in _get_count():
		_add_ring(center - Vector3.UP * 0.6, _accent, 0.2, 1.2 + index * 0.5, 0.35, index * 0.06)
	for point: Vector3 in points:
		_add_sparks(point, _accent, 14, 0.4, 3.0)
		_add_light(point, 5.0)


## Satu sinar masuk ke prisma di depan perapal, lalu keluar sebagai kipas beberapa warna.
func _play_prism(from: Vector3, points: Array[Vector3]) -> void:
	var direction: Vector3 = _get_direction(from, _get_center(points))
	var lens: Vector3 = from + direction * 0.9 + Vector3.UP * 0.45
	var crystal: Sprite3D = _add_sprite(_get_texture(), _accent, 0.6 * _get_soft_scale(), lens)
	_fade_sprite(crystal, _get_seconds() + 0.35)
	_add_beam(from, lens, _get_size(), Color.WHITE, _get_seconds())
	await _wait(0.2)
	var count: int = _get_count()
	for point: Vector3 in points:
		for index: int in count:
			var ratio: float = 0.0 if count == 1 else index * 2.0 / (count - 1) - 1.0
			var tint: Color = Color.from_hsv(fposmod(0.55 + ratio * 0.38, 1.0), 0.55, 1.0)
			_add_beam(
				lens, point + Vector3(0.0, BODY_HEIGHT + ratio * 0.42, ratio * 0.2), _get_size() * 0.6,
				tint, _get_seconds())
			await _wait(0.03)
	await _wait(0.12)


## Awan gelap berkumpul di atas target, lalu petirnya menyambar bergantian.
func _play_thundercloud(points: Array[Vector3]) -> void:
	var center: Vector3 = _get_center(points)
	var radius: float = _get_spread(points, center) + 0.7
	for index: int in 7:
		var place: Vector3 = center + Vector3(
			(index - 3) / 3.0 * radius, _get_height() + (index % 2) * 0.22, -0.2)
		var cloud: Sprite3D = _add_sprite(
			_get_texture(), STORM_CLOUD if index % 2 == 0 else STORM_CLOUD.lightened(0.18),
			CLOUD_WIDTH * _get_soft_scale(), place + Vector3.RIGHT * (0.9 if index % 2 == 0 else -0.9))
		cloud.modulate.a = 0.0
		var tween: Tween = create_tween()
		tween.tween_property(cloud, "modulate:a", 0.95, 0.25)
		tween.parallel().tween_property(cloud, "global_position", place, 0.4)
		tween.tween_interval(_get_count() * 0.1 + 0.15)
		tween.tween_property(cloud, "modulate:a", 0.0, 0.3)
		tween.tween_callback(cloud.queue_free)
	await _wait(0.42)
	for index: int in _get_count():
		var point: Vector3 = points[index % points.size()]
		var sky: Vector3 = point + Vector3(randf_range(-0.5, 0.5), _get_height() - 0.1, 0.0)
		_add_lightning(sky, point + Vector3.UP * 0.1)
		_add_lightning(sky, point + _get_scatter(0.4, 0.3) + Vector3.UP * 0.1)
		_add_ring(point, _accent, 0.2, 0.9, 0.25)
		_add_light(point, 6.0)
		await _wait(0.1)


# --- Penyembuhan ---

## Bulu bercahaya melayang turun sambil berayun.
func _play_heal_feathers(points: Array[Vector3]) -> void:
	var seconds: float = _get_seconds()
	for point: Vector3 in points:
		for index: int in _get_count():
			var top: Vector3 = point + Vector3(randf_range(-0.5, 0.5), _get_height(), randf_range(-0.2, 0.3))
			var feather: Sprite3D = _add_turned(
				_get_texture(), _color if index % 2 == 0 else _accent, _get_size(), top, 0.0)
			var phase: float = randf() * TAU
			feather.modulate.a = 0.0
			var tween: Tween = create_tween()
			tween.tween_interval(index * seconds * 0.4 / _get_count())
			tween.tween_property(feather, "modulate:a", 1.0, 0.05)
			tween.tween_method(func(progress: float) -> void:
				var sway: float = sin(phase + progress * TAU * 1.3)
				feather.global_position = top + Vector3(
					sway * 0.3, -progress * (_get_height() - 0.15), 0.0)
				_turn(feather, sway * 0.6), 0.0, 1.0, seconds * 0.6)
			tween.tween_property(feather, "modulate:a", 0.0, 0.2)
			tween.tween_callback(feather.queue_free)
	await _wait(seconds)


## Kelopak membuka melingkar di belakang target seperti bunga.
func _play_heal_bloom(points: Array[Vector3]) -> void:
	var seconds: float = _get_seconds()
	var count: int = _get_count()
	for point: Vector3 in points:
		var center: Vector3 = point + Vector3.UP * 0.55
		for index: int in count:
			var angle: float = index * TAU / count
			var petal: Sprite3D = _add_turned(
				_get_texture(), Color(_color if index % 2 == 0 else _accent, 0.9), _get_size(), center, -angle)
			petal.render_priority = 1
			var reach: Vector3 = petal.global_basis.y.normalized() * _get_size() * 0.95
			var full: Vector3 = petal.scale
			petal.scale = full * 0.05
			var tween: Tween = create_tween()
			tween.tween_interval(index * 0.03)
			tween.tween_property(petal, "scale", full, seconds * 0.45).set_trans(Tween.TRANS_BACK).set_ease(
				Tween.EASE_OUT)
			tween.parallel().tween_property(petal, "global_position", center + reach, seconds * 0.45)
			tween.tween_interval(seconds * 0.25)
			tween.tween_property(petal, "global_position", center + reach * 1.5 + Vector3.UP * 0.4, 0.3)
			tween.parallel().tween_property(petal, "modulate:a", 0.0, 0.3)
			tween.tween_callback(petal.queue_free)
		_add_ring(point, _accent, 0.2, 0.9, seconds)
	await _wait(seconds)


## Dua untai benda memutari target dari kaki sampai kepala.
func _play_heal_orbit(points: Array[Vector3]) -> void:
	var seconds: float = _get_seconds()
	var count: int = _get_count()
	for point: Vector3 in points:
		for index: int in count:
			var sprite: Sprite3D = _add_sprite(
				_get_texture(), _color if index % 2 == 0 else _accent, _get_size(), point)
			sprite.hide()
			var tween: Tween = create_tween()
			tween.tween_interval(floori(index / 2.0) * seconds * 0.5 / count)
			tween.tween_callback(sprite.show)
			tween.tween_method(func(progress: float) -> void:
				var angle: float = (index % 2) * PI + progress * TAU * 1.5
				sprite.global_position = point + Vector3(
					cos(angle) * 0.5, 0.08 + progress * _get_height(), sin(angle) * 0.4),
				0.0, 1.0, seconds * 0.7)
			tween.tween_property(sprite, "modulate:a", 0.0, 0.15)
			tween.tween_callback(sprite.queue_free)
		_add_ring(point, _color, 0.4, 0.75, seconds)
	await _wait(seconds)


## Gelombang tenang melebar dari perapal; siapa pun yang dilewatinya diangkat butiran cahaya.
func _play_heal_tide(from: Vector3, points: Array[Vector3]) -> void:
	var start: Vector3 = Vector3(from.x, 0.0, from.z)
	var radius: float = 1.0
	for point: Vector3 in points:
		radius = maxf(radius, start.distance_to(point) + 0.6)
	var seconds: float = _get_seconds()
	for index: int in _get_count():
		_add_ring(start, _color if index % 2 == 0 else _accent, 0.2, radius, seconds, index * 0.13)
	for point: Vector3 in points:
		_after(seconds * 0.6 * start.distance_to(point) / radius, func() -> void:
			for index: int in 7:
				var bead: Sprite3D = _add_sprite(
					_get_texture(), _accent if index % 2 == 0 else _color, _get_size() * randf_range(0.6, 1.1),
					point + _get_scatter(0.45, 0.3) + Vector3.UP * 0.1)
				_fly(bead, bead.global_position + Vector3.UP * _get_height(), 0.6, index * 0.03, Tween.EASE_OUT))
	await _wait(seconds)


## Benang cahaya naik dari perapal, lalu bercabang ke dada setiap teman.
func _play_heal_link(from: Vector3, points: Array[Vector3]) -> void:
	var seconds: float = _get_seconds()
	var knot: Vector3 = _get_center(points) + Vector3.UP * _get_height()
	var core: Sprite3D = _add_sprite(_get_texture(), _accent, _get_size(), knot)
	core.scale = Vector3.ONE * 0.1
	create_tween().tween_property(core, "scale", Vector3.ONE, 0.3).set_trans(Tween.TRANS_BACK).set_ease(
		Tween.EASE_OUT)
	_fade_sprite(core, seconds + 0.35)
	_add_beam(from, knot, 0.035, _color, seconds)
	await _wait(0.25)
	for point: Vector3 in points:
		_add_beam(knot, point + Vector3.UP * BODY_HEIGHT, 0.045, _color, seconds)
		for index: int in _get_count():
			var mote: Sprite3D = _add_sprite(_get_texture(), _accent, _get_size() * 0.45, knot)
			_fly(mote, point + Vector3.UP * BODY_HEIGHT, 0.35, index * 0.1, Tween.EASE_IN)
		_add_ring(point, _accent, 0.2, 0.7, seconds)
	await _wait(seconds)


## Lingkaran turun dari atas kepala sampai ke kaki, membasuh badan target.
func _play_heal_halo(points: Array[Vector3]) -> void:
	var seconds: float = _get_seconds()
	for point: Vector3 in points:
		var emblem: Sprite3D = _add_sprite(
			_get_texture(), _accent, _get_size(), point + Vector3.UP * (_get_height() + 0.2))
		_fade_sprite(emblem, seconds)
		for index: int in _get_count():
			var halo: Sprite3D = _add_ground_circle(
				point + Vector3.UP * _get_height(), _color if index % 2 == 0 else _accent, 0.55)
			halo.modulate.a = 0.0
			var tween: Tween = create_tween()
			tween.tween_interval(index * 0.14)
			tween.tween_property(halo, "modulate:a", 1.0, 0.08)
			tween.tween_property(halo, "global_position", point + Vector3.UP * 0.08, seconds * 0.6).set_trans(
				Tween.TRANS_SINE)
			tween.tween_property(halo, "scale", Vector3.ONE * 1.1, 0.25)
			tween.parallel().tween_property(halo, "modulate:a", 0.0, 0.25)
			tween.tween_callback(halo.queue_free)
	await _wait(seconds)


## Sepasang sayap terbentang di punggung target.
func _play_heal_wings(points: Array[Vector3]) -> void:
	var seconds: float = _get_seconds()
	for point: Vector3 in points:
		for side: float in [-1.0, 1.0]:
			var wing: Sprite3D = _add_sprite(
				_get_texture(), _color, _get_size(),
				point + Vector3(side * _get_size() * 0.46, 0.65, -0.1))
			wing.flip_h = side < 0.0
			wing.render_priority = 1
			wing.scale = Vector3(0.05, 0.6, 1.0)
			var tween: Tween = create_tween()
			tween.tween_property(wing, "scale", Vector3.ONE, seconds * 0.4).set_trans(
				Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
			for flap: int in 2:
				tween.tween_property(wing, "scale:y", 0.75, seconds * 0.1)
				tween.tween_property(wing, "scale:y", 1.0, seconds * 0.1)
			tween.tween_property(wing, "modulate:a", 0.0, 0.3)
			tween.tween_callback(wing.queue_free)
		_add_column(point, 0.3, _get_height(), Color(_accent, 0.4), seconds * 0.6, 0.5)
		_add_sparks(point, _accent, 8 * _get_count(), 0.5, 1.4)
	await _wait(seconds)


## Genangan jernih menyala di kaki target, dan gelembungnya naik.
func _play_heal_pool(points: Array[Vector3]) -> void:
	var seconds: float = _get_seconds()
	for point: Vector3 in points:
		var pool: Sprite3D = _add_ground_circle(point + Vector3.UP * GROUND_HEIGHT, _color, 0.1, ORB_TEXTURE)
		pool.modulate.a = 0.6
		var tween: Tween = create_tween()
		tween.tween_property(pool, "scale", Vector3.ONE * 0.95, seconds * 0.4).set_trans(
			Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		tween.tween_interval(seconds * 0.4)
		tween.tween_property(pool, "modulate:a", 0.0, 0.3)
		tween.tween_callback(pool.queue_free)
		for index: int in _get_count():
			var start: Vector3 = point + _get_scatter(0.5, 0.35) + Vector3.UP * 0.05
			var bubble: Sprite3D = _add_sprite(
				_get_texture(), _accent if index % 2 == 0 else _color, _get_size() * randf_range(0.5, 1.1), start)
			_fly(
				bubble, start + Vector3(randf_range(-0.15, 0.15), _get_height(), 0.0), seconds * 0.6,
				seconds * 0.35 * index / _get_count(), Tween.EASE_OUT)
		_add_ring(point, _accent, 0.2, 0.9, 0.5, seconds * 0.4)
	await _wait(seconds)


## Lentera kecil naik pelan dari sekeliling target.
func _play_heal_lantern(points: Array[Vector3]) -> void:
	var seconds: float = _get_seconds()
	var count: int = _get_count()
	for point: Vector3 in points:
		for index: int in count:
			var angle: float = index * TAU / count
			var start: Vector3 = point + Vector3(cos(angle) * 0.62, 0.1, sin(angle) * 0.4)
			var lantern: Sprite3D = _add_sprite(
				_get_texture(), _color if index % 2 == 0 else _accent, _get_size(), start)
			lantern.modulate.a = 0.0
			var tween: Tween = create_tween()
			tween.tween_interval(index * 0.05)
			tween.tween_property(lantern, "modulate:a", 1.0, 0.1)
			tween.tween_property(
				lantern, "global_position", start + Vector3.UP * _get_height(), seconds).set_trans(
				Tween.TRANS_SINE)
			tween.tween_property(lantern, "modulate:a", 0.0, 0.25)
			tween.tween_callback(lantern.queue_free)
		_add_light(point, 3.0)
	await _wait(seconds)


## Burung api bangkit dari tengah party, mengitari semuanya, lalu terbang ke atas.
func _play_heal_phoenix(points: Array[Vector3]) -> void:
	var center: Vector3 = _get_center(points)
	var radius: float = _get_spread(points, center) * 0.7 + 0.5
	var seconds: float = _get_seconds()
	var bird: Sprite3D = _add_sprite(_get_texture(), _color, _get_size(), center)
	bird.render_priority = 3
	_leave_trail(bird, _accent, seconds * 1.2)
	var tween: Tween = create_tween()
	tween.tween_method(func(progress: float) -> void:
		var angle: float = progress * TAU * 1.5 + PI * 0.5
		var reach: float = radius * sin(progress * PI)
		bird.global_position = center + Vector3(
			cos(angle) * reach, 0.4 + progress * _get_height(), sin(angle) * reach * 0.6)
		bird.flip_h = -sin(angle) < 0.0, 0.0, 1.0, seconds)
	tween.tween_property(bird, "scale", Vector3.ONE * 1.7, 0.4)
	tween.parallel().tween_property(bird, "modulate:a", 0.0, 0.4)
	tween.tween_callback(bird.queue_free)
	for index: int in _get_count():
		_add_ring(center, _accent if index % 2 == 0 else _color, 0.3, radius * 1.6, 0.5, index * seconds * 0.22)
	await _wait(seconds * 0.8)
	for point: Vector3 in points:
		_add_column(point, 0.26, 1.7, _color, 0.15, 0.5)
		_add_sparks(point, _accent, 10, 0.35, 2.0)
	await _wait(seconds * 0.2)
