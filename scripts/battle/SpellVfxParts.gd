class_name SpellVfxParts
extends Node3D
## Potongan yang disusun menjadi animasi sihir: sprite, lingkaran, tiang, sinar, petir, dan percikan,
## beserta angka sihir yang sedang dimainkan. Dipakai SpellVfxMoves dan SpellVfx.

const ORB_TEXTURE: Texture2D = preload("res://assets/textures/fx_orb.png")
const CIRCLE_TEXTURE: Texture2D = preload("res://assets/textures/fx_circle.png")
const SPARK_TEXTURE: Texture2D = preload("res://assets/textures/fx_spark.png")
const FLARE_TEXTURE: Texture2D = preload("res://assets/textures/fx_spell_star.png")

const BODY_HEIGHT: float = 0.5
## Lingkaran di tanah sedikit terangkat agar tidak berkedip dengan lantai.
const GROUND_HEIGHT: float = 0.05
## Aura dan ledakan tumbuh lebih pelan daripada efek utamanya, supaya layar tetap terbaca.
const SOFT_SCALE_FACTOR: float = 0.4
const STAGGER_SECONDS: float = 0.07
const FADE_SECONDS: float = 0.28
const TRAIL_SECONDS: float = 0.05
## Petir: lebar cahayanya dari `size`, bagian intinya, seberapa jauh ia berbelok, panjang ruas terpendek,
## banyaknya sambaran beruntun, dan cabangnya.
const BOLT_GLOW: float = 4.0
const BOLT_CORE: float = 0.2
const BOLT_JAG: float = 0.13
const BOLT_STEP: float = 0.22
const BOLT_STRIKES: int = 3
const BOLT_FLICKER_SECONDS: float = 0.08
const BOLT_BRANCHES: int = 4
const SKY_HEIGHT: float = 4.5
## Percikan listrik kecil di sekitar benda atau badan.
const ARC_SECONDS: float = 0.07
const ARC_WIDTH: float = 0.07
const SHOCK_RAYS: int = 6
## Tiap ombak terdiri dari sekian ruas.
const WAVE_SEGMENTS: int = 14

## Gradasi tiang cahaya, dibuat sekali untuk semua sihir.
static var _column_gradient: GradientTexture2D = null

var _config: Dictionary = {}
var _vfx_type: String = ""
var _color: Color = Color.WHITE
## Warna kedua, milik tiap sihir.
var _accent: Color = Color.WHITE
var _scale: float = 1.0
var _is_heal: bool = false
## Sihir petir (`electric` di datanya): bendanya berpercik listrik dan targetnya tersetrum.
var _is_electric: bool = false


# --- Potongan efek ---

func _add_sprite(
		texture: Texture2D, color: Color, width: float, world_position: Vector3) -> Sprite3D:
	var sprite: Sprite3D = Sprite3D.new()
	sprite.texture = texture
	sprite.pixel_size = width / texture.get_width()
	sprite.modulate = color
	sprite.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	sprite.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	sprite.no_depth_test = true
	sprite.render_priority = 2
	add_child(sprite)
	sprite.global_position = world_position
	return sprite


## Sprite menghadap kamera yang bisa diputar (`angle` radian, positif = berlawanan arah jarum jam).
func _add_turned(
		texture: Texture2D, color: Color, width: float, world_position: Vector3,
		angle: float) -> Sprite3D:
	var sprite: Sprite3D = _add_sprite(texture, color, width, world_position)
	# Billboard membuang putaran, jadi arahnya diatur sendiri.
	sprite.billboard = BaseMaterial3D.BILLBOARD_DISABLED
	_turn(sprite, angle)
	return sprite


func _turn(sprite: Sprite3D, angle: float) -> void:
	var size: Vector3 = sprite.scale
	sprite.global_basis = _get_view() * Basis(Vector3.BACK, angle) * Basis.from_scale(size)


## Kilau bintang yang membesar lalu padam.
func _add_flare(world_position: Vector3, width: float = 0.8, seconds: float = 0.3) -> void:
	var flare: Sprite3D = _add_sprite(FLARE_TEXTURE, _accent, width, world_position)
	flare.scale = Vector3.ONE * 0.1
	create_tween().tween_property(flare, "scale", Vector3.ONE, 0.12).set_trans(
		Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	_fade_sprite(flare, maxf(0.12, seconds))


func _fade_sprite(sprite: Sprite3D, delay: float) -> void:
	var tween: Tween = create_tween()
	tween.tween_interval(delay)
	tween.tween_property(sprite, "modulate:a", 0.0, 0.2)
	tween.tween_callback(sprite.queue_free)


## Menerbangkan `sprite` ke `to` lalu menghapusnya; `arc` = tinggi lengkungnya di tengah jalan.
func _fly(
		sprite: Sprite3D, to: Vector3, seconds: float, delay: float, easing: Tween.EaseType,
		arc: float = 0.0) -> void:
	var from: Vector3 = sprite.global_position
	var tween: Tween = create_tween()
	if delay > 0.0:
		sprite.hide()
		tween.tween_interval(delay)
		tween.tween_callback(sprite.show)
	tween.tween_method(func(progress: float) -> void:
		sprite.global_position = from.lerp(to, progress) + Vector3.UP * sin(progress * PI) * arc,
		0.0, 1.0, seconds).set_trans(Tween.TRANS_QUAD).set_ease(easing)
	tween.tween_property(sprite, "modulate:a", 0.0, 0.08)
	tween.tween_callback(sprite.queue_free)


## Meninggalkan jejak bola redup di belakang `sprite` selama `seconds`.
func _leave_trail(sprite: Sprite3D, color: Color, seconds: float) -> void:
	var width: float = sprite.pixel_size * sprite.texture.get_width() * 0.5
	for step: int in ceili(seconds / TRAIL_SECONDS):
		await _wait(TRAIL_SECONDS)
		if not is_instance_valid(sprite) or sprite.is_queued_for_deletion():
			return
		if sprite.visible:
			var ghost: Sprite3D = _add_sprite(
				ORB_TEXTURE, Color(color, 0.6), width, sprite.global_position)
			ghost.render_priority = 1
			create_tween().tween_property(ghost, "scale", Vector3.ONE * 0.2, 0.3)
			_fade_sprite(ghost, 0.12)


## Bekas hantaman: lingkaran, kubah kecil, percikan, dan cahaya.
func _add_crater(base: Vector3, radius: float) -> void:
	_add_ring(base, _accent, 0.2, radius * 1.8, 0.4)
	_add_dome(base, radius, _color, 0.3)
	_add_sparks(base, _accent, 10, radius * 0.5, 2.8)
	_add_light(base, 5.0)


## Gambar rata di tanah, berjari-jari `radius`.
func _add_ground_circle(
		world_position: Vector3, color: Color, radius: float,
		texture: Texture2D = CIRCLE_TEXTURE) -> Sprite3D:
	var circle: Sprite3D = Sprite3D.new()
	circle.texture = texture
	circle.pixel_size = 2.0 / texture.get_width()
	circle.modulate = color
	circle.axis = Vector3.AXIS_Y
	circle.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	add_child(circle)
	circle.global_position = world_position
	circle.scale = Vector3.ONE * radius
	return circle


## Lingkaran di tanah yang berubah dari jari-jari `from_radius` ke `to_radius` sambil memudar.
func _add_ring(
		world_position: Vector3, color: Color, from_radius: float, to_radius: float,
		seconds: float, delay: float = 0.0) -> void:
	var ring: Sprite3D = _add_ground_circle(
		world_position + Vector3.UP * GROUND_HEIGHT, Color(color, 0.0), from_radius)
	var tween: Tween = create_tween()
	if delay > 0.0:
		tween.tween_interval(delay)
	tween.tween_property(ring, "modulate:a", 0.9, 0.05)
	tween.tween_property(ring, "scale", Vector3.ONE * to_radius, seconds).set_trans(
		Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tween.parallel().tween_property(ring, "modulate:a", 0.0, seconds).set_trans(
		Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	tween.tween_callback(ring.queue_free)


## Tiang cahaya yang tumbuh dari tanah lalu memudar; `is_solid` = duri runcing yang tidak bercahaya.
func _add_column(
		base: Vector3, radius: float, height: float, color: Color, grow_seconds: float,
		hold_seconds: float, is_solid: bool = false) -> void:
	var mesh: CylinderMesh = CylinderMesh.new()
	mesh.bottom_radius = radius
	mesh.top_radius = 0.0 if is_solid else radius * 0.75
	mesh.height = height
	mesh.radial_segments = 5 if is_solid else 12
	mesh.rings = 1
	mesh.cap_top = false
	mesh.cap_bottom = false
	var column: MeshInstance3D = _add_mesh(mesh, color, is_solid)
	if not is_solid:
		(column.material_override as StandardMaterial3D).albedo_texture = _get_column_gradient()
	column.global_position = base
	column.scale.y = 0.01
	var tween: Tween = create_tween()
	tween.tween_method(func(progress: float) -> void:
		column.scale.y = progress
		column.global_position.y = base.y + height * progress * 0.5,
		0.01, 1.0, grow_seconds).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tween.tween_interval(hold_seconds * 0.4)
	_fade_mesh(tween, column, hold_seconds * 0.6)


## Satu dinding ombak melengkung: samar di tanah dan terang di puncaknya, sambil bergerak maju.
func _add_wave_crest(
		from: Vector3, to: Vector3, half_width: float, height: float, seconds: float,
		delay: float) -> void:
	var tool: SurfaceTool = SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLE_STRIP)
	for index: int in WAVE_SEGMENTS + 1:
		var ratio: float = index * 2.0 / WAVE_SEGMENTS - 1.0
		# -Z = arah maju. Tengahnya paling depan dan paling tinggi.
		var foot: Vector3 = Vector3(ratio * half_width, 0.0, ratio * ratio * half_width * 0.45)
		var top: float = height * (1.0 - ratio * ratio * 0.75) * randf_range(0.75, 1.15)
		tool.set_color(Color(_color, 0.25))
		tool.add_vertex(foot)
		tool.set_color(_color.lerp(_accent, 0.5))
		tool.add_vertex(foot + Vector3(0.0, top, -top * 0.35))
	var crest: MeshInstance3D = _add_mesh(tool.commit(), Color.WHITE)
	var material: StandardMaterial3D = crest.material_override
	material.vertex_color_use_as_albedo = true
	crest.look_at_from_position(from, to)
	crest.scale = Vector3(0.35, 0.3, 1.0)
	crest.hide()
	var tween: Tween = create_tween()
	tween.tween_interval(delay)
	tween.tween_callback(crest.show)
	tween.tween_property(crest, "global_position", to, seconds).set_trans(
		Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	tween.parallel().tween_property(crest, "scale", Vector3.ONE, seconds * 0.7)
	_fade_mesh(tween, crest, FADE_SECONDS)


func _add_dome(center: Vector3, radius: float, color: Color, seconds: float) -> void:
	var mesh: SphereMesh = SphereMesh.new()
	mesh.radius = radius
	mesh.height = radius
	mesh.is_hemisphere = true
	mesh.radial_segments = 24
	mesh.rings = 8
	var dome: MeshInstance3D = _add_mesh(mesh, Color(color, 0.32))
	dome.global_position = center
	dome.scale = Vector3.ONE * 0.05
	var tween: Tween = create_tween()
	tween.tween_property(dome, "scale", Vector3.ONE, seconds * 0.5).set_trans(
		Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	_fade_mesh(tween, dome, seconds * 0.5)


## Sinar yang menjulur dari `from` ke `to`, lalu memudar.
func _add_beam(from: Vector3, to: Vector3, radius: float, color: Color, seconds: float) -> void:
	var beam: MeshInstance3D = _add_segment(from, to, radius, color)
	var full: Basis = beam.global_basis
	var tween: Tween = create_tween()
	tween.tween_method(func(progress: float) -> void:
		beam.global_transform = Transform3D(
			full * Basis.from_scale(Vector3(1.0, progress, 1.0)), from.lerp(to, progress * 0.5)),
		0.01, 1.0, seconds * 0.5).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tween.tween_interval(seconds * 0.5)
	_fade_mesh(tween, beam, FADE_SECONDS)


## Petir dari `from` ke `to`: menyambar beberapa kali dengan bentuk baru, seperti kilat sungguhan.
func _add_lightning(from: Vector3, to: Vector3, width: float = _get_size() * BOLT_GLOW) -> void:
	for strike: int in BOLT_STRIKES:
		var is_last: bool = strike == BOLT_STRIKES - 1
		_after(strike * BOLT_FLICKER_SECONDS, _add_strike.bind(
			from, to, width * (1.0 if is_last else 0.75), 0.05, FADE_SECONDS if is_last else 0.04, true))


## Satu bentuk petir yang bertahan `hold_seconds` lalu padam selama `fade_seconds`.
func _add_strike(
		from: Vector3, to: Vector3, width: float, hold_seconds: float, fade_seconds: float,
		has_branches: bool) -> void:
	var tool: SurfaceTool = SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	var path: PackedVector3Array = _get_jagged_path(from, to)
	_draw_bolt(tool, path, width)
	if has_branches:
		for index: int in BOLT_BRANCHES:
			var at: int = randi_range(1, maxi(1, path.size() * 2 / 3))
			var along: Vector3 = (to - path[at]) * randf_range(0.3, 0.55)
			var tip: Vector3 = path[at] + along.rotated(
				_get_view().z, randf_range(0.45, 0.95) * (1.0 if index % 2 == 0 else -1.0))
			_draw_bolt(tool, _get_jagged_path(path[at], tip), width * 0.5)
	var bolt: MeshInstance3D = _add_mesh(tool.commit(), Color.WHITE)
	var material: StandardMaterial3D = bolt.material_override
	material.vertex_color_use_as_albedo = true
	material.albedo_color = Color.WHITE
	# Sedikit ke arah kamera supaya tidak tertanam di badan target.
	bolt.global_position = _get_view().z * 0.25
	var tween: Tween = create_tween()
	tween.tween_interval(hold_seconds)
	_fade_mesh(tween, bolt, fade_seconds)


## Garis lurus yang berulang kali dipatahkan di tengahnya, sejajar layar.
func _get_jagged_path(from: Vector3, to: Vector3) -> PackedVector3Array:
	var path: PackedVector3Array = [from, to]
	var length: float = from.distance_to(to)
	var side: Vector3 = (to - from).cross(_get_view().z).normalized()
	var offset: float = length * BOLT_JAG
	while length > BOLT_STEP:
		var finer: PackedVector3Array = [path[0]]
		for index: int in path.size() - 1:
			finer.append(path[index].lerp(path[index + 1], randf_range(0.4, 0.6)) + (
				side * offset * randf_range(0.35, 1.0) * (1.0 if randf() < 0.5 else -1.0)))
			finer.append(path[index + 1])
		path = finer
		offset *= 0.6
		length *= 0.5
	return path


## Pita selebar `width` ke tiap sisi: cahaya berwarna yang memudar ke tepi dan inti putih yang meruncing.
func _draw_bolt(tool: SurfaceTool, path: PackedVector3Array, width: float) -> void:
	var view: Vector3 = _get_view().z
	var glow: Color = _accent if _accent.s > 0.2 else _color
	var sides: PackedVector3Array = []
	for index: int in path.size():
		var along: Vector3 = path[mini(index + 1, path.size() - 1)] - path[maxi(index - 1, 0)]
		sides.append(along.cross(view).normalized() * lerpf(1.0, 0.45, float(index) / path.size()))
	for index: int in path.size() - 1:
		for edge: float in [-1.0, 1.0]:
			for layer: int in 2:
				var reach: float = width * edge * (1.0 if layer == 0 else BOLT_CORE)
				var inner: Color = Color(glow, 0.6) if layer == 0 else Color.WHITE
				var outer: Color = Color(glow, 0.0) if layer == 0 else Color.WHITE
				var corners: Array[Vector3] = [
					path[index], path[index + 1],
					path[index] + sides[index] * reach, path[index + 1] + sides[index + 1] * reach]
				for corner: int in [0, 1, 2, 2, 1, 3]:
					tool.set_color(inner if corner < 2 else outer)
					tool.add_vertex(corners[corner])


## Percikan listrik kecil yang melompat-lompat di sekitar `center` selama `seconds`. Bila `followed`
## diisi (ID sprite), titiknya mengikuti sprite itu dan berhenti saat ia hilang.
func _crackle(center: Vector3, radius: float, seconds: float, followed: int = 0) -> void:
	for step: int in ceili(seconds / ARC_SECONDS):
		if followed != 0:
			var sprite: Sprite3D = instance_from_id(followed) as Sprite3D
			if sprite == null or sprite.is_queued_for_deletion():
				return
			center = sprite.global_position
		var view: Basis = _get_view()
		for index: int in 2:
			var angle: float = randf() * TAU
			var start: Vector3 = Vector3(cos(angle), sin(angle), 0.0) * radius
			var end: Vector3 = start.rotated(Vector3.BACK, randf_range(0.7, 1.9)) * randf_range(0.6, 1.2)
			_add_strike(
				center + view * start, center + view * end, ARC_WIDTH, 0.03, 0.08, false)
		await _wait(ARC_SECONDS)


## Percikan listrik yang mengikuti `sprite` sampai ia hilang; hanya untuk sihir petir.
func _electrify(sprite: Sprite3D, seconds: float) -> void:
	if not _is_electric:
		return
	_crackle(
		sprite.global_position, sprite.pixel_size * sprite.texture.get_width() * 0.45, seconds,
		sprite.get_instance_id())


## Sambaran dari langit ke kaki target.
func _add_sky_strike(point: Vector3, width: float) -> void:
	_add_lightning(
		point + Vector3(randf_range(-0.6, 0.6), SKY_HEIGHT, 0.0), point + Vector3.UP * 0.05, width)
	_add_light(point, 7.0)


## Listrik menjalar di tanah dan di badan target sesudah sihir petir mengenainya.
func _add_shock(point: Vector3) -> void:
	var reach: float = 0.9 * _get_soft_scale()
	for index: int in SHOCK_RAYS:
		var angle: float = index * TAU / SHOCK_RAYS + randf_range(-0.3, 0.3)
		var tip: Vector3 = point + Vector3(cos(angle), 0.05, sin(angle)) * reach
		_add_lightning(point + Vector3.UP * GROUND_HEIGHT, tip, ARC_WIDTH * 1.3)
	_crackle(point + Vector3.UP * BODY_HEIGHT, 0.45, 0.6)


func _add_segment(from: Vector3, to: Vector3, radius: float, color: Color) -> MeshInstance3D:
	var mesh: CylinderMesh = CylinderMesh.new()
	mesh.top_radius = radius
	mesh.bottom_radius = radius
	mesh.height = maxf(0.01, from.distance_to(to))
	mesh.radial_segments = 6
	mesh.rings = 1
	var segment: MeshInstance3D = _add_mesh(mesh, color)
	_stretch(segment, from, to)
	return segment


## Membentangkan silinder `segment` dari `from` sampai `to`.
func _stretch(segment: MeshInstance3D, from: Vector3, to: Vector3) -> void:
	# Silinder memanjang di sumbu Y, jadi sumbu Y-nya diarahkan sepanjang sinar.
	var along: Vector3 = from.direction_to(to)
	if along.is_zero_approx():
		along = Vector3.UP
	var side: Vector3 = along.cross(
		Vector3.UP if absf(along.y) < 0.9 else Vector3.RIGHT).normalized()
	var length: float = maxf(0.01, from.distance_to(to)) / (segment.mesh as CylinderMesh).height
	segment.global_transform = Transform3D(
		Basis(side, along * length, side.cross(along)), from.lerp(to, 0.5))


## Ruas yang langsung tampil penuh, bertahan `seconds`, lalu memudar.
func _add_segment_for(
		from: Vector3, to: Vector3, radius: float, color: Color, seconds: float) -> void:
	var segment: MeshInstance3D = _add_segment(from, to, radius, color)
	var tween: Tween = create_tween()
	tween.tween_interval(seconds)
	_fade_mesh(tween, segment, FADE_SECONDS)


func _add_mesh(mesh: Mesh, color: Color, is_solid: bool = false) -> MeshInstance3D:
	var material: StandardMaterial3D = StandardMaterial3D.new()
	material.albedo_color = color
	material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	material.disable_fog = true
	if not is_solid:
		material.albedo_color.a *= 0.75
		material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		material.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
		material.cull_mode = BaseMaterial3D.CULL_DISABLED
	var instance: MeshInstance3D = MeshInstance3D.new()
	instance.mesh = mesh
	instance.material_override = material
	instance.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(instance)
	return instance


## Memudarkan `instance` di ujung `tween`, lalu menghapusnya.
func _fade_mesh(tween: Tween, instance: MeshInstance3D, seconds: float) -> void:
	tween.tween_property(instance.material_override, "albedo_color:a", 0.0, seconds)
	tween.tween_callback(instance.queue_free)


func _add_sparks(
		base: Vector3, color: Color, amount: int, radius: float, speed: float) -> void:
	for index: int in amount:
		var start: Vector3 = base + Vector3(
			randf_range(-radius, radius), randf_range(0.05, 0.3), randf_range(-radius, radius))
		var spark: Sprite3D = _add_sprite(SPARK_TEXTURE, color, randf_range(0.08, 0.18), start)
		var seconds: float = randf_range(0.35, 0.7)
		var tween: Tween = create_tween()
		tween.tween_property(
			spark, "global_position",
			start + Vector3(randf_range(-0.3, 0.3), speed * seconds, randf_range(-0.3, 0.3)),
			seconds).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		tween.parallel().tween_property(spark, "modulate:a", 0.0, seconds)
		tween.tween_callback(spark.queue_free)


func _add_light(base: Vector3, energy: float) -> void:
	var light: OmniLight3D = OmniLight3D.new()
	light.light_color = _color
	light.light_energy = energy
	light.omni_range = 3.0 * _get_soft_scale()
	add_child(light)
	light.global_position = base + Vector3(0.0, 0.7, 0.3)
	var tween: Tween = create_tween()
	tween.tween_property(light, "light_energy", 0.0, 0.45)
	tween.tween_callback(light.queue_free)


# --- Bantuan ---

func _get_texture() -> Texture2D:
	var texture: Texture2D = TextureFallback.load_texture(
		DataManager.read_string(_config, "texture", ""))
	return ORB_TEXTURE if texture == null else texture


## Terang di tanah dan menghilang di puncak. Sisi silinder memakai paruh atas UV-nya.
static func _get_column_gradient() -> GradientTexture2D:
	if _column_gradient == null:
		var gradient: Gradient = Gradient.new()
		gradient.set_color(0, Color(1.0, 1.0, 1.0, 0.0))
		gradient.set_color(1, Color.WHITE)
		_column_gradient = GradientTexture2D.new()
		_column_gradient.gradient = gradient
		_column_gradient.fill_to = Vector2(0.0, 0.5)
	return _column_gradient


func _get_size() -> float:
	return DataManager.read_float(_config, "size", 0.3) * _scale


func _get_height() -> float:
	return DataManager.read_float(_config, "height", 1.0) * _get_soft_scale()


func _get_seconds() -> float:
	return DataManager.read_float(_config, "seconds", 0.5)


func _get_count() -> int:
	return maxi(1, DataManager.read_int(_config, "count", 1))


func _get_soft_scale() -> float:
	return 1.0 + (_scale - 1.0) * SOFT_SCALE_FACTOR


func _get_center(points: Array[Vector3]) -> Vector3:
	var center: Vector3 = Vector3.ZERO
	for point: Vector3 in points:
		center += point / points.size()
	return center


## Jarak target terjauh dari `center`.
func _get_spread(points: Array[Vector3], center: Vector3) -> float:
	var spread: float = 0.0
	for point: Vector3 in points:
		spread = maxf(spread, center.distance_to(point))
	return spread


func _wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout


func _after(delay: float, action: Callable) -> void:
	create_tween().tween_callback(action).set_delay(maxf(0.001, delay))


## Titik yang diserang: tiap target, atau hanya tengahnya bila sihirnya `centered`.
func _get_spots(points: Array[Vector3]) -> Array[Vector3]:
	if not DataManager.read_bool(_config, "centered", false):
		return points
	var spots: Array[Vector3] = [_get_center(points)]
	return spots


func _get_scatter(reach_x: float, reach_z: float) -> Vector3:
	return Vector3(randf_range(-reach_x, reach_x), 0.0, randf_range(-reach_z, reach_z))


## Arah mendatar dari `from` ke `to`.
func _get_direction(from: Vector3, to: Vector3) -> Vector3:
	var along: Vector3 = Vector3(to.x - from.x, 0.0, to.z - from.z)
	return Vector3.LEFT if along.is_zero_approx() else along.normalized()


## Titik di sepanjang `path`; tiap ruas ditempuh sama lama.
func _sample(path: Array[Vector3], progress: float) -> Vector3:
	var place: float = clampf(progress, 0.0, 1.0) * (path.size() - 1)
	var index: int = mini(floori(place), path.size() - 2)
	return path[index].lerp(path[index + 1], place - index)


func _get_view() -> Basis:
	var camera: Camera3D = get_viewport().get_camera_3d()
	return Basis.IDENTITY if camera == null else camera.global_basis.orthonormalized()


## Sudut di layar untuk gambar yang menghadap kanan.
func _get_screen_angle(from: Vector3, to: Vector3) -> float:
	var along: Vector3 = to - from
	var view: Basis = _get_view()
	return atan2(along.dot(view.y), along.dot(view.x))


func _is_leftward(from: Vector3, to: Vector3) -> bool:
	return (to - from).dot(_get_view().x) < 0.0
