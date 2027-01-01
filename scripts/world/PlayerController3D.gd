class_name PlayerController3D
extends CharacterBody3D
## Karakter utama di field: gerakan 8-arah, animasi spritesheet, interaksi dengan objek terdekat,
## dan laporan posisi via EventBus.
##
## Statistik gerak dan data sprite dibaca dari `data/json/characters.json` lewat DataManager
## saat `setup()` dipanggil oleh scene map. Sebelum itu physics dimatikan.

## Di bawah kecepatan ini karakter dianggap berhenti.
const STOP_SPEED: float = 0.15

## Arah hadap saat map dimuat, lalu mengikuti gerakan.
@export var facing: CharacterSprite3D.Facing = CharacterSprite3D.Facing.DOWN

## Skala tampilan karakter; di bawah 1 untuk World Map. Kecepatan dan ayunannya ikut mengecil.
@export_range(0.2, 1.0, 0.05) var miniature_scale: float = 1.0

@export_group("Rasa Gerak")
## Seberapa cepat kecepatan mengejar tujuannya; makin besar makin langsung.
@export_range(1.0, 40.0, 0.5) var acceleration: float = 11.0
@export_range(1.0, 40.0, 0.5) var deceleration: float = 15.0
## Arah hadap berputar lewat arah-arah di antaranya, tidak melompat.
@export_range(90.0, 2000.0, 10.0, "suffix:°/s") var turn_speed_degrees: float = 900.0

@export_group("Ayunan Langkah")
@export_range(0.0, 0.3, 0.005) var walk_bob_height: float = 0.03
@export_range(0.0, 0.3, 0.005) var run_bob_height: float = 0.075
@export_range(0.0, 0.3, 0.005) var walk_squash: float = 0.02
@export_range(0.0, 0.3, 0.005) var run_squash: float = 0.05

var character_id: String = ""
## `false` selama pemain dikunci adegan di luar dialog (lihat BedSleeper).
var is_controllable: bool = true:
	set(value):
		is_controllable = value
		if not value and not character_id.is_empty():
			_halt()
		_refresh_control()

var _walk_speed: float = 0.0
var _run_multiplier: float = 1.0
## Sudut hadap di layar sekarang dan yang dituju (radian, 0 = kanan, searah jarum jam).
var _heading: float = 0.0
var _target_heading: float = 0.0
var _is_in_dialogue: bool = false
var _is_running_to_point: bool = false
## Objek yang dipakai bila pemain menekan `interact`; `null` jika tidak ada.
var _interaction_target: Interactable
var _gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity", 9.8)

@onready var _sprite: CharacterSprite3D = %Sprite
@onready var _interaction_area: Area3D = %InteractionArea
@onready var _run_dust: GPUParticles3D = %RunDust


func _ready() -> void:
	set_physics_process(false)
	_heading = CharacterSprite3D.OCTANT_TO_FACING.find(facing) * CharacterSprite3D.OCTANT_ANGLE
	_target_heading = _heading
	EventBus.dialogue_started.connect(_on_event_bus_dialogue_started)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)
	EventBus.controls_changed.connect(_announce_interaction_prompt)


func _physics_process(delta: float) -> void:
	var input_vector: Vector2 = Input.get_vector(&"move_left", &"move_right", &"move_up", &"move_down")
	var move_direction: Vector2 = Vector2.ZERO
	if not input_vector.is_zero_approx():
		# Analog stick pun dikunci ke 8 arah agar terasa seperti JRPG klasik.
		var octant: int = CharacterSprite3D.get_octant(input_vector)
		_target_heading = octant * CharacterSprite3D.OCTANT_ANGLE
		move_direction = Vector2.from_angle(_target_heading)
	_turn(delta)

	var has_input: bool = not move_direction.is_zero_approx()
	var is_run_held: bool = Input.is_action_pressed(&"run")
	var speed_scale: float = _run_multiplier if is_run_held else 1.0

	# Kamera tidak berotasi di sumbu Y, jadi "atas" di layar = -Z di dunia.
	var target_velocity: Vector2 = move_direction * _walk_speed * speed_scale
	var ground_velocity: Vector2 = Vector2(velocity.x, velocity.z)
	# Smoothing independen frame-rate.
	ground_velocity = ground_velocity.lerp(
		target_velocity, 1.0 - exp(-(acceleration if has_input else deceleration) * delta))
	if not has_input and ground_velocity.length() < STOP_SPEED:
		ground_velocity = Vector2.ZERO
	velocity.x = ground_velocity.x
	velocity.z = ground_velocity.y
	if is_on_floor():
		velocity.y = 0.0
	else:
		velocity.y -= _gravity * delta
	move_and_slide()

	if ground_velocity.is_zero_approx():
		_stop_animation()
	else:
		_animate_stride(ground_velocity.length(), delta)
		EventBus.player_moved.emit(global_position)
	_run_dust.emitting = (
		has_input and is_run_held and is_on_floor()
		and get_real_velocity().length() > _walk_speed * 0.5)
	_set_interaction_target(_find_interaction_target())


func _unhandled_input(event: InputEvent) -> void:
	if _interaction_target != null and event.is_action_pressed(&"interact"):
		get_viewport().set_input_as_handled()
		_face_target()
		_interaction_target.interact(global_position)


## Memuat data karakter dari DataManager lalu mengaktifkan kontrol.
func setup(new_character_id: String) -> void:
	character_id = new_character_id
	var data: Dictionary = DataManager.get_character(character_id)
	var movement: Dictionary = DataManager.read_dict(data, "field_movement")
	_walk_speed = DataManager.read_float(movement, "walk_speed", 0.0) * miniature_scale
	_run_multiplier = DataManager.read_float(movement, "run_multiplier", 1.0)
	_sprite.display_scale = miniature_scale
	_sprite.setup(data)
	_run_dust.scale = Vector3.ONE * miniature_scale
	_stop_animation()
	_refresh_control()


func get_sprite() -> CharacterSprite3D:
	return _sprite


## `true` selama `run_to()` menggerakkannya.
func is_running_to_point() -> bool:
	return _is_running_to_point


## Langsung menghadap ke satu arah tanpa berputar.
func look(new_facing: CharacterSprite3D.Facing) -> void:
	_target_heading = (
		CharacterSprite3D.OCTANT_TO_FACING.find(new_facing) * CharacterSprite3D.OCTANT_ANGLE)
	_heading = _target_heading
	_turn(0.0)
	_stop_animation()


## Berlari lurus ke `destination` tanpa input pemain, untuk adegan. Selesai saat sampai. Panggil
## selama pemain terkunci (dialog atau `is_controllable = false`).
func run_to(destination: Vector3, speed: float) -> void:
	var goal: Vector3 = Vector3(destination.x, global_position.y, destination.z)
	var direction: Vector3 = goal - global_position
	if direction.is_zero_approx():
		return
	_target_heading = Vector2(direction.x, direction.z).angle()
	var last_step: Array[float] = [0.0]
	var seconds: float = direction.length() / speed
	var start: Vector3 = global_position
	var tween: Tween = create_tween()
	tween.tween_method(func(elapsed: float) -> void:
		var delta: float = elapsed - last_step[0]
		last_step[0] = elapsed
		global_position = start.lerp(goal, elapsed / seconds)
		_turn(delta)
		_animate_stride(speed, delta), 0.0, seconds, seconds)
	_is_running_to_point = true
	await tween.finished
	_is_running_to_point = false
	_stop_animation()


## Menoleh ke orang yang diajak bicara. Benda (peti, papan) tidak membuatnya berbalik.
func _face_target() -> void:
	var npc: NPCInteractable = _interaction_target as NPCInteractable
	var is_person: bool = npc != null and not npc.npc_id.is_empty()
	if not is_person and not _interaction_target is WaitingActorBody:
		return
	var direction: Vector3 = _interaction_target.global_position - global_position
	look(CharacterSprite3D.get_facing(Vector2(direction.x, direction.z)))


## Berhenti di tempat dan melepas objek yang sedang disorot.
func _halt() -> void:
	velocity = Vector3.ZERO
	_set_interaction_target(null)
	_run_dust.emitting = false
	_heading = _target_heading
	_turn(0.0)
	_stop_animation()


func _refresh_control() -> void:
	set_physics_process(
		is_controllable and not _is_in_dialogue and not character_id.is_empty())


func _turn(delta: float) -> void:
	_heading = rotate_toward(_heading, _target_heading, deg_to_rad(turn_speed_degrees) * delta)
	facing = CharacterSprite3D.get_facing(Vector2.from_angle(_heading))


## Irama langkah dan besar ayunan mengikuti kecepatan, dari diam sampai berlari penuh.
func _animate_stride(speed: float, delta: float) -> void:
	if is_zero_approx(_walk_speed):
		return
	var pace: float = speed / _walk_speed
	var walk_weight: float = minf(pace, 1.0)
	var run_weight: float = clampf(inverse_lerp(1.0, maxf(_run_multiplier, 1.01), pace), 0.0, 1.0)
	# Di tengah akselerasi langkahnya melambat; irama larinya diatur CharacterSprite3D.
	_sprite.advance_walk(facing, delta * walk_weight, run_weight > 0.5)
	_sprite.apply_stride(
		lerpf(walk_bob_height * walk_weight, run_bob_height, run_weight) * miniature_scale,
		lerpf(walk_squash * walk_weight, run_squash, run_weight))


func _stop_animation() -> void:
	_sprite.show_idle(facing)
	_sprite.reset_stride()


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
	_announce_interaction_prompt()


func _announce_interaction_prompt() -> void:
	EventBus.interaction_prompt_changed.emit(
		"" if _interaction_target == null else _interaction_target.get_prompt())


func _on_event_bus_dialogue_started(_dialogue_id: String) -> void:
	_is_in_dialogue = true
	set_physics_process(false)
	_halt()


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	_is_in_dialogue = false
	_refresh_control()
