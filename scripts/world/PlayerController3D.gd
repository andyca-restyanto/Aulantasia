class_name PlayerController3D
extends CharacterBody3D
## Karakter utama di field: gerakan 8-arah, animasi spritesheet, dan laporan posisi via EventBus.
##
## Statistik gerak dan data sprite dibaca dari `data/json/characters.json` lewat DataManager
## saat `setup()` dipanggil oleh scene map. Sebelum itu physics dimatikan.

enum Facing { DOWN, DOWN_LEFT, LEFT, UP_LEFT, UP, UP_RIGHT, RIGHT, DOWN_RIGHT }

## Jumlah baris arah di spritesheet field; urutan baris mengikuti enum Facing.
const DIRECTION_ROWS: int = 8
## Skala dunia: 1 unit 3D = 128 px sprite (satu frame standar).
const SPRITE_PIXEL_SIZE: float = 1.0 / 128.0
const OCTANT_ANGLE: float = TAU / 8.0
## Oktan sudut layar (0 = kanan, berputar searah jarum jam karena sumbu Y layar ke bawah) -> Facing.
const OCTANT_TO_FACING: Array[Facing] = [
	Facing.RIGHT, Facing.DOWN_RIGHT, Facing.DOWN, Facing.DOWN_LEFT,
	Facing.LEFT, Facing.UP_LEFT, Facing.UP, Facing.UP_RIGHT,
]

var character_id: String = ""
var facing: Facing = Facing.DOWN

var _walk_speed: float = 0.0
var _run_multiplier: float = 1.0
var _walk_frames: int = 1
var _anim_fps: float = 0.0
var _anim_time: float = 0.0
var _gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity", 9.8)

@onready var _sprite: Sprite3D = %Sprite


func _ready() -> void:
	set_physics_process(false)


func _physics_process(delta: float) -> void:
	var input_vector: Vector2 = Input.get_vector(&"move_left", &"move_right", &"move_up", &"move_down")
	var move_direction: Vector2 = Vector2.ZERO
	if not input_vector.is_zero_approx():
		# Analog stick pun dikunci ke 8 arah agar terasa seperti JRPG klasik.
		var octant: int = wrapi(roundi(input_vector.angle() / OCTANT_ANGLE), 0, 8)
		move_direction = Vector2.from_angle(octant * OCTANT_ANGLE)
		facing = OCTANT_TO_FACING[octant]

	var is_moving: bool = not move_direction.is_zero_approx()
	var speed_scale: float = _run_multiplier if Input.is_action_pressed(&"run") else 1.0

	# Kamera tidak berotasi di sumbu Y, jadi "atas" di layar = -Z di dunia.
	velocity.x = move_direction.x * _walk_speed * speed_scale
	velocity.z = move_direction.y * _walk_speed * speed_scale
	if is_on_floor():
		velocity.y = 0.0
	else:
		velocity.y -= _gravity * delta
	move_and_slide()

	_update_animation(delta * speed_scale, is_moving)
	if is_moving:
		EventBus.player_moved.emit(global_position)


## Memuat data karakter dari DataManager lalu mengaktifkan kontrol.
func setup(new_character_id: String) -> void:
	character_id = new_character_id
	var data: Dictionary = DataManager.get_character(character_id)
	var movement: Dictionary = DataManager.read_dict(data, "field_movement")
	_walk_speed = DataManager.read_float(movement, "walk_speed", 0.0)
	_run_multiplier = DataManager.read_float(movement, "run_multiplier", 1.0)
	var assets: Dictionary = DataManager.read_dict(data, "assets")
	_apply_sprite(
		DataManager.read_string(assets, "sprite_sheet", ""),
		DataManager.read_dict(data, "field_sprite"))
	_update_animation(0.0, false)
	set_physics_process(true)


func _apply_sprite(sheet_path: String, sprite_data: Dictionary) -> void:
	var frame_size: int = DataManager.read_int(sprite_data, "frame_size", 128)
	_walk_frames = maxi(1, DataManager.read_int(sprite_data, "walk_frames", 1))
	_anim_fps = DataManager.read_float(sprite_data, "anim_fps", 0.0)
	var texture: Texture2D = TextureFallback.load_sprite_sheet(
		sheet_path,
		Vector2i(frame_size, frame_size),
		_walk_frames,
		DIRECTION_ROWS,
		DataManager.read_color(sprite_data, "placeholder_color", Color.MAGENTA))

	_sprite.frame = 0
	_sprite.texture = texture
	_sprite.hframes = _walk_frames
	_sprite.vframes = DIRECTION_ROWS
	_sprite.pixel_size = SPRITE_PIXEL_SIZE
	# Sprite di-center; naikkan setengah tinggi frame agar kaki menapak di origin.
	_sprite.position.y = frame_size * SPRITE_PIXEL_SIZE * 0.5


func _update_animation(delta: float, is_moving: bool) -> void:
	var column: int = 0
	if is_moving and _walk_frames > 1:
		_anim_time += delta * _anim_fps
		column = int(_anim_time) % _walk_frames
	else:
		_anim_time = 0.0
	_sprite.frame = int(facing) * _walk_frames + column
