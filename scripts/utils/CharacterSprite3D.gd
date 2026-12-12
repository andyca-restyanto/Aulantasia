class_name CharacterSprite3D
extends Sprite3D
## Sprite karakter 8 arah untuk field dan battle, dikonfigurasi dari entri JSON yang punya
## `assets.sprite_sheet` dan `field_sprite`. Memakai placeholder bila sheet belum ada.

## Urutan nilai = urutan baris di spritesheet.
enum Facing { DOWN, DOWN_LEFT, LEFT, UP_LEFT, UP, UP_RIGHT, RIGHT, DOWN_RIGHT }

const DIRECTION_ROWS: int = 8
const OCTANT_ANGLE: float = TAU / 8.0
## Oktan sudut layar (0 = kanan, berputar searah jarum jam karena sumbu Y layar ke bawah) -> Facing.
const OCTANT_TO_FACING: Array[Facing] = [
	Facing.RIGHT, Facing.DOWN_RIGHT, Facing.DOWN, Facing.DOWN_LEFT,
	Facing.LEFT, Facing.UP_LEFT, Facing.UP, Facing.UP_RIGHT,
]
## Skala dunia: 1 unit 3D = 128 px sprite (satu frame standar).
const WORLD_PIXEL_SIZE: float = 1.0 / 128.0
## Satu putaran animasi jalan = dua langkah (kaki kiri dan kanan).
const STEPS_PER_CYCLE: float = 2.0

## Ukuran sprite dibanding standar; di bawah 1 untuk World Map. Atur sebelum `setup()`.
var display_scale: float = 1.0

var _walk_frames: int = 1
var _anim_fps: float = 0.0
var _anim_time: float = 0.0
## Tinggi pusat sprite saat berdiri, agar kaki menapak di origin.
var _stand_height: float = 0.0


## Oktan terdekat (0-7) dari arah di layar.
static func get_octant(direction: Vector2) -> int:
	return wrapi(roundi(direction.angle() / OCTANT_ANGLE), 0, 8)


static func get_facing(direction: Vector2) -> Facing:
	return OCTANT_TO_FACING[get_octant(direction)]


## Memuat sheet dan parameter animasi dari entri karakter atau musuh.
func setup(data: Dictionary) -> void:
	var assets: Dictionary = DataManager.read_dict(data, "assets")
	var sprite_data: Dictionary = DataManager.read_dict(data, "field_sprite")
	var frame_size: int = DataManager.read_int(sprite_data, "frame_size", 128)
	_walk_frames = maxi(1, DataManager.read_int(sprite_data, "walk_frames", 1))
	_anim_fps = DataManager.read_float(sprite_data, "anim_fps", 0.0)
	_anim_time = 0.0

	frame = 0
	texture = TextureFallback.load_sprite_sheet(
		DataManager.read_string(assets, "sprite_sheet", ""),
		Vector2i(frame_size, frame_size),
		_walk_frames,
		DIRECTION_ROWS,
		DataManager.read_color(sprite_data, "placeholder_color", Color.MAGENTA))
	hframes = _walk_frames
	vframes = DIRECTION_ROWS
	pixel_size = WORLD_PIXEL_SIZE * display_scale
	_stand_height = frame_size * pixel_size * 0.5
	reset_stride()


func show_idle(facing: Facing) -> void:
	_anim_time = 0.0
	frame = int(facing) * _walk_frames


## Frame melangkah diam, dipakai untuk pose menyerang.
func show_step(facing: Facing) -> void:
	frame = int(facing) * _walk_frames + mini(1, _walk_frames - 1)


func advance_walk(facing: Facing, delta: float) -> void:
	_anim_time += delta * _anim_fps
	frame = int(facing) * _walk_frames + int(_anim_time) % _walk_frames


## Ayunan langkah mengikuti animasi jalan: badan terangkat `bob_height` di tengah langkah, lalu
## memendek dan melebar sebesar `squash` (0-1) saat kaki menapak. Kaki tetap di tanah.
func apply_stride(bob_height: float, squash: float) -> void:
	var step_phase: float = _anim_time / _walk_frames * STEPS_PER_CYCLE
	var lift: float = absf(sin(step_phase * PI))
	# 1 saat menapak, -1 di puncak langkah.
	var weight: float = 1.0 - 2.0 * lift
	scale = Vector3(1.0 + squash * weight, 1.0 - squash * weight, 1.0)
	position.y = _stand_height * scale.y + bob_height * lift


func reset_stride() -> void:
	scale = Vector3.ONE
	position.y = _stand_height
