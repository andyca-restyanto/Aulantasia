class_name VoyageCutscene
extends SailingCutscene
## Pelayaran panjang yang diisi satu dialog: kapal terus melaju ke barat (kiri layar) sampai dialognya
## selesai, dan aksi `change_scene` di akhir dialog itu yang memindahkan scene.
##
## Semua anggota ikut tampil, termasuk yang di cadangan. `target_scene_path` hanya dipakai bila
## dialognya tidak bisa diputar.

@export var dialogue_id: String = ""
## Scene ini bukan map, jadi lagunya harus diminta sendiri.
@export var bgm_track: String = ""
@export_range(0.1, 5.0, 0.1, "suffix:m/s") var sail_speed: float = 1.4

@onready var _sea: Node3D = %Sea
@onready var _sea_offset: float = _sea.position.x - _ship_start.x


func _ready() -> void:
	super()
	_skip_label.hide()
	if not bgm_track.is_empty():
		AudioManager.play_bgm(bgm_track)
	if GameState.can_trigger_dialogue(dialogue_id):
		# Menunggu DialogueBox siap menerima sinyal.
		EventBus.dialogue_requested.emit.call_deferred(dialogue_id)
	else:
		_leave(skip_fade_seconds)


func _process(delta: float) -> void:
	_elapsed += delta
	_place(0.0)


## Tombolnya milik DialogueBox.
func _unhandled_input(_event: InputEvent) -> void:
	pass


func _get_passengers() -> Array[String]:
	return super() + GameState.reserve_party


func _place(_progress: float) -> void:
	var sway: float = _elapsed * bob_speed
	var center: Vector3 = _ship_start + Vector3.LEFT * sail_speed * _elapsed
	_ship.position = center + Vector3.UP * sin(sway) * bob_height
	_ship.rotation_degrees = Vector3(
		sin(sway * 0.8) * roll_degrees, 180.0, cos(sway) * roll_degrees * 0.6)
	# Laut ikut bergeser supaya tepinya tidak pernah kelihatan.
	_sea.position.x = center.x + _sea_offset
	_camera.position = center + _camera_start - _ship_start
	_camera.look_at(center + look_start)
