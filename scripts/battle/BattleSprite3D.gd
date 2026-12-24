class_name BattleSprite3D
extends CharacterSprite3D
## Sprite petarung di arena. Bila datanya punya `assets.battle_sheet`, kuda-kuda dan ayunan
## senjatanya dimainkan dari sheet itu; urutan framenya ada di `battle_sprite`. Petarung lain
## memakai frame diam dan melangkah dari `sprite_sheet` seperti biasa.
##
## Susunannya 4x3 frame kecuali `battle_sprite` menulis `hframes` dan `vframes`.
## `battle_sprite.proportion` (`[lebar, tinggi]`, opsional) memperbesarnya, mis. untuk boss raksasa.
## Battle sheet hanya menggambar satu arah (menghadap lawan), jadi arah sebaliknya dicerminkan.

const SHEET_COLUMNS: int = 4
const SHEET_ROWS: int = 3
## Urutan frame di `strike`: mengayun, lalu kena. Serangan ganda memakai frame setelahnya.
const SWING_STAGE: int = 0
const IMPACT_STAGE: int = 1
## Lama ancang-ancang agar semua framenya sempat terlihat.
const WINDUP_SECONDS: float = 0.34
const FOLLOW_THROUGH_SECONDS: float = 0.14

var _data: Dictionary = {}
var _has_battle_sheet: bool = false
var _grid: Vector2i = Vector2i(SHEET_COLUMNS, SHEET_ROWS)
## Arah mendatar gambar aslinya: -1 ke kiri (party), 1 ke kanan (musuh).
var _drawn_direction: int = -1
var _stance_frames: Array[int] = []
var _windup_frames: Array[int] = []
var _strike_frames: Array[int] = []
## Pose merapal, opsional; tanpa ini petarung merapal dari kuda-kudanya.
var _cast_frames: Array[int] = []
var _recover_frame: int = 0
var _stance_fps: float = 0.0
var _stance_time: float = 0.0
var _is_in_stance: bool = false
## `true` sejak mengayun sampai `show_recovery()`.
var _is_striking: bool = false
var _frame_tween: Tween


func _init() -> void:
	# Sheet overworld tanpa senjata, jadi tidak dipakai untuk bertarung.
	uses_overworld_sheet = false


func _process(delta: float) -> void:
	if not _has_battle_sheet:
		super(delta)
	elif _is_in_stance and not _stance_frames.is_empty():
		_stance_time += delta * _stance_fps
		frame = _stance_frames[int(_stance_time) % _stance_frames.size()]


func setup(data: Dictionary) -> void:
	_data = data
	_apply_rendering()
	_has_battle_sheet = _load_battle_sheet()
	if not _has_battle_sheet:
		super(data)


func has_battle_sheet() -> bool:
	return _has_battle_sheet


func show_idle(facing: Facing) -> void:
	if not _has_battle_sheet:
		super(facing)
		return
	_stop_frames()
	_face(facing)
	_is_striking = false
	_is_in_stance = true


## Selama melesat badannya sudah bersiap mengayun.
func advance_walk(facing: Facing, delta: float, is_running: bool = false) -> void:
	if not _has_battle_sheet:
		super(facing, delta, is_running)
		return
	_stop_frames()
	_face(facing)
	frame = _windup_frames[0]


func show_step(facing: Facing) -> void:
	if not _has_battle_sheet:
		super(facing)
		return
	show_strike(facing, IMPACT_STAGE)


## Memainkan semua frame ancang-ancang selama `seconds`.
func show_windup(facing: Facing, seconds: float) -> void:
	if not _has_battle_sheet:
		super.show_idle(facing)
		return
	_stop_frames()
	_face(facing)
	_play_frames(_windup_frames, seconds)


## Memainkan pose merapal selama `seconds` lalu menahan frame terakhirnya sampai `show_idle()`.
func show_cast(facing: Facing, seconds: float) -> void:
	if not _has_battle_sheet or _cast_frames.is_empty():
		return
	_stop_frames()
	_face(facing)
	_play_frames(_cast_frames, seconds)


## `stage` melewati frame terakhir akan berhenti di frame terakhir.
func show_strike(facing: Facing, stage: int) -> void:
	if not _has_battle_sheet:
		super.show_step(facing)
		return
	_stop_frames()
	_face(facing)
	_is_striking = true
	frame = _strike_frames[mini(stage, _strike_frames.size() - 1)]


## Gerak lanjutan setelah kena, lalu kembali bersiap. `false` bila tidak sedang menyerang dengan
## battle sheet.
func show_recovery() -> bool:
	if not _is_striking:
		return false
	_stop_frames()
	_is_striking = false
	var frames: Array[int] = [_strike_frames.back(), _recover_frame]
	_play_frames(frames, FOLLOW_THROUGH_SECONDS * frames.size())
	return true


## Berganti ke sheet jalan 8 arah (tetap bersenjata), untuk berlari meninggalkan arena.
func use_walking_sheet() -> void:
	if not _has_battle_sheet:
		return
	_stop_frames()
	_has_battle_sheet = false
	super.setup(_data)


func _load_battle_sheet() -> bool:
	var assets: Dictionary = DataManager.read_dict(_data, "assets")
	if not assets.has("battle_sheet"):
		return false
	var path: String = DataManager.read_string(assets, "battle_sheet", "")
	if not ResourceLoader.exists(path, "Texture2D"):
		push_warning("BattleSprite3D: '%s' belum ada, memakai sheet jalan." % path)
		return false
	var frames: Dictionary = DataManager.read_dict(_data, "battle_sprite")
	_grid = read_grid(frames, Vector2i(SHEET_COLUMNS, SHEET_ROWS))
	_stance_frames = _read_frames(frames, "stance")
	_windup_frames = _read_frames(frames, "windup")
	_strike_frames = _read_frames(frames, "strike")
	_cast_frames.clear()
	if frames.has("cast"):
		_cast_frames = _read_frames(frames, "cast")
	if _stance_frames.is_empty() or _windup_frames.is_empty() or _strike_frames.is_empty():
		push_warning("BattleSprite3D: urutan frame '%s' belum lengkap." % path)
		return false
	_recover_frame = _clamp_frame(DataManager.read_int(frames, "recover", 0))
	_stance_fps = DataManager.read_float(frames, "stance_fps", 0.0)
	# Tiap petarung mulai dari titik berbeda, supaya napasnya tidak serempak.
	_stance_time = randf() * _stance_frames.size()
	_drawn_direction = signi(DataManager.read_int(frames, "drawn_direction", -1))

	var frame_size: int = DataManager.read_int(
		DataManager.read_dict(_data, "field_sprite"), "frame_size", 128)
	frame = 0
	texture = TextureFallback.load_sprite_sheet(
		path, Vector2i(frame_size, frame_size), _grid.x, _grid.y, Color.MAGENTA)
	hframes = _grid.x
	vframes = _grid.y
	_pixel_ratio = TextureFallback.get_frame_size(texture, hframes) / STANDARD_FRAME
	_apply_lit_material(path)
	_proportion = _read_proportion(frames)
	_apply_size()
	return true


func _read_frames(data: Dictionary, key: String) -> Array[int]:
	var frames: Array[int] = []
	for value: Variant in DataManager.read_array(data, key):
		if value is float or value is int:
			frames.append(_clamp_frame(int(value)))
	return frames


func _clamp_frame(index: int) -> int:
	return clampi(index, 0, _grid.x * _grid.y - 1)


## Battle sheet hanya punya satu arah, jadi lurus ke atas atau ke bawah mempertahankan arah
## hadap terakhir: target yang tepat di depan atau di belakang tidak membuatnya berbalik badan.
func _face(facing: Facing) -> void:
	match facing:
		Facing.LEFT, Facing.UP_LEFT, Facing.DOWN_LEFT:
			_set_mirrored(_drawn_direction != -1)
		Facing.RIGHT, Facing.UP_RIGHT, Facing.DOWN_RIGHT:
			_set_mirrored(_drawn_direction != 1)


func _play_frames(frames: Array[int], seconds: float) -> void:
	_frame_tween = create_tween()
	for index: int in frames:
		_frame_tween.tween_callback(set_frame.bind(index))
		_frame_tween.tween_interval(seconds / frames.size())


func _stop_frames() -> void:
	_is_in_stance = false
	if _frame_tween != null:
		_frame_tween.kill()
