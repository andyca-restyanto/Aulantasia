class_name TideGates
extends Node3D
## Teka-teki pasang surut di Galangan Karang. Laut naik dan turun terus menerus. Tiap anak node ini adalah satu
## saluran (StaticBody3D) dengan `Gate` (tabrakan yang menutupnya) dan `Water` (MeshInstance3D).
##
## Saluran biasa hanya bisa dilewati saat surut. Saluran yang punya node `Raft` hanya bisa dilewati saat pasang,
## karena rakitnya baru rata bila terangkat air. Di antaranya semua saluran tertutup. Laut berhenti selama dialog,
## dan `solved_flag` membuka semuanya selamanya.

const LOW_LEVEL: float = 0.36
const HIGH_LEVEL: float = 0.64
const WATER_LOW: float = 0.12
const RAFT_SUNK_Y: float = -0.42
const RAFT_TILT: float = 0.16
const RAFT_FLAT_Y: float = 0.0
## Setengah lebar saluran ditambah badan pemain: yang masih di dalamnya saat menutup didorong ke tepi.
const WASH_REACH: float = 1.5
const WASH_SECONDS: float = 0.35

@export var solved_flag: String = ""
@export_range(4.0, 60.0, 0.5, "suffix:s") var period: float = 16.0
@export var player: PlayerController3D
## Bandul di tiang ukur; naik turun mengikuti laut.
@export var gauge: Node3D
@export_range(0.1, 5.0, 0.05, "suffix:m") var gauge_height: float = 1.3

var _time: float = 0.0
var _gauge_base: float = 0.0
var _is_talking: bool = false
## Tepi saluran (-1 barat, 1 timur) yang terakhir diinjak pemain.
var _last_side: Dictionary[String, float] = {}


func _ready() -> void:
	if gauge != null:
		_gauge_base = gauge.position.y
	EventBus.dialogue_started.connect(func(_id: String) -> void: _is_talking = true)
	EventBus.dialogue_finished.connect(func(_id: String) -> void: _is_talking = false)
	_apply()


func _physics_process(delta: float) -> void:
	if _is_talking:
		return
	_time = fposmod(_time + delta, period)
	_apply()


## Tinggi laut sekarang: 0 surut penuh, 1 pasang penuh. Mulai dari surut.
func get_level() -> float:
	return 0.5 - 0.5 * cos(TAU * _time / period)


func is_open(channel_name: String) -> bool:
	if GameState.get_flag(solved_flag):
		return true
	if get_node(channel_name).has_node("Raft"):
		return get_level() >= HIGH_LEVEL
	return get_level() <= LOW_LEVEL


func _apply() -> void:
	var is_solved: bool = GameState.get_flag(solved_flag)
	if gauge != null:
		gauge.position.y = _gauge_base + gauge_height * (0.0 if is_solved else get_level())
	for child: Node in get_children():
		var channel: Node3D = child as Node3D
		if channel == null:
			continue
		var can_pass: bool = is_open(channel.name)
		_track_player(channel)
		var gate: CollisionShape3D = channel.get_node("Gate")
		if gate.disabled != can_pass:
			gate.set_deferred(&"disabled", can_pass)
			if not can_pass:
				_wash_player(channel)
		var water: Node3D = channel.get_node("Water")
		if channel.has_node("Raft"):
			_float_raft(channel.get_node("Raft"), is_solved)
		else:
			var width: float = smoothstep(WATER_LOW, HIGH_LEVEL, 0.0 if is_solved else get_level())
			water.visible = width > 0.01
			water.scale.x = maxf(width, 0.01)


func _float_raft(raft: Node3D, is_solved: bool) -> void:
	var lift: float = 1.0 if is_solved else smoothstep(LOW_LEVEL * 0.5, HIGH_LEVEL, get_level())
	raft.position.y = lerpf(RAFT_SUNK_Y, RAFT_FLAT_Y, lift)
	raft.rotation.z = lerpf(RAFT_TILT, 0.0, lift)


func _track_player(channel: Node3D) -> void:
	if player == null:
		return
	var offset: float = player.global_position.x - channel.global_position.x
	if absf(offset) >= WASH_REACH:
		_last_side[channel.name] = signf(offset)


## Air datang selagi pemain masih menyeberang: ia terdorong kembali ke tepi asalnya.
func _wash_player(channel: Node3D) -> void:
	if player == null or absf(player.global_position.x - channel.global_position.x) >= WASH_REACH:
		return
	var side: float = _last_side.get(channel.name, -1.0)
	create_tween().tween_property(
		player, "global_position:x", channel.global_position.x + side * (WASH_REACH + 0.1),
		WASH_SECONDS).set_trans(Tween.TRANS_SINE)
	EventBus.field_notice_requested.emit("tide_washed", {})
