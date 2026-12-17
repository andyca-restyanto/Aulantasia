class_name CharacterSprite3D
extends Sprite3D
## Sprite karakter 8 arah untuk field dan battle, dikonfigurasi dari entri JSON yang punya
## `assets.sprite_sheet` dan `field_sprite`. Memakai placeholder bila sheet belum ada.
##
## Bila berkas `assets.overworld_sprite` (tanpa senjata) sudah ada, sheet itu yang dipakai. Isinya
## lima arah dari depan, kiri, sampai belakang; arah kanan dicerminkan dengan `flip_h`. Tiap arah
## punya satu baris per State, masing-masing 4 frame. Susunan lain bisa ditulis di `field_sprite`:
## `hframes`, `vframes`, dan `animations` (`idle`, `walk`, `run`: nomor frame arah depan).
##
## Bila di samping sheet ada normal map-nya (`{nama_sheet}_n.png`, susunan frame yang sama), badannya
## ikut berlekuk terkena cahaya. Tanpa file itu tampilannya seperti biasa.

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
## Oktan sudut layar (0 = kanan, berputar searah jarum jam karena sumbu Y layar ke bawah) -> Facing.
const OCTANT_TO_FACING: Array[Facing] = [
	Facing.RIGHT, Facing.DOWN_RIGHT, Facing.DOWN, Facing.DOWN_LEFT,
	Facing.LEFT, Facing.UP_LEFT, Facing.UP, Facing.UP_RIGHT,
]
## Pose duduk disusun dari frame diam: mulai baris ini (piksel dari atas) badan diganti kaki yang
## ditekuk maju sejauh SEATED_REACH piksel ke arah hadapnya. Bawah pahanya yang menempel di dudukan,
## dan betisnya dipanjangkan SEATED_SHIN_EXTRA piksel agar kakinya mendekati lantai.
const SEATED_HIP_ROW: int = 98
const SEATED_REACH: int = 20
const SEATED_THIGH_HEIGHT: int = 9
const SEATED_SHIN_EXTRA: int = 12
## Skala dunia: 1 unit 3D = 128 px sprite (satu frame standar).
const WORLD_PIXEL_SIZE: float = 1.0 / 128.0
## Lapisan render khusus karakter, agar sprite tidak terkena bayangannya sendiri.
const RENDER_LAYER: int = 2
## Satu putaran animasi jalan = dua langkah (kaki kiri dan kanan).
const STEPS_PER_CYCLE: float = 2.0
const LIT_SHADER: Shader = preload("res://assets/textures/character_sprite.gdshader")

## Ukuran sprite dibanding standar; di bawah 1 untuk World Map. Atur sebelum `setup()`.
var display_scale: float = 1.0
## Atur sebelum `setup()`.
var uses_overworld_sheet: bool = true
## `false` untuk sprite yang diputar scene-nya sendiri, misalnya saat berbaring. Atur sebelum
## `setup()`.
var faces_camera: bool = true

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


## Oktan terdekat (0-7) dari arah di layar.
static func get_octant(direction: Vector2) -> int:
	return wrapi(roundi(direction.angle() / OCTANT_ANGLE), 0, 8)


static func get_facing(direction: Vector2) -> Facing:
	return OCTANT_TO_FACING[get_octant(direction)]


func _process(delta: float) -> void:
	if _has_overworld_sheet and _state == State.IDLE:
		_anim_time += delta * IDLE_FPS
		_show_overworld_frame()
	elif _is_sheet_idle and _sheet_idle_fps > 0.0:
		_anim_time += delta * _sheet_idle_fps
		frame = int(_facing) * _walk_frames + int(_anim_time) % _walk_frames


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

	frame = 0
	_set_mirrored(false)
	_has_overworld_sheet = uses_overworld_sheet and _load_overworld_sheet(assets, sprite_data, frame_size)
	if _has_overworld_sheet:
		return
	_proportion = _read_proportion(sprite_data)
	var path: String = DataManager.read_string(assets, "sprite_sheet", "")
	texture = TextureFallback.load_sprite_sheet(
		path,
		Vector2i(frame_size, frame_size),
		_walk_frames,
		DIRECTION_ROWS,
		DataManager.read_color(sprite_data, "placeholder_color", Color.MAGENTA))
	hframes = _walk_frames
	vframes = DIRECTION_ROWS
	_apply_lit_material(path)
	_apply_size(frame_size)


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
		reach = -SEATED_REACH
	elif facing in [Facing.RIGHT, Facing.DOWN_RIGHT, Facing.UP_RIGHT]:
		reach = SEATED_REACH
	texture = ImageTexture.create_from_image(_bend_legs(standing, reach))
	_has_overworld_sheet = false
	_is_sheet_idle = false
	_set_mirrored(false)
	# Normal map-nya mengikuti susunan sheet, jadi tidak berlaku untuk pose yang baru disusun ini.
	_apply_lit_material()
	frame = 0
	hframes = 1
	vframes = 1
	var seat_row: int = (SEATED_HIP_ROW + SEATED_THIGH_HEIGHT) * frame_size.y / 128
	offset.y = seat_row - texture.get_height() * 0.5 - position.y / pixel_size


## Kaki dimajukan sejauh `reach` piksel, dan pahanya mengisi celah ke badan. Yang menghadap lurus
## tidak digambar kakinya: dari depan tertutup dudukan dan meja.
static func _bend_legs(standing: Image, reach: int) -> Image:
	var width: int = standing.get_width()
	var height: int = standing.get_height()
	var hip: int = SEATED_HIP_ROW * height / 128
	var knee: int = hip + SEATED_THIGH_HEIGHT * height / 128
	if reach == 0:
		return standing.get_region(Rect2i(0, 0, width, knee))
	var extra: int = SEATED_SHIN_EXTRA * height / 128
	var seated: Image = Image.create(width, height + extra, false, standing.get_format())
	seated.blend_rect(
		standing, Rect2i(0, knee, width, height - knee), Vector2i(reach, knee + extra))
	for row: int in extra:
		seated.blend_rect(standing, Rect2i(0, knee, width, 1), Vector2i(reach, knee + row))
	var thigh: Rect2i = Rect2i(0, hip, width, knee - hip)
	for step: int in absi(reach) + 1:
		seated.blend_rect(standing, thigh, Vector2i(signi(reach) * step, hip))
	seated.blend_rect(standing, Rect2i(0, 0, width, hip), Vector2i.ZERO)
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


static func _read_proportion(sprite_data: Dictionary) -> Vector2:
	if not sprite_data.has("proportion"):
		return Vector2.ONE
	var values: Array = DataManager.read_array(sprite_data, "proportion")
	if values.size() != 2:
		push_warning("proportion harus berisi [lebar, tinggi].")
		return Vector2.ONE
	return Vector2(float(values[0]), float(values[1]))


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
		path, Vector2i(frame_size, frame_size), grid.x, grid.y, Color.MAGENTA)
	hframes = grid.x
	vframes = grid.y
	_frames_per_direction = maxi(1, grid.x * grid.y / OVERWORLD_DIRECTIONS)
	_read_state_frames(sprite_data)
	_walk_frames = _state_frames[State.WALK].size()
	_apply_lit_material(path)
	_apply_size(frame_size)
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
	if _state == State.RUN and is_straight and _mirrors_straight_run:
		var stride: int = int(_anim_time) % MIRRORED_RUN_COLUMNS.size()
		_set_mirrored(stride >= MIRRORED_RUN_START)
		step = mini(MIRRORED_RUN_COLUMNS[stride], frames.size() - 1)
	elif _state == State.RUN and is_straight:
		step = mini(STRAIGHT_RUN_COLUMNS[step % STRAIGHT_RUN_COLUMNS.size()], frames.size() - 1)
	frame = direction * _frames_per_direction + frames[step]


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
	material_override = _lit_material


func _set_mirrored(is_mirrored: bool) -> void:
	flip_h = is_mirrored
	if _lit_material != null:
		_lit_material.set_shader_parameter("is_mirrored", is_mirrored)


func _apply_size(frame_size: int) -> void:
	pixel_size = WORLD_PIXEL_SIZE * display_scale
	_stand_height = frame_size * pixel_size * 0.5
	reset_stride()
