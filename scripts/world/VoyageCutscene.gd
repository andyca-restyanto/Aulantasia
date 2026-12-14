class_name VoyageCutscene
extends SailingCutscene
## Pelayaran menyusuri sungai: kapal terus melaju, sementara air dan tepian sungainya ikut bergeser.
##
## Dengan `dialogue_id`, pelayarannya berjalan sampai dialognya selesai, dan aksi `change_scene` di
## akhir dialog itu yang memindahkan scene; `target_scene_path` hanya dipakai bila dialognya tidak
## bisa diputar. Tanpa `dialogue_id`, pelayarannya selesai sendiri setelah `sail_seconds` dan bisa
## dilewati pemain. Cadangan ikut tampil; yang menunggu di bar markas hanya ikut di pelayaran
## berdialog, karena mereka masih berbicara di sana.

@export var dialogue_id: String = ""
## Scene ini bukan map, jadi lagunya harus diminta sendiri.
@export var bgm_track: String = ""
@export_range(0.1, 5.0, 0.1, "suffix:m/s") var sail_speed: float = 1.4

## `Vector3.LEFT` ke hilir (Misstown), `Vector3.RIGHT` ke hulu (Brindle).
var _heading: Vector3 = Vector3.LEFT

@onready var _sea: Node3D = %Sea
@onready var _sea_offset: float = _sea.position.x - _ship_start.x


func _ready() -> void:
	super()
	if not bgm_track.is_empty():
		AudioManager.play_bgm(bgm_track)
	if dialogue_id.is_empty():
		return
	_skip_label.hide()
	if GameState.can_trigger_dialogue(dialogue_id):
		# Menunggu DialogueBox siap menerima sinyal.
		EventBus.dialogue_requested.emit.call_deferred(dialogue_id)
	else:
		_leave(skip_fade_seconds)


func _process(delta: float) -> void:
	_elapsed += delta
	_place(0.0)
	if dialogue_id.is_empty() and _elapsed >= sail_seconds - fade_seconds:
		_leave(fade_seconds)


## Selama ada dialog, tombolnya milik DialogueBox.
func _unhandled_input(event: InputEvent) -> void:
	if dialogue_id.is_empty():
		super(event)


func _get_passengers() -> Array[String]:
	var passengers: Array[String] = super() + GameState.reserve_party
	if not dialogue_id.is_empty():
		passengers += GameState.waiting_party
	return passengers


func _place(_progress: float) -> void:
	var sway: float = _elapsed * bob_speed
	var center: Vector3 = _ship_start + _heading * sail_speed * _elapsed
	_ship.position = center + Vector3.UP * sin(sway) * bob_height
	_ship.rotation_degrees = Vector3(
		sin(sway * 0.8) * roll_degrees, 180.0 if _heading == Vector3.LEFT else 0.0,
		cos(sway) * roll_degrees * 0.6)
	# Airnya ikut bergeser supaya tepinya tidak pernah kelihatan.
	_sea.position.x = center.x + _sea_offset
	_camera.position = center + _camera_start - _ship_start
	_camera.look_at(center + look_start)
