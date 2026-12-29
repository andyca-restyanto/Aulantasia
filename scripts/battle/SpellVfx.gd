class_name SpellVfx
extends Node3D
## Animasi satu sihir Rune: lingkaran dan bola tenaga saat merapal, efek menuju target, lalu
## ledakan di tiap target. Dibuat BattleUnit untuk setiap sihir dan menghapus dirinya sendiri.
##
## `vfx_type` spell (`runes.json`) menentukan bentuknya. Angkanya dari `spell_vfx` di
## `battle_effects.json`, yang bisa diganti per sihir lewat `spell_anims` (kuncinya `anim_id`).
## Semua ukuran dikali `vfx_scale`, jadi sihir berlevel tinggi tampil lebih besar.

const PROJECTILE_SCENE: PackedScene = preload("res://scenes/battle/effects/WeaponProjectile.tscn")
const AURA_SCENE: PackedScene = preload("res://scenes/battle/effects/AuraEffect.tscn")
const BURST_SCENE: PackedScene = preload("res://scenes/battle/effects/BurstEffect.tscn")
const ORB_TEXTURE: Texture2D = preload("res://assets/textures/fx_orb.png")
const CIRCLE_TEXTURE: Texture2D = preload("res://assets/textures/fx_circle.png")
const SPARK_TEXTURE: Texture2D = preload("res://assets/textures/fx_spark.png")

const CAST_SOUND: String = "sfx_cast"
const IMPACT_SOUND: String = "sfx_impact"
const HEAL_SOUND: String = "sfx_heal"

const BODY_HEIGHT: float = 0.5
## Lingkaran di tanah sedikit terangkat agar tidak berkedip dengan lantai.
const GROUND_HEIGHT: float = 0.05
const LINGER_SECONDS: float = 1.2
## Aura dan ledakan tumbuh lebih pelan daripada efek utamanya, supaya layar tetap terbaca.
const SOFT_SCALE_FACTOR: float = 0.4
const STAGGER_SECONDS: float = 0.07
const FADE_SECONDS: float = 0.28
const SLASH_FRAMES: int = 4
const BOLT_SEGMENTS: int = 6
## Tiap ombak terdiri dari sekian ruas, dan beberapa ombak menyusul yang pertama.
const WAVE_SEGMENTS: int = 14
const WAVE_LAYERS: int = 3
const WAVE_STEP_SECONDS: float = 0.05

## Gradasi tiang cahaya, dibuat sekali untuk semua sihir.
static var _column_gradient: GradientTexture2D = null

var _config: Dictionary = {}
var _vfx_type: String = ""
var _color: Color = Color.WHITE
## Warna kedua, milik tiap sihir.
var _accent: Color = Color.WHITE
var _scale: float = 1.0
var _is_heal: bool = false


static func create(parent: Node, spell: Dictionary, color: Color) -> SpellVfx:
	var vfx: SpellVfx = SpellVfx.new()
	vfx._read_spell(spell, color)
	parent.add_child(vfx)
	# Semua efeknya memakai posisi dunia.
	vfx.top_level = true
	vfx.global_transform = Transform3D.IDENTITY
	return vfx


## Data `cast_styles` milik sebuah spell.
static func get_cast_style(spell: Dictionary) -> Dictionary:
	return DataManager.read_dict(
		DataManager.get_entry("battle_effects", "cast_styles"),
		DataManager.read_string(spell, "cast_style", ""))


## Lingkaran di kaki perapal dan bola tenaga yang membesar selama `seconds`.
func play_cast(caster_position: Vector3, style: Dictionary, seconds: float) -> void:
	AudioManager.play_sfx(CAST_SOUND)
	var aura: BattleEffect = BattleEffect.spawn(AURA_SCENE, self, caster_position, _color)
	aura.scale = Vector3.ONE * _get_soft_scale()
	for index: int in range(1, DataManager.read_int(style, "rings", 1)):
		_add_ring(
			caster_position, _accent, 0.4, (1.0 + index * 0.5) * _get_soft_scale(), seconds * 0.7,
			index * seconds * 0.15)
	var charge: Sprite3D = _add_sprite(
		ORB_TEXTURE, _accent, DataManager.read_float(style, "charge_size", 0.3) * _scale,
		caster_position + Vector3.UP * DataManager.read_float(style, "charge_height", BODY_HEIGHT))
	charge.scale = Vector3.ONE * 0.1
	var tween: Tween = create_tween()
	tween.tween_property(charge, "scale", Vector3.ONE, seconds).set_trans(
		Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(charge, "modulate:a", 0.0, 0.12)
	tween.tween_callback(charge.queue_free)


## Selesai tepat saat sihirnya mengenai `points` (posisi kaki para target).
func play_travel(from: Vector3, points: Array[Vector3]) -> void:
	if points.is_empty() or _config.is_empty():
		return
	AudioManager.play_sfx(DataManager.read_string(_config, "sfx", ""))
	match _vfx_type:
		"projectile":
			await _play_projectile(from, points)
		"beam":
			await _play_beam(from, points)
		"bolt":
			await _play_bolt(points)
		"chain":
			await _play_chain(from, points)
		"rain", "heal_rain":
			await _play_rain(points)
		"pillar":
			await _play_pillar(points)
		"wave":
			await _play_wave(from, points)
		"spike":
			await _play_spike(from, points)
		"slash":
			await _play_slash(points)
		"vortex":
			await _play_vortex(points)
		"explosion":
			await _play_explosion(points)
		"heal_aura":
			await _play_heal_aura(points)
		"heal_dome":
			await _play_heal_dome(points)
		_:
			push_warning("SpellVfx: vfx_type '%s' belum punya animasi." % _vfx_type)


## Ledakan di tiap target. Target yang dipulihkan juga menampilkan efeknya sendiri (BattleUnit).
func play_impact(points: Array[Vector3]) -> void:
	AudioManager.play_sfx(HEAL_SOUND if _is_heal else IMPACT_SOUND)
	for point: Vector3 in points:
		if _is_heal:
			_add_ring(point, _accent, 0.3, 1.1 * _get_soft_scale(), 0.6)
			continue
		var burst: BattleEffect = BattleEffect.spawn(BURST_SCENE, self, point, _color)
		burst.scale = Vector3.ONE * _get_soft_scale()
		_add_ring(point, _accent, 0.2, 1.5 * _get_soft_scale(), 0.4)


## Membiarkan sisa efeknya memudar, lalu menghapus semuanya.
func finish() -> void:
	create_tween().tween_callback(queue_free).set_delay(LINGER_SECONDS)


func _read_spell(spell: Dictionary, color: Color) -> void:
	_color = color
	_vfx_type = DataManager.read_string(spell, "vfx_type", "")
	_scale = maxf(0.1, DataManager.read_float(spell, "vfx_scale", 1.0))
	_is_heal = DataManager.read_string(spell, "effect_type", "") in ["heal", "revive"]
	var types: Dictionary = DataManager.get_entry("battle_effects", "spell_vfx")
	if not types.has(_vfx_type):
		push_warning("SpellVfx: vfx_type '%s' tidak ada di battle_effects.json." % _vfx_type)
		return
	_config = DataManager.read_dict(types, _vfx_type).duplicate()
	var anims: Dictionary = DataManager.get_entry("battle_effects", "spell_anims")
	var anim_id: String = DataManager.read_string(spell, "anim_id", "")
	if anims.has(anim_id):
		_config.merge(DataManager.read_dict(anims, anim_id), true)
		_accent = DataManager.read_color(_config, "accent", _accent)


# --- Serangan ---

func _play_projectile(from: Vector3, points: Array[Vector3]) -> void:
	var style: WeaponStyle = WeaponStyle.new()
	style.texture = _get_texture()
	style.color = _color
	style.size = _get_size()
	style.speed = maxf(0.1, DataManager.read_float(_config, "speed", 9.0))
	style.arc_height = DataManager.read_float(_config, "arc_height", 0.0)
	style.spins_per_second = DataManager.read_float(_config, "spins_per_second", 0.0)
	style.has_trail = true
	var count: int = _get_count()
	var flight_seconds: float = 0.0
	for index: int in count:
		if index > 0:
			await _wait(STAGGER_SECONDS)
		var spread: Vector3 = Vector3.UP * (index - (count - 1) * 0.5) * 0.2
		for point: Vector3 in points:
			flight_seconds = maxf(flight_seconds, WeaponProjectile.launch(
				PROJECTILE_SCENE, self, from + spread,
				point + Vector3.UP * BODY_HEIGHT + spread * 0.5, style))
	await _wait(flight_seconds)


func _play_beam(from: Vector3, points: Array[Vector3]) -> void:
	var seconds: float = _get_seconds()
	var count: int = _get_count()
	for point: Vector3 in points:
		for index: int in count:
			var offset: Vector3 = Vector3.UP * (index - (count - 1) * 0.5) * 0.22
			var target: Vector3 = point + Vector3.UP * BODY_HEIGHT
			_add_beam(from + offset, target, _get_size(), _color, seconds)
			_add_beam(from + offset, target, _get_size() * 0.4, _accent, seconds)
	await _wait(seconds * 0.5)


func _play_bolt(points: Array[Vector3]) -> void:
	for index: int in _get_count():
		for point: Vector3 in points:
			var sky: Vector3 = point + Vector3(
				randf_range(-0.6, 0.6), _get_height(), randf_range(-0.3, 0.3))
			_add_lightning(sky, point + Vector3.UP * 0.1)
			_add_light(point, 5.0)
		await _wait(STAGGER_SECONDS)


func _play_chain(from: Vector3, points: Array[Vector3]) -> void:
	var previous: Vector3 = from
	for point: Vector3 in points:
		var target: Vector3 = point + Vector3.UP * BODY_HEIGHT
		for index: int in _get_count():
			_add_lightning(previous, target)
		_add_light(point, 4.0)
		previous = target
		await _wait(_get_seconds())


## Hujan api, cahaya, atau petir. Versi penyembuhnya jatuh tegak dan lebih pelan.
func _play_rain(points: Array[Vector3]) -> void:
	var seconds: float = _get_seconds()
	var fall_seconds: float = 0.55 if _is_heal else 0.26
	var texture: Texture2D = _get_texture()
	for point: Vector3 in points:
		for index: int in _get_count():
			var landing: Vector3 = point + Vector3(
				randf_range(-0.6, 0.6), GROUND_HEIGHT, randf_range(-0.5, 0.5))
			var drop: Sprite3D = _add_sprite(
				texture, _accent if index % 3 == 0 else _color, _get_size(),
				landing + Vector3(0.0 if _is_heal else 0.9, _get_height(), 0.0))
			drop.hide()
			var tween: Tween = create_tween()
			tween.tween_interval(randf() * maxf(0.0, seconds - fall_seconds))
			tween.tween_callback(drop.show)
			tween.tween_property(drop, "global_position", landing, fall_seconds).set_trans(
				Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
			tween.tween_callback(_add_ring.bind(
				landing, _accent, 0.1, 0.45 * _get_soft_scale(), 0.3, 0.0))
			tween.tween_callback(drop.queue_free)
	await _wait(seconds)


func _play_pillar(points: Array[Vector3]) -> void:
	for index: int in _get_count():
		for point: Vector3 in points:
			_add_ring(point, _accent, 0.3, 1.2 * _get_soft_scale(), 0.5)
			_add_column(point, _get_size(), _get_height(), _color, 0.22, 0.4)
			_add_column(point, _get_size() * 0.45, _get_height() * 1.15, _accent, 0.16, 0.4)
			_add_sparks(point, _color, 12, 0.35 * _get_soft_scale(), 3.0)
			_add_light(point, 4.0)
			await _wait(STAGGER_SECONDS)
	await _wait(0.12)


## Dinding ombak, angin, atau retakan yang merambat dari perapal sampai ke target.
func _play_wave(from: Vector3, points: Array[Vector3]) -> void:
	var start: Vector3 = Vector3(from.x, GROUND_HEIGHT, from.z)
	var center: Vector3 = _get_center(points) + Vector3.UP * GROUND_HEIGHT
	var direction: Vector3 = start.direction_to(center)
	var half_width: float = _get_spread(points, center) + 0.6
	var steps: int = _get_count()
	var seconds: float = steps * WAVE_STEP_SECONDS
	for layer: int in WAVE_LAYERS:
		# Ombak yang menyusul lebih rendah dan berhenti sedikit di belakang.
		_add_wave_crest(
			start, center - direction * layer * 0.35, half_width,
			_get_height() * 1.6 * (1.0 - layer * 0.25), seconds, layer * 0.06)
	for step: int in steps:
		_add_sparks(
			start.lerp(center, float(step + 1) / steps), _accent, 6, half_width * 0.6, 1.6)
		await _wait(WAVE_STEP_SECONDS)


func _play_spike(from: Vector3, points: Array[Vector3]) -> void:
	var start: Vector3 = Vector3(from.x, 0.0, from.z)
	var count: int = _get_count()
	for step: int in count:
		var progress: float = float(step + 1) / count
		var is_last: bool = step == count - 1
		for point: Vector3 in points:
			_add_column(
				start.lerp(point, progress), _get_size() * (1.6 if is_last else 0.8 + progress * 0.4),
				_get_height() * (1.5 if is_last else 0.4 + progress * 0.4),
				_color if step % 2 == 0 else _accent, 0.08, 0.45, true)
		await _wait(0.05)


func _play_slash(points: Array[Vector3]) -> void:
	var texture: Texture2D = _get_texture()
	var seconds: float = _get_seconds()
	for index: int in _get_count():
		for point: Vector3 in points:
			var slash: Sprite3D = _add_sprite(
				texture, _color if index % 2 == 0 else _accent, _get_size() * SLASH_FRAMES,
				point + Vector3.UP * BODY_HEIGHT)
			slash.hframes = SLASH_FRAMES
			slash.flip_h = index % 2 == 1
			slash.flip_v = index % 3 == 2
			var tween: Tween = create_tween()
			tween.tween_property(slash, "frame", SLASH_FRAMES - 1, seconds * 1.6)
			tween.tween_property(slash, "modulate:a", 0.0, 0.1)
			tween.tween_callback(slash.queue_free)
		await _wait(seconds)


func _play_vortex(points: Array[Vector3]) -> void:
	var center: Vector3 = _get_center(points)
	var radius: float = _get_spread(points, center) + 0.5
	var seconds: float = _get_seconds()
	var texture: Texture2D = _get_texture()
	var count: int = _get_count()
	for index: int in count:
		var sprite: Sprite3D = _add_sprite(
			texture, _color if index % 2 == 0 else _accent, _get_size(), center)
		var ratio: float = float(index) / count
		var tween: Tween = create_tween()
		tween.tween_method(
			_place_in_vortex.bind(sprite, center, radius, ratio), 0.0, 1.0, seconds + 0.15)
		tween.tween_property(sprite, "modulate:a", 0.0, 0.15)
		tween.tween_callback(sprite.queue_free)
	for index: int in 3:
		_add_ring(center, _accent, radius * 1.3, radius * 0.4, seconds * 0.6, index * seconds * 0.25)
	await _wait(seconds)


## `ratio` = urutan sprite di pusaran (0-1), agar tersebar di keliling dan ketinggiannya.
func _place_in_vortex(
		progress: float, sprite: Sprite3D, center: Vector3, radius: float, ratio: float) -> void:
	var height: float = fposmod(ratio * 3.0 + progress, 1.0)
	var turn: float = (ratio + progress * 2.0) * TAU
	# Corongnya melebar ke atas.
	var reach: float = radius * (0.35 + height * 0.65)
	sprite.global_position = center + Vector3(
		cos(turn) * reach, 0.1 + height * _get_height(), sin(turn) * reach)


func _play_explosion(points: Array[Vector3]) -> void:
	var center: Vector3 = _get_center(points)
	var radius: float = _get_spread(points, center) + 0.6
	var seconds: float = _get_seconds()
	var core: Sprite3D = _add_sprite(
		_get_texture(), _color, _get_size(), center + Vector3.UP * 1.5)
	core.scale = Vector3.ONE * 0.1
	var tween: Tween = create_tween()
	tween.tween_property(core, "scale", Vector3.ONE, seconds * 0.7).set_trans(
		Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(
		core, "global_position", center + Vector3.UP * 0.3, seconds * 0.3).set_trans(
		Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	tween.tween_callback(core.queue_free)
	await _wait(seconds)
	_add_dome(center, radius * _get_soft_scale(), _color, 0.35)
	for index: int in _get_count():
		_add_ring(
			center, _accent if index % 2 == 0 else _color, 0.3,
			(radius + 0.5 + index * 0.5) * _get_soft_scale(), 0.45, index * 0.08)
	_add_sparks(center, _accent, 30, 0.4, 3.5)
	_add_light(center, 7.0)
	await _wait(0.08)


# --- Penyembuhan ---

## Tetes cahaya turun ke dada target di dalam tiang cahaya tipis.
func _play_heal_aura(points: Array[Vector3]) -> void:
	var seconds: float = _get_seconds()
	var count: int = _get_count()
	for point: Vector3 in points:
		for index: int in count:
			var drop: Sprite3D = _add_sprite(
				_get_texture(), _color if index == 0 else _accent, _get_size(),
				point + Vector3((index - (count - 1) * 0.5) * 0.5, _get_height(), 0.0))
			var tween: Tween = create_tween()
			tween.tween_property(
				drop, "global_position", point + Vector3.UP * BODY_HEIGHT, seconds).set_trans(
				Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
			tween.tween_callback(drop.queue_free)
		_add_column(point, 0.35 * _get_soft_scale(), 1.4, Color(_accent, 0.35), seconds, 0.5)
		_add_ring(point, _color, _get_soft_scale(), 0.3, seconds)
	await _wait(seconds)


## Kubah cahaya yang menaungi semua target.
func _play_heal_dome(points: Array[Vector3]) -> void:
	var center: Vector3 = _get_center(points)
	var radius: float = (_get_spread(points, center) + 0.7) * DataManager.read_float(
		_config, "size", 1.0)
	var seconds: float = _get_seconds()
	_add_dome(center, radius, _color, seconds + 0.5)
	for index: int in _get_count():
		_add_ring(
			center, _accent if index % 2 == 0 else _color, 0.3, radius * 1.1, seconds,
			index * seconds * 0.25)
	for point: Vector3 in points:
		_add_sparks(point, _accent, roundi(8 * _scale), 0.4, 1.2)
	await _wait(seconds)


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


## Lingkaran di tanah yang berubah dari jari-jari `from_radius` ke `to_radius` sambil memudar.
func _add_ring(
		world_position: Vector3, color: Color, from_radius: float, to_radius: float,
		seconds: float, delay: float = 0.0) -> void:
	var ring: Sprite3D = Sprite3D.new()
	ring.texture = CIRCLE_TEXTURE
	ring.pixel_size = 2.0 / CIRCLE_TEXTURE.get_width()
	ring.modulate = Color(color, 0.0)
	ring.axis = Vector3.AXIS_Y
	ring.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	add_child(ring)
	ring.global_position = world_position + Vector3.UP * GROUND_HEIGHT
	ring.scale = Vector3.ONE * from_radius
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


## Petir patah-patah: lapisan luar berwarna elemen dan inti berwarna `_accent`.
func _add_lightning(from: Vector3, to: Vector3) -> void:
	var previous: Vector3 = from
	for index: int in BOLT_SEGMENTS:
		var next: Vector3 = from.lerp(to, float(index + 1) / BOLT_SEGMENTS)
		if index < BOLT_SEGMENTS - 1:
			next += Vector3(
				randf_range(-0.22, 0.22), randf_range(-0.12, 0.12), randf_range(-0.22, 0.22))
		for layer: int in 2:
			var segment: MeshInstance3D = _add_segment(
				previous, next, _get_size() * (1.0 if layer == 0 else 0.4),
				_color if layer == 0 else _accent)
			var tween: Tween = create_tween()
			tween.tween_interval(0.1)
			_fade_mesh(tween, segment, FADE_SECONDS)
		previous = next


func _add_segment(from: Vector3, to: Vector3, radius: float, color: Color) -> MeshInstance3D:
	var mesh: CylinderMesh = CylinderMesh.new()
	mesh.top_radius = radius
	mesh.bottom_radius = radius
	mesh.height = maxf(0.01, from.distance_to(to))
	mesh.radial_segments = 6
	mesh.rings = 1
	var segment: MeshInstance3D = _add_mesh(mesh, color)
	# Silinder memanjang di sumbu Y, jadi sumbu Y-nya diarahkan sepanjang sinar.
	var along: Vector3 = from.direction_to(to)
	if along.is_zero_approx():
		along = Vector3.UP
	var side: Vector3 = along.cross(
		Vector3.UP if absf(along.y) < 0.9 else Vector3.RIGHT).normalized()
	segment.global_transform = Transform3D(
		Basis(side, along, side.cross(along)), from.lerp(to, 0.5))
	return segment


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
