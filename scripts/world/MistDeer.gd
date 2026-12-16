class_name MistDeer
extends StageHorse
## Rusa kabut di cerita Thalion: StageHorse yang bisa terjerat. Selama terjerat ia meronta di tempat,
## juga di tengah dialog, sampai DeerCutscene menenangkannya.
##
## Sheet-nya (`tools/build_deer_sprites.py`) bersusunan sama dengan sheet kuda.

## Meronta: hentakan ke belakang sambil mengayun kepala, lalu diam kelelahan.
const STRUGGLE_SECONDS: Vector2 = Vector2(0.9, 1.5)
const EXHAUSTED_SECONDS: Vector2 = Vector2(1.2, 2.4)
const JERK_SECONDS: float = 0.17
const JERK_DISTANCE: float = 0.07
const JERK_HEIGHT: float = 0.05
const JERK_FRAMES: Array[int] = [FRAME_STAND, FRAME_WALK + 1, FRAME_LOWER, FRAME_WALK + 4]

@export_group("Jerat")
## Terjerat sampai salah satu flag ini menyala. Kosong = tidak pernah terjerat.
@export var freed_by_flags: Array[String] = []
## Jerat di kakinya; hanya tampak bila ia terjerat saat peta dibuka, dan tetap di tanah setelah ia
## lepas.
@export var snare: Node3D

var _is_trapped: bool = false
var _is_struggling: bool = false


func _ready() -> void:
	super()
	# Tetap terjerat di peta ini sampai adegannya melepaskannya sendiri.
	_is_trapped = not freed_by_flags.is_empty() and not freed_by_flags.any(GameState.get_flag)
	if _is_trapped:
		_is_directed = true
		_face(3)
	if snare != null:
		snare.visible = _is_trapped and visible


func _physics_process(delta: float) -> void:
	if _is_trapped:
		_struggle(delta)
	else:
		super(delta)


func take_over() -> void:
	_is_trapped = false
	super()


## Hentakan singkat bergantian dengan diam kelelahan sambil menunduk.
func _struggle(delta: float) -> void:
	if not is_visible_in_tree():
		return
	_state_time += delta
	_time_left -= delta
	if _time_left <= 0.0:
		_is_struggling = not _is_struggling
		_state_time = 0.0
		var range_seconds: Vector2 = STRUGGLE_SECONDS if _is_struggling else EXHAUSTED_SECONDS
		_time_left = randf_range(range_seconds.x, range_seconds.y)
	var column: int = FRAME_LOWER
	var offset: Vector3 = Vector3(0.0, _sprite_height, 0.0)
	if _is_struggling:
		var beat: float = _state_time / JERK_SECONDS
		column = JERK_FRAMES[int(beat) % JERK_FRAMES.size()]
		# Ia menarik badannya menjauhi jerat di kaki depannya.
		var pull: float = absf(sin(beat * PI))
		var away: float = -cos(_octant * CharacterSprite3D.OCTANT_ANGLE)
		offset += Vector3(away * JERK_DISTANCE, JERK_HEIGHT, 0.0) * pull
	_sprite.position = offset
	_sprite.frame_coords.x = column


func _on_event_bus_flag_changed(flag_name: String, value: bool) -> void:
	super(flag_name, value)
	if snare != null and (flag_name == required_flag or flag_name == blocked_by_flag):
		snare.visible = _is_trapped and visible
