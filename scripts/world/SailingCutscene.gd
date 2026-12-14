class_name SailingCutscene
extends Node3D
## Adegan singkat Mistral berlayar menembus kabut laut, antara dermaga Oakhaven dan Gua Pesisir.
## Selesai sendiri atau dilewati pemain, lalu pindah ke `target_scene_path`.
##
## Awak di geladak diambil dari party aktif dan Guest: `helm_character_id` di `%Helm`, sisanya mengisi
## anak-anak `%Crew` berurutan.

@export_file("*.tscn") var target_scene_path: String = ""
## Kunci di `spawns` map tujuan (`maps.json`); kosong = `player_spawn`.
@export var spawn_id: String = ""
@export var helm_character_id: String = ""
@export var crew_facing: CharacterSprite3D.Facing = CharacterSprite3D.Facing.RIGHT

@export_group("Pelayaran")
@export_range(1.0, 60.0, 0.5, "suffix:s") var sail_seconds: float = 9.0
## Titik akhir kapal; awalnya dari posisinya di scene.
@export var sail_end: Vector3 = Vector3(26.0, 0.0, -2.0)
@export_range(0.0, 1.0, 0.01) var bob_height: float = 0.1
@export_range(0.0, 10.0, 0.1, "suffix:°") var roll_degrees: float = 1.6
@export_range(0.1, 5.0, 0.1) var bob_speed: float = 1.5

@export_group("Kamera")
@export var camera_end: Vector3 = Vector3(24.0, 5.0, 18.0)
## Titik yang dilihat kamera, relatif terhadap kapal, di awal dan akhir.
@export var look_start: Vector3 = Vector3(1.0, 2.2, 0.0)
@export var look_end: Vector3 = Vector3(1.0, 3.2, 0.0)

@export_group("Layar Gelap")
@export_range(0.0, 5.0, 0.1, "suffix:s") var fade_seconds: float = 1.2
@export_range(0.0, 2.0, 0.05, "suffix:s") var skip_fade_seconds: float = 0.35

var _elapsed: float = 0.0
var _is_leaving: bool = false

@onready var _ship: Node3D = %Ship
@onready var _camera: Camera3D = %Camera
@onready var _helm: CharacterSprite3D = %Helm
@onready var _crew: Node3D = %Crew
@onready var _fade: ColorRect = %Fade
@onready var _skip_label: Label = %SkipLabel
@onready var _ship_start: Vector3 = _ship.position
@onready var _camera_start: Vector3 = _camera.position


func _ready() -> void:
	_board_crew()
	_fade.modulate.a = 0.0
	_skip_label.text = DataManager.read_string(
		DataManager.get_entry("field_text", "prompts"), "skip", "").format(
			{"button": ControlSettings.get_key_name("interact")})
	_place(0.0)


func _process(delta: float) -> void:
	_elapsed += delta
	_place(minf(_elapsed / sail_seconds, 1.0))
	if _elapsed >= sail_seconds - fade_seconds:
		_leave(fade_seconds)


func _unhandled_input(event: InputEvent) -> void:
	if (
			event.is_action_pressed(&"interact") or event.is_action_pressed(&"ui_accept")
			or event.is_action_pressed(&"ui_cancel")):
		get_viewport().set_input_as_handled()
		_leave(skip_fade_seconds)


func _board_crew() -> void:
	var members: Array[String] = []
	for character_id: String in _get_passengers():
		if character_id != helm_character_id:
			members.append(character_id)
	_seat(_helm, helm_character_id if GameState.is_recruited(helm_character_id) else "")
	for index: int in _crew.get_child_count():
		_seat(
			_crew.get_child(index) as CharacterSprite3D,
			members[index] if index < members.size() else "")


func _get_passengers() -> Array[String]:
	return GameState.active_party + GameState.guest_party


## Posisi sprite di scene = telapak kakinya di geladak.
func _seat(sprite: CharacterSprite3D, character_id: String) -> void:
	sprite.visible = not character_id.is_empty()
	if character_id.is_empty():
		return
	var deck_height: float = sprite.position.y
	sprite.setup(DataManager.get_character(character_id))
	sprite.position.y += deck_height
	sprite.show_idle(crew_facing)


func _place(progress: float) -> void:
	var sway: float = _elapsed * bob_speed
	_ship.position = _ship_start.lerp(sail_end, progress) + Vector3.UP * sin(sway) * bob_height
	_ship.rotation_degrees = Vector3(
		sin(sway * 0.8) * roll_degrees, 0.0, cos(sway) * roll_degrees * 0.6)
	var eased: float = smoothstep(0.0, 1.0, progress)
	_camera.position = _camera_start.lerp(camera_end, eased)
	var focus: Vector3 = _ship_start.lerp(sail_end, progress) + look_start.lerp(look_end, eased)
	_camera.look_at(focus)


func _leave(seconds: float) -> void:
	if _is_leaving:
		return
	_is_leaving = true
	var tween: Tween = create_tween()
	tween.tween_property(_fade, "modulate:a", 1.0, seconds)
	tween.tween_callback(EventBus.scene_change_requested.emit.bind(target_scene_path, spawn_id))
