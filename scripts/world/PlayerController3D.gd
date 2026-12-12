class_name PlayerController3D
extends CharacterBody3D
## Karakter utama di field: gerakan 8-arah, animasi spritesheet, dan laporan posisi via EventBus.
##
## Statistik gerak dan data sprite dibaca dari `data/json/characters.json` lewat DataManager
## saat `setup()` dipanggil oleh scene map. Sebelum itu physics dimatikan.

const OCTANT_ANGLE: float = TAU / 8.0
## Oktan sudut layar (0 = kanan, berputar searah jarum jam karena sumbu Y layar ke bawah) -> Facing.
const OCTANT_TO_FACING: Array[CharacterSprite3D.Facing] = [
	CharacterSprite3D.Facing.RIGHT, CharacterSprite3D.Facing.DOWN_RIGHT,
	CharacterSprite3D.Facing.DOWN, CharacterSprite3D.Facing.DOWN_LEFT,
	CharacterSprite3D.Facing.LEFT, CharacterSprite3D.Facing.UP_LEFT,
	CharacterSprite3D.Facing.UP, CharacterSprite3D.Facing.UP_RIGHT,
]

var character_id: String = ""
var facing: CharacterSprite3D.Facing = CharacterSprite3D.Facing.DOWN

var _walk_speed: float = 0.0
var _run_multiplier: float = 1.0
var _gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity", 9.8)

@onready var _sprite: CharacterSprite3D = %Sprite


func _ready() -> void:
	set_physics_process(false)
	EventBus.dialogue_started.connect(_on_event_bus_dialogue_started)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)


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

	if is_moving:
		_sprite.advance_walk(facing, delta * speed_scale)
		EventBus.player_moved.emit(global_position)
	else:
		_sprite.show_idle(facing)


## Memuat data karakter dari DataManager lalu mengaktifkan kontrol.
func setup(new_character_id: String) -> void:
	character_id = new_character_id
	var data: Dictionary = DataManager.get_character(character_id)
	var movement: Dictionary = DataManager.read_dict(data, "field_movement")
	_walk_speed = DataManager.read_float(movement, "walk_speed", 0.0)
	_run_multiplier = DataManager.read_float(movement, "run_multiplier", 1.0)
	_sprite.setup(data)
	_sprite.show_idle(facing)
	set_physics_process(true)


func _on_event_bus_dialogue_started(_dialogue_id: String) -> void:
	set_physics_process(false)
	velocity = Vector3.ZERO
	_sprite.show_idle(facing)


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	set_physics_process(not character_id.is_empty())
