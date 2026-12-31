class_name SpellVfx
extends SpellVfxMoves
## Animasi satu sihir Rune: lingkaran dan bola tenaga saat merapal, efek menuju target, lalu
## ledakan di tiap target. Dibuat BattleUnit untuk setiap sihir dan menghapus dirinya sendiri.
##
## `vfx_type` spell (`runes.json`) menentukan bentuknya: gerakan dasar di sini, sisanya di
## SpellVfxMoves. Angkanya dari `spell_vfx` di `battle_effects.json`, yang bisa diganti per sihir
## lewat `spell_anims` (kuncinya `anim_id`). Semua ukuran dikali `vfx_scale`, jadi sihir berlevel
## tinggi tampil lebih besar.

const PROJECTILE_SCENE: PackedScene = preload("res://scenes/battle/effects/WeaponProjectile.tscn")
const AURA_SCENE: PackedScene = preload("res://scenes/battle/effects/AuraEffect.tscn")
const BURST_SCENE: PackedScene = preload("res://scenes/battle/effects/BurstEffect.tscn")

const CAST_SOUND: String = "sfx_cast"
const IMPACT_SOUND: String = "sfx_impact"
const HEAL_SOUND: String = "sfx_heal"

## Gambar khusus sihir (hasil tools/build_spell_textures.py); ikut tampil saat merapal dan kena.
const SPELL_TEXTURE_PREFIX: String = "res://assets/textures/fx_spell_"
const IMPACT_PIECES: int = 6
const LINGER_SECONDS: float = 1.2
const SLASH_FRAMES: int = 4
## Beberapa ombak menyusul yang pertama.
const WAVE_LAYERS: int = 3
const WAVE_STEP_SECONDS: float = 0.05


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
		_get_texture() if _has_spell_texture() else ORB_TEXTURE, _accent,
		DataManager.read_float(style, "charge_size", 0.3) * _scale,
		caster_position + Vector3.UP * DataManager.read_float(style, "charge_height", BODY_HEIGHT))
	_electrify(charge, seconds)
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
			if not await _play_move(from, points):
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
		if _is_electric:
			_add_shock(point)
			continue
		if _has_spell_texture():
			_add_pieces(point + Vector3.UP * BODY_HEIGHT)


## Pecahan gambar sihirnya terlempar melingkar dari badan target.
func _add_pieces(center: Vector3) -> void:
	for index: int in IMPACT_PIECES:
		var angle: float = index * TAU / IMPACT_PIECES + randf_range(-0.3, 0.3)
		var piece: Sprite3D = _add_sprite(
			_get_texture(), _color if index % 2 == 0 else _accent, 0.2 * _get_soft_scale(), center)
		_fly(
			piece, center + Vector3(cos(angle), sin(angle) * 0.7, 0.0) * 0.9 * _get_soft_scale(),
			0.35, 0.0, Tween.EASE_OUT)


func _has_spell_texture() -> bool:
	return _config.has("texture") and DataManager.read_string(
		_config, "texture", "").begins_with(SPELL_TEXTURE_PREFIX)


## Membiarkan sisa efeknya memudar, lalu menghapus semuanya.
func finish() -> void:
	create_tween().tween_callback(queue_free).set_delay(LINGER_SECONDS)


func _read_spell(spell: Dictionary, color: Color) -> void:
	_color = color
	_vfx_type = DataManager.read_string(spell, "vfx_type", "")
	_scale = maxf(0.1, DataManager.read_float(spell, "vfx_scale", 1.0))
	_is_heal = DataManager.read_string(spell, "effect_type", "") in ["heal", "revive", "buff"]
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
	_is_electric = _config.has("electric") and DataManager.read_bool(_config, "electric", false)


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
			if _is_electric:
				_add_lightning(from + offset, target, 0.2)
	await _wait(seconds * 0.5)


func _play_bolt(points: Array[Vector3]) -> void:
	for index: int in _get_count():
		for point: Vector3 in points:
			var sky: Vector3 = point + Vector3(
				randf_range(-0.6, 0.6), _get_height(), 0.0)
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
