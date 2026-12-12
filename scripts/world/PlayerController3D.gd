class_name PlayerController3D
extends CharacterBody3D
## Karakter utama di field: gerakan 8-arah, animasi spritesheet, interaksi dengan objek terdekat,
## dan laporan posisi via EventBus.
##
## Statistik gerak dan data sprite dibaca dari `data/json/characters.json` lewat DataManager
## saat `setup()` dipanggil oleh scene map. Sebelum itu physics dimatikan.

## Arah hadap saat map dimuat, lalu mengikuti gerakan.
@export var facing: CharacterSprite3D.Facing = CharacterSprite3D.Facing.DOWN

var character_id: String = ""

var _walk_speed: float = 0.0
var _run_multiplier: float = 1.0
var _is_in_dialogue: bool = false
## Objek yang dipakai bila pemain menekan `interact`; `null` jika tidak ada.
var _interaction_target: Interactable
var _gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity", 9.8)

@onready var _sprite: CharacterSprite3D = %Sprite
@onready var _interaction_area: Area3D = %InteractionArea


func _ready() -> void:
	set_physics_process(false)
	EventBus.dialogue_started.connect(_on_event_bus_dialogue_started)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)


func _physics_process(delta: float) -> void:
	var input_vector: Vector2 = Input.get_vector(&"move_left", &"move_right", &"move_up", &"move_down")
	var move_direction: Vector2 = Vector2.ZERO
	if not input_vector.is_zero_approx():
		# Analog stick pun dikunci ke 8 arah agar terasa seperti JRPG klasik.
		var octant: int = CharacterSprite3D.get_octant(input_vector)
		move_direction = Vector2.from_angle(octant * CharacterSprite3D.OCTANT_ANGLE)
		facing = CharacterSprite3D.OCTANT_TO_FACING[octant]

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
	_set_interaction_target(_find_interaction_target())


func _unhandled_input(event: InputEvent) -> void:
	if _interaction_target != null and event.is_action_pressed(&"interact"):
		get_viewport().set_input_as_handled()
		_interaction_target.interact(global_position)


## Memuat data karakter dari DataManager lalu mengaktifkan kontrol.
func setup(new_character_id: String) -> void:
	character_id = new_character_id
	var data: Dictionary = DataManager.get_character(character_id)
	var movement: Dictionary = DataManager.read_dict(data, "field_movement")
	_walk_speed = DataManager.read_float(movement, "walk_speed", 0.0)
	_run_multiplier = DataManager.read_float(movement, "run_multiplier", 1.0)
	_sprite.setup(data)
	_sprite.show_idle(facing)
	set_physics_process(not _is_in_dialogue)


func _find_interaction_target() -> Interactable:
	var nearest: Interactable = null
	var nearest_distance: float = INF
	for area: Area3D in _interaction_area.get_overlapping_areas():
		var candidate: Interactable = area as Interactable
		if candidate == null or not candidate.is_available():
			continue
		var distance: float = global_position.distance_squared_to(candidate.global_position)
		if distance < nearest_distance:
			nearest = candidate
			nearest_distance = distance
	return nearest


func _set_interaction_target(target: Interactable) -> void:
	if target == _interaction_target:
		return
	if _interaction_target != null:
		_interaction_target.set_highlighted(false)
	_interaction_target = target
	if target != null:
		target.set_highlighted(true)
	EventBus.interaction_prompt_changed.emit("" if target == null else target.get_prompt())


func _on_event_bus_dialogue_started(_dialogue_id: String) -> void:
	_is_in_dialogue = true
	set_physics_process(false)
	velocity = Vector3.ZERO
	_set_interaction_target(null)
	_sprite.show_idle(facing)


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	_is_in_dialogue = false
	set_physics_process(not character_id.is_empty())
