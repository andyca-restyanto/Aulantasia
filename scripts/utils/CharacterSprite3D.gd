class_name CharacterSprite3D
extends Sprite3D
## Sprite karakter 8 arah untuk field dan battle, dikonfigurasi dari entri JSON yang punya
## `assets.sprite_sheet` dan `field_sprite`. Memakai placeholder bila sheet belum ada.
##
## Bila berkas `assets.overworld_sprite` (tanpa senjata) sudah ada, sheet itu yang dipakai. Isinya
## lima arah dari depan, kiri, sampai belakang; arah kanan dicerminkan dengan `flip_h`. Tiap arah
## punya satu baris per State, masing-masing 4 frame. Susunan lain bisa ditulis di `field_sprite`:
## `hframes`, `vframes`, dan `animations` (`idle`, `walk`, `run`: nomor frame arah depan). Ukuran
## frame tiap sheet dibaca dari gambarnya, jadi tidak perlu ditulis. `walk` dan `run` boleh lebih dari 4 frame.
##
## Bila di samping sheet ada normal map-nya (`{nama_sheet}_n.png`, susunan frame yang sama), badannya
## ikut berlekuk terkena cahaya. Tanpa file itu tampilannya seperti biasa.
##
## Di peta yang terdaftar di `pixel_sprites.json`, gambarnya diganti versi 128 px (PixelSpriteRules).
## Letak wajah, normal map, dan peta kainnya tetap milik sheet asli.
##
## Selama dialog (`begin_conversation()` sampai `end_conversation()`) yang sedang diam bernapas,
## berkedip, dan bisa diberi gestur lewat `play_gesture()`; diatur DialogueGestures.

## Urutan nilai = urutan baris di spritesheet.
enum Facing { DOWN, DOWN_LEFT, LEFT, UP_LEFT, UP, UP_RIGHT, RIGHT, DOWN_RIGHT }

## Keadaan animasi; urutan nilai = urutan baris tiap arah di sheet overworld.
enum State { IDLE, WALK, RUN }

## Kunci tiap State di `field_sprite.animations`.
const STATE_KEYS: Array[String] = ["idle", "walk", "run"]
const DIRECTION_ROWS: int = 8
const OVERWORLD_COLUMNS: int = 4
## DOWN sampai UP; sisanya cerminan.
const OVERWORLD_DIRECTIONS: int = 5
## Lari lurus ke depan atau belakang hanya memakai frame yang badannya menghadap lurus. Dua frame
## lainnya menoleh ke kiri dan kanan bergantian, sehingga badannya tampak mengibas.
const STRAIGHT_RUN_COLUMNS: Array[int] = [1, 1, 3, 3]
## Lari lurus untuk sheet yang kedua langkah larinya menapak dengan kaki yang sama
## (`field_sprite.mirrored_run`): dua frame pertama, lalu cerminannya sebagai langkah kaki satunya.
const MIRRORED_RUN_COLUMNS: Array[int] = [0, 1, 0, 1]
const MIRRORED_RUN_START: int = 2
## Irama lari dibanding jalan bila `field_sprite.run_anim_scale` tidak diisi.
const DEFAULT_RUN_ANIM_SCALE: float = 1.4
## Irama napas saat diam, dalam frame per detik.
const IDLE_FPS: float = 3.0
const OCTANT_ANGLE: float = TAU / 8.0
## Batas `get_moving_facing()`: jarak (unit) dan sudut (radian).
const FACING_DEADZONE: float = 0.05
const FACING_MARGIN: float = 0.09
## Oktan sudut layar (0 = kanan, berputar searah jarum jam karena sumbu Y layar ke bawah) -> Facing.
const OCTANT_TO_FACING: Array[Facing] = [
	Facing.RIGHT, Facing.DOWN_RIGHT, Facing.DOWN, Facing.DOWN_LEFT,
	Facing.LEFT, Facing.UP_LEFT, Facing.UP, Facing.UP_RIGHT,
]
## Pose duduk disusun dari frame diam: mulai baris ini (piksel dari atas) badan diganti kaki yang
## ditekuk maju sejauh SEATED_REACH piksel ke arah hadapnya. Bawah pahanya yang menempel di dudukan,
## dan betisnya dipanjangkan SEATED_SHIN_EXTRA piksel agar kakinya mendekati lantai.
const SEATED_LEG_SHARE: float = 0.245
const SEATED_THIGH_SHARE: float = 0.08
const SEATED_REACH_SHARE: float = 0.175
const SEATED_SHIN_SHADE: float = 0.72
## Yang menghadap kamera duduk di tepi depan kursi, supaya lutut dan betisnya tidak tertutup dudukannya.
const SEATED_FRONT_SHIFT: Vector3 = Vector3(0.0, 0.05, 0.02)
## Skala dunia: 1 unit 3D = 128 px sprite (satu frame standar).
const WORLD_PIXEL_SIZE: float = 1.0 / STANDARD_FRAME
## Ukuran frame yang dipakai semua angka piksel di file ini. Sheet yang framenya lebih besar tetap
## setinggi ini di dunia; pikselnya saja yang lebih kecil.
const STANDARD_FRAME: float = 128.0
## Lapisan render khusus karakter, agar sprite tidak terkena bayangannya sendiri.
const RENDER_LAYER: int = 2
## Satu putaran animasi jalan = dua langkah (kaki kiri dan kanan).
const STEPS_PER_CYCLE: float = 2.0
const LIT_SHADER: Shader = preload("res://assets/textures/character_sprite.gdshader")

## Letak mata dan dagu tiap sheet, hasil `tools/build_sprite_faces.py`.
const FACE_TABLE: String = "sprite_faces"

## Ukuran sprite dibanding standar; di bawah 1 untuk World Map. Atur sebelum `setup()`.
var display_scale: float = 1.0
## Atur sebelum `setup()`.
var uses_overworld_sheet: bool = true
## `false` untuk sprite yang diputar scene-nya sendiri, misalnya saat berbaring. Atur sebelum
## `setup()`.
var faces_camera: bool = true

## Pengali tinggi milik petanya (`character_scale` di `pixel_sprites.json`).
var _map_scale: float = 1.0
var _has_overworld_sheet: bool = false
## Nomor frame tiap State untuk arah depan; arah berikutnya digeser `_frames_per_direction`.
var _state_frames: Array[PackedInt32Array] = []
var _frames_per_direction: int = OVERWORLD_COLUMNS * STATE_KEYS.size()
var _state: State = State.IDLE
var _facing: Facing = Facing.DOWN
var _walk_frames: int = 1
var _anim_fps: float = 0.0
var _run_anim_scale: float = DEFAULT_RUN_ANIM_SCALE
var _mirrors_straight_run: bool = false
## Irama napas saat diam untuk `sprite_sheet` (bukan sheet overworld); 0 = diam total.
var _sheet_idle_fps: float = 0.0
var _is_sheet_idle: bool = false
var _anim_time: float = 0.0
## Tinggi pusat sprite saat berdiri, agar kaki menapak di origin.
var _stand_height: float = 0.0
## Pengali lebar dan tinggi dari `field_sprite.proportion`, untuk `sprite_sheet` yang badannya
## terlalu gepeng dibanding tokoh lain. Sheet overworld tidak memakainya.
var _proportion: Vector2 = Vector2.ONE
## `null` selama memakai material bawaan (lihat `use_plain_material()`).
var _lit_material: ShaderMaterial
## Piksel sheet ini untuk tiap piksel frame standar; 2 untuk frame 256 px.
var _pixel_ratio: float = 1.0
## Piksel sheet untuk satu piksel gambarnya; lebih dari 1 hanya untuk versi 128 px.
var _pixel_block: int = 1
## Entri sheet ini di `sprite_faces.json`; kosong = tidak berkedip, dan mengangguk dengan badannya.
var _face_data: Dictionary = {}

## `mask`, `base`, dan `color` untuk baju yang berganti warna (`field_sprite.clothes_color`); kosong =
## warna asli sheet-nya.
var _clothes: Dictionary = {}

var _is_conversing: bool = false
## Isi `gestures` di `field_text.json`.
var _talk_settings: Dictionary = {}
var _breath_time: float = 0.0
var _blink_left: float = 0.0
var _next_blink: float = 0.0
var _gesture_tween: Tween
## Kaki terangkat (unit), badan memendek (0-1), dan kepala turun (piksel sprite).
var _gesture_pose: Vector3 = Vector3.ZERO
## Tinggi sprite yang terakhir diatur di sini; bila berubah, adegan lain sedang menggerakkannya.
var _talk_height: float = 0.0


## Oktan terdekat (0-7) dari arah di layar.
static func get_octant(direction: Vector2) -> int:
	return wrapi(roundi(direction.angle() / OCTANT_ANGLE), 0, 8)


static func get_facing(direction: Vector2) -> Facing:
	return OCTANT_TO_FACING[get_octant(direction)]


## Arah hadap untuk gerakan sebesar `direction` (unit). Tetap `current` bila gerakannya terlalu kecil
## atau baru sedikit melewati batas oktannya, supaya sprite tidak bergetar di antara dua arah.
static func get_moving_facing(direction: Vector2, current: Facing) -> Facing:
	if direction.length() < FACING_DEADZONE:
		return current
	var current_angle: float = OCTANT_TO_FACING.find(current) * OCTANT_ANGLE
	if absf(angle_difference(current_angle, direction.angle())) < OCTANT_ANGLE * 0.5 + FACING_MARGIN:
		return current
	return get_facing(direction)


func _process(delta: float) -> void:
	if _has_overworld_sheet and _state == State.IDLE:
		_anim_time += delta * IDLE_FPS
		_show_overworld_frame()
	elif _is_sheet_idle and _sheet_idle_fps > 0.0:
		_anim_time += delta * _sheet_idle_fps
		frame = int(_facing) * _walk_frames + int(_anim_time) % _walk_frames
	if _is_conversing:
		_animate_conversation(delta)


## Memuat sheet dan parameter animasi dari entri karakter atau musuh.
func setup(data: Dictionary) -> void:
	_apply_rendering()
	var assets: Dictionary = DataManager.read_dict(data, "assets")
	var sprite_data: Dictionary = DataManager.read_dict(data, "field_sprite")
	var frame_size: int = DataManager.read_int(sprite_data, "frame_size", 128)
	_walk_frames = maxi(1, DataManager.read_int(sprite_data, "walk_frames", 1))
	_anim_fps = DataManager.read_float(sprite_data, "anim_fps", 0.0)
	_run_anim_scale = DEFAULT_RUN_ANIM_SCALE
	if sprite_data.has("run_anim_scale"):
		_run_anim_scale = DataManager.read_float(
			sprite_data, "run_anim_scale", DEFAULT_RUN_ANIM_SCALE)
	_mirrors_straight_run = (
		sprite_data.has("mirrored_run") and DataManager.read_bool(sprite_data, "mirrored_run", false))
	_sheet_idle_fps = (
		DataManager.read_float(sprite_data, "idle_fps", 0.0) if sprite_data.has("idle_fps") else 0.0)
	_is_sheet_idle = false
	_anim_time = 0.0
	_proportion = Vector2.ONE
	_face_data = {}
	_clothes = {}

	frame = 0
	_set_mirrored(false)
	_has_overworld_sheet = uses_overworld_sheet and _load_overworld_sheet(assets, sprite_data, frame_size)
	if _has_overworld_sheet:
		return
	_proportion = _read_proportion(sprite_data)
	var path: String = DataManager.read_string(assets, "sprite_sheet", "")
	texture = TextureFallback.load_sprite_sheet(
		_pick_sheet(path),
		Vector2i(frame_size, frame_size),
		_walk_frames,
		DIRECTION_ROWS,
		DataManager.read_color(sprite_data, "placeholder_color", Color.MAGENTA))
	hframes = _walk_frames
	vframes = DIRECTION_ROWS
	_measure_pixels(path)
	_apply_lit_material(path)
	_apply_size()


func get_proportion() -> Vector2:
	return _proportion


## Material sprite tegak yang tepinya menangkap arah cahaya. `normal_map` boleh `null`. Pemakainya
## wajib menyamakan parameter `is_mirrored` dengan `flip_h`.
static func create_lit_material(albedo: Texture2D, normal_map: Texture2D = null) -> ShaderMaterial:
	var material: ShaderMaterial = ShaderMaterial.new()
	material.shader = LIT_SHADER
	material.set_shader_parameter("albedo_texture", albedo)
	if normal_map != null:
		material.set_shader_parameter("normal_texture", normal_map)
	return material


## Kembali ke material bawaan Sprite3D. Panggil sebelum memudarkan sprite (alpha cut dimatikan) atau
## memutarnya, karena material cahaya selalu memotong alpha dan menghadap kamera.
func use_plain_material() -> void:
	end_conversation()
	_lit_material = null
	material_override = null


## Kebalikan `use_plain_material()`, setelah sprite yang dipudarkan tampil lagi.
func restore_lit_material() -> void:
	alpha_cut = SpriteBase3D.ALPHA_CUT_DISCARD
	_apply_lit_material()


func show_idle(facing: Facing) -> void:
	if _has_overworld_sheet:
		if _state != State.IDLE:
			_anim_time = 0.0
		_set_pose(State.IDLE, facing)
		return
	_anim_time = 0.0
	_facing = facing
	_is_sheet_idle = true
	frame = int(facing) * _walk_frames


## Arah hadap yang sedang tampil.
func get_shown_facing() -> Facing:
	return _facing


## Duduk menghadap `facing` seterusnya; posenya disusun dari frame diam, jadi sheet-nya tidak perlu
## baris duduk. Setelah ini animasi lain tidak bisa dipakai lagi.
func show_seated(facing: Facing) -> void:
	show_idle(facing)
	var sheet: Image = texture.get_image()
	if sheet == null:
		return
	if sheet.is_compressed():
		sheet.decompress()
	var frame_size: Vector2i = Vector2i(sheet.get_width() / hframes, sheet.get_height() / vframes)
	var standing: Image = sheet.get_region(Rect2i(Vector2i(frame_coords) * frame_size, frame_size))
	if flip_h:
		standing.flip_x()
	var reach: int = 0
	if facing in [Facing.LEFT, Facing.DOWN_LEFT, Facing.UP_LEFT]:
		reach = -1
	elif facing in [Facing.RIGHT, Facing.DOWN_RIGHT, Facing.UP_RIGHT]:
		reach = 1
	# Diukur dari badannya sendiri, karena kaki Dwarf dan anak-anak lebih pendek.
	var figure: Rect2i = standing.get_used_rect()
	var hip: int = figure.end.y - roundi(figure.size.y * SEATED_LEG_SHARE)
	var thigh: int = roundi(figure.size.y * SEATED_THIGH_SHARE)
	var seated: Image
	if reach != 0:
		seated = _bend_legs(standing, hip, thigh, reach * roundi(figure.size.y * SEATED_REACH_SHARE))
	elif facing == Facing.DOWN:
		seated = _fold_legs(standing, hip, thigh)
	else:
		# Dari belakang kakinya tertutup sandaran kursi.
		seated = standing.get_region(Rect2i(0, 0, frame_size.x, hip + thigh))
	texture = ImageTexture.create_from_image(seated)
	_has_overworld_sheet = false
	_is_sheet_idle = false
	_set_mirrored(false)
	frame = 0
	hframes = 1
	vframes = 1
	# Letak wajah dan normal map mengikuti susunan sheet, jadi tidak berlaku untuk pose baru ini.
	_face_data = {}
	_clothes = {}
	_apply_lit_material()
	# Bantalannya sedikit tertekan, jadi pahanya terbenam separuh.
	offset.y = hip + thigh / 2 - texture.get_height() * 0.5 - position.y / pixel_size
	if facing == Facing.DOWN:
		position += SEATED_FRONT_SHIFT


## Dari samping: kaki dimajukan sejauh `reach` piksel, dan pahanya mengisi celah ke badan.
static func _bend_legs(standing: Image, hip: int, thigh: int, reach: int) -> Image:
	var width: int = standing.get_width()
	var knee: int = hip + thigh
	var seated: Image = Image.create(width, standing.get_height(), false, standing.get_format())
	seated.blend_rect(
		standing, Rect2i(0, knee, width, standing.get_height() - knee), Vector2i(reach, knee))
	for step: int in absi(reach) + 1:
		seated.blend_rect(standing, Rect2i(0, hip, width, thigh), Vector2i(signi(reach) * step, hip))
	seated.blend_rect(standing, Rect2i(0, 0, width, hip), Vector2i.ZERO)
	return seated


## Dari depan: pahanya mengarah ke kamera, jadi kakinya tampak lebih pendek, dan betis di bawah lututnya teduh.
static func _fold_legs(standing: Image, hip: int, thigh: int) -> Image:
	var width: int = standing.get_width()
	var knee: int = hip + thigh
	var hidden: int = thigh * 2 / 3
	var shin: int = standing.get_height() - knee - hidden
	var seated: Image = Image.create(width, knee + shin, false, standing.get_format())
	seated.blit_rect(standing, Rect2i(0, 0, width, knee), Vector2i.ZERO)
	seated.blit_rect(standing, Rect2i(0, knee + hidden, width, shin), Vector2i(0, knee))
	for y: int in range(knee, knee + shin):
		for x: int in width:
			var color: Color = seated.get_pixel(x, y)
			if color.a > 0.0:
				seated.set_pixel(x, y, Color(color * SEATED_SHIN_SHADE, color.a))
	return seated


## Frame melangkah diam, dipakai untuk pose menyerang.
func show_step(facing: Facing) -> void:
	_is_sheet_idle = false
	if _has_overworld_sheet:
		_anim_time = 0.0
		_set_pose(State.WALK, facing)
		return
	frame = int(facing) * _walk_frames + mini(1, _walk_frames - 1)


## Irama lari `run_anim_scale` kali irama jalan, jadi `delta` tidak perlu dikali kecepatan. Baris
## larinya sendiri hanya ada di sheet overworld.
func advance_walk(facing: Facing, delta: float, is_running: bool = false) -> void:
	_is_sheet_idle = false
	_anim_time += delta * _anim_fps * (_run_anim_scale if is_running else 1.0)
	if _has_overworld_sheet:
		_set_pose(State.RUN if is_running else State.WALK, facing)
		return
	frame = int(facing) * _walk_frames + int(_anim_time) % _walk_frames


## Ayunan langkah mengikuti animasi jalan: badan terangkat `bob_height` di tengah langkah, lalu
## memendek dan melebar sebesar `squash` (0-1) saat kaki menapak. Kaki tetap di tanah.
func apply_stride(bob_height: float, squash: float) -> void:
	if _has_overworld_sheet and _has_full_run():
		reset_stride()
		return
	var step_phase: float = _anim_time / _walk_frames * STEPS_PER_CYCLE
	var lift: float = absf(sin(step_phase * PI))
	# 1 saat menapak, -1 di puncak langkah.
	var weight: float = 1.0 - 2.0 * lift
	apply_weight(bob_height * lift, squash * weight)


## Kaki terangkat `lift` unit dari tanah, dan badan memendek serta melebar sebesar `squash` (negatif =
## meregang). Dengan keduanya 0 kakinya tepat menapak, sama seperti `reset_stride()`.
func apply_weight(lift: float, squash: float) -> void:
	scale = Vector3(_proportion.x * (1.0 + squash), _proportion.y * (1.0 - squash), 1.0)
	position.y = _stand_height * scale.y + lift


func reset_stride() -> void:
	apply_weight(0.0, 0.0)


## Mulai bernapas dan berkedip. `settings` = isi `gestures` di `field_text.json`.
func begin_conversation(settings: Dictionary) -> void:
	if _is_conversing or _lit_material == null:
		return
	_is_conversing = true
	_talk_settings = settings
	# Mulai dari titik berbeda, supaya semua orang tidak bernapas dan berkedip serempak.
	_breath_time = randf() * TAU
	_blink_left = 0.0
	_next_blink = randf() * _pick_blink_pause()
	_talk_height = position.y


## Kembali ke sikap diam biasa. Sprite yang sedang digerakkan adegan lain tidak diubah tingginya.
func end_conversation() -> void:
	if not _is_conversing:
		return
	_is_conversing = false
	_stop_gesture()
	_set_eyes_closed(false)
	if is_equal_approx(position.y, _talk_height):
		reset_stride()


## Gestur singkat, mis. mengangguk. `move` = satu entri `moves` di `gestures`: `nod` (kepala turun,
## piksel), `lift` (unit), `squash` (0-1), `seconds`, dan `repeats`.
func play_gesture(move: Dictionary) -> void:
	if not _is_conversing or not _is_resting():
		return
	_stop_gesture()
	var half: float = DataManager.read_float(move, "seconds", 0.3) * 0.5
	var nod: float = DataManager.read_float(move, "nod", 0.0)
	var squash: float = DataManager.read_float(move, "squash", 0.0)
	if not _face_data.has("chins"):
		# Tanpa letak dagu kepalanya tidak bisa digerakkan sendiri, jadi badannya yang menunduk.
		squash += nod * WORLD_PIXEL_SIZE
		nod = 0.0
	var target: Vector3 = Vector3(DataManager.read_float(move, "lift", 0.0), squash, nod)
	_gesture_tween = create_tween().set_trans(Tween.TRANS_SINE)
	_gesture_tween.set_loops(maxi(1, DataManager.read_int(move, "repeats", 1)))
	_gesture_tween.tween_property(self, "_gesture_pose", target, half)
	_gesture_tween.tween_property(self, "_gesture_pose", Vector3.ZERO, half)


func _stop_gesture() -> void:
	if _gesture_tween != null:
		_gesture_tween.kill()
	_gesture_pose = Vector3.ZERO
	if _lit_material != null:
		_lit_material.set_shader_parameter("head_drop", 0.0)


## `true` bila sprite berdiri diam dan tidak sedang digerakkan langkah atau adegan lain.
func _is_resting() -> bool:
	var is_idle: bool = _state == State.IDLE if _has_overworld_sheet else _is_sheet_idle
	return is_idle and (
		is_equal_approx(position.y, _talk_height)
		or is_equal_approx(position.y, _stand_height * _proportion.y))


func _animate_conversation(delta: float) -> void:
	if not _is_resting():
		_stop_gesture()
		_set_eyes_closed(false)
		# Mulai melangkah di tengah gestur: kakinya kembali menapak.
		if is_equal_approx(position.y, _talk_height):
			reset_stride()
			_talk_height = position.y
		return
	_breath_time += delta * TAU / DataManager.read_float(_talk_settings, "breath_seconds", 3.0)
	var breath: float = sin(_breath_time) * DataManager.read_float(
		_talk_settings, "breath_depth", 0.0)
	apply_weight(_gesture_pose.x * display_scale * _map_scale, _gesture_pose.y + breath)
	_talk_height = position.y
	if _face_data.has("chins"):
		var direction: int = DIRECTION_ROWS - int(_facing) if flip_h else int(_facing)
		var chins: Array = DataManager.read_array(_face_data, "chins")
		_lit_material.set_shader_parameter("chin_row", _snap_to_pixel(float(chins[direction])))
		# Piksel utuh, supaya gambarnya tetap tajam.
		_lit_material.set_shader_parameter("head_drop", _snap_to_pixel(_gesture_pose.z * _pixel_ratio))
	_next_blink -= delta
	_blink_left -= delta
	if _next_blink <= 0.0:
		_blink_left = DataManager.read_float(_talk_settings, "blink_seconds", 0.12)
		_next_blink = _pick_blink_pause()
	_set_eyes_closed(_blink_left > 0.0)


func _pick_blink_pause() -> float:
	var limits: Array = DataManager.read_array(_talk_settings, "blink_pause")
	return randf_range(float(limits[0]), float(limits[1])) if limits.size() == 2 else 4.0


func _set_eyes_closed(is_closed: bool) -> void:
	if _lit_material == null:
		return
	var boxes: Array = []
	if is_closed and _face_data.has("eyes"):
		boxes = DataManager.read_dict(_face_data, "eyes").get(str(frame), [])
	# Kotaknya dihitung dari sudut frame, sedangkan shader menghitung dari sudut sheet.
	var corner: Vector2 = Vector2(frame_coords) * texture.get_size() / Vector2(hframes, vframes)
	for index: int in 2:
		var box: Vector4 = Vector4.ZERO
		if index < boxes.size():
			box = _get_eye_box(boxes[index], corner)
		_lit_material.set_shader_parameter(
			"closed_eye_a" if index == 0 else "closed_eye_b", box)


## Kotak mata di sheet; pada versi 128 px melebar sampai batas piksel gambarnya.
func _get_eye_box(values: Array, corner: Vector2) -> Vector4:
	var place: Vector2 = Vector2(float(values[0]), float(values[1]))
	var end: Vector2 = place + Vector2(float(values[2]), float(values[3]))
	var block: Vector2 = Vector2.ONE * _pixel_block
	place = (place / block).floor() * block
	end = (end / block).ceil() * block
	return Vector4(corner.x + place.x, corner.y + place.y, end.x - place.x, end.y - place.y)


static func _read_proportion(sprite_data: Dictionary) -> Vector2:
	if not sprite_data.has("proportion"):
		return Vector2.ONE
	var values: Array = DataManager.read_array(sprite_data, "proportion")
	if values.size() != 2:
		push_warning("proportion harus berisi [lebar, tinggi].")
		return Vector2.ONE
	return Vector2(float(values[0]), float(values[1]))


func _pick_sheet(path: String) -> String:
	return PixelSpriteRules.get_sheet_path(path, WorldMap.find_map_id(self))


## `path` = sheet asli yang ditulis di data. Panggil setelah `texture` dan `hframes` diisi.
func _measure_pixels(path: String) -> void:
	var frame_size: int = TextureFallback.get_frame_size(texture, hframes)
	_pixel_ratio = frame_size / STANDARD_FRAME
	_map_scale = PixelSpriteRules.get_character_scale(WorldMap.find_map_id(self))
	_pixel_block = 1 if _pick_sheet(path) == path else PixelSpriteRules.get_block_size(frame_size)


## Membulatkan ke piksel gambarnya, supaya bagian yang bergeser tetap segaris dengan yang lain.
func _snap_to_pixel(value: float) -> float:
	return roundf(value / _pixel_block) * _pixel_block


## `false` bila sheet-nya belum lengkap, sehingga `sprite_sheet` yang dipakai.
func _load_overworld_sheet(
		assets: Dictionary, sprite_data: Dictionary, frame_size: int) -> bool:
	if not assets.has("overworld_sprite"):
		return false
	var path: String = DataManager.read_string(assets, "overworld_sprite", "")
	if not ResourceLoader.exists(path, "Texture2D"):
		return false
	var grid: Vector2i = read_grid(
		sprite_data, Vector2i(OVERWORLD_COLUMNS, OVERWORLD_DIRECTIONS * State.size()))
	texture = TextureFallback.load_sprite_sheet(
		_pick_sheet(path), Vector2i(frame_size, frame_size), grid.x, grid.y, Color.MAGENTA)
	hframes = grid.x
	vframes = grid.y
	_measure_pixels(path)
	_frames_per_direction = maxi(1, grid.x * grid.y / OVERWORLD_DIRECTIONS)
	var sheet_name: String = path.get_file().get_basename()
	if DataManager.has_entry(FACE_TABLE, sheet_name):
		_face_data = DataManager.get_entry(FACE_TABLE, sheet_name)
	_read_state_frames(sprite_data)
	# Satu putaran langkah selalu empat hitungan, juga bila gambarnya lebih banyak.
	_walk_frames = mini(_state_frames[State.WALK].size(), OVERWORLD_COLUMNS)
	if sprite_data.has("clothes_color"):
		_clothes = {
			"mask": TextureFallback.load_clothes_mask(path),
			"base": DataManager.read_color(sprite_data, "clothes_base", Color.GRAY),
			"color": DataManager.read_color(sprite_data, "clothes_color", Color.GRAY),
		}
	_apply_lit_material(path)
	_apply_size()
	return true


## Jumlah kolom dan baris sheet dari `hframes` dan `vframes`; `fallback` bila tidak ditulis.
static func read_grid(sprite_data: Dictionary, fallback: Vector2i) -> Vector2i:
	if not sprite_data.has("hframes") or not sprite_data.has("vframes"):
		return fallback
	return Vector2i(
		maxi(1, DataManager.read_int(sprite_data, "hframes", fallback.x)),
		maxi(1, DataManager.read_int(sprite_data, "vframes", fallback.y)))


func _read_state_frames(sprite_data: Dictionary) -> void:
	var animations: Dictionary = {}
	if sprite_data.has("animations"):
		animations = DataManager.read_dict(sprite_data, "animations")
	_state_frames.clear()
	for state: int in STATE_KEYS.size():
		var frames: PackedInt32Array = []
		if animations.has(STATE_KEYS[state]):
			for value: Variant in DataManager.read_array(animations, STATE_KEYS[state]):
				if value is float or value is int:
					frames.append(clampi(int(value), 0, _frames_per_direction - 1))
		if frames.is_empty():
			for column: int in OVERWORLD_COLUMNS:
				frames.append(mini(state * hframes + column, _frames_per_direction - 1))
		_state_frames.append(frames)


func _set_pose(state: State, facing: Facing) -> void:
	_state = state
	_facing = facing
	_show_overworld_frame()


func _show_overworld_frame() -> void:
	_set_mirrored(_facing > Facing.UP)
	var direction: int = DIRECTION_ROWS - int(_facing) if flip_h else int(_facing)
	var frames: PackedInt32Array = _state_frames[_state]
	var step: int = int(_anim_time) % frames.size()
	var is_straight: bool = _facing == Facing.DOWN or _facing == Facing.UP
	if _state != State.IDLE and frames.size() > OVERWORLD_COLUMNS:
		# Satu putarannya tetap selama empat hitungan, hanya gambarnya lebih rapat.
		step = int(_anim_time * frames.size() / _walk_frames) % frames.size()
		is_straight = false
	if _state == State.RUN and is_straight and _mirrors_straight_run:
		var stride: int = int(_anim_time) % MIRRORED_RUN_COLUMNS.size()
		_set_mirrored(stride >= MIRRORED_RUN_START)
		step = mini(MIRRORED_RUN_COLUMNS[stride], frames.size() - 1)
	elif _state == State.RUN and is_straight:
		step = mini(STRAIGHT_RUN_COLUMNS[step % STRAIGHT_RUN_COLUMNS.size()], frames.size() - 1)
	frame = direction * _frames_per_direction + frames[step]


## `true` selama memutar siklus lari yang gambarnya lebih dari empat (`tools/build_run_cycle.py`): kedua
## kakinya bergantian di semua arah, dan naik turunnya badan sudah ada di gambarnya.
func _has_full_run() -> bool:
	return _state == State.RUN and _state_frames[State.RUN].size() > OVERWORLD_COLUMNS


## Setelan sprite HD-2D yang sama di semua peta dan arena, apa pun yang tertulis di scene. Latar
## hijau gambarnya sudah dihapus `tools/build_sprite_sheets.py` (atau TextureFallback saat dimuat),
## jadi cukup alpha-nya yang dipotong.
func _apply_rendering() -> void:
	billboard = (
		BaseMaterial3D.BILLBOARD_FIXED_Y if faces_camera else BaseMaterial3D.BILLBOARD_DISABLED)
	shaded = true
	alpha_cut = SpriteBase3D.ALPHA_CUT_DISCARD
	texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
	layers = RENDER_LAYER
	use_plain_material()


## Panggil setiap kali `texture` diganti. `sheet_path` menentukan normal map opsionalnya.
func _apply_lit_material(sheet_path: String = "") -> void:
	use_plain_material()
	# Sprite yang diputar scene-nya sendiri (berbaring) tidak memakai material menghadap kamera.
	if not faces_camera:
		return
	_lit_material = create_lit_material(texture, TextureFallback.load_normal_map(sheet_path))
	_lit_material.set_shader_parameter("is_mirrored", flip_h)
	_lit_material.set_shader_parameter("sheet_grid", Vector2(hframes, vframes))
	_lit_material.set_shader_parameter("pixel_ratio", _pixel_ratio)
	_lit_material.set_shader_parameter("lash_size", maxf(1.0, _pixel_block / _pixel_ratio))
	if _face_data.has("skin"):
		_lit_material.set_shader_parameter(
			"eyelid_color", DataManager.read_color(_face_data, "skin", Color.WHITE))
	if _clothes.get("mask") != null:
		var base: Color = _clothes["base"]
		var color: Color = _clothes["color"]
		_lit_material.set_shader_parameter("has_clothes", true)
		_lit_material.set_shader_parameter("clothes_mask", _clothes["mask"])
		_lit_material.set_shader_parameter("clothes_base", Vector3(base.r, base.g, base.b))
		_lit_material.set_shader_parameter("clothes_color", Vector3(color.r, color.g, color.b))
	material_override = _lit_material


func _set_mirrored(is_mirrored: bool) -> void:
	flip_h = is_mirrored
	if _lit_material != null:
		_lit_material.set_shader_parameter("is_mirrored", is_mirrored)


func _apply_size() -> void:
	var body_scale: float = display_scale * _map_scale
	pixel_size = WORLD_PIXEL_SIZE * body_scale / _pixel_ratio
	_stand_height = STANDARD_FRAME * WORLD_PIXEL_SIZE * body_scale * 0.5
	reset_stride()
