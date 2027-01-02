class_name CounterweightLifts
extends Node3D
## Teka-teki lift rantai di Lorong Seribu Palu. Tiap anak node ini adalah satu lift dengan `Platform`, `Gate`
## (tabrakan yang menutup jurangnya), dan `Count` (Label3D di atas keranjang).
##
## Sebuah lift rata, dan bisa dilewati, hanya bila keranjangnya seberat pemain beserta bawaannya. Badan
## rombongan dihitung seberat `BODY_WEIGHT` besi, jadi dari sembilan besi di rak hanya membawa tujuh yang pas.
## Pemberat diambil dari rak dan dipindahkan aksi dialog `move_weights`. Jumlahnya tidak disimpan: masuk ke
## peta lagi mengulangnya, kecuali `solved_flag` sudah menyala, yang mengunci semua lift rata selamanya.

const RACK: String = "rack"
const BODY_WEIGHT: int = 1
const HIGH_Y: float = 1.5
const LOW_Y: float = -1.7
const MOVE_SECONDS: float = 0.7

@export var solved_flag: String = ""
@export_range(1, 99) var rack_weights: int = 9

var _carried: int = 0
var _baskets: Dictionary[String, int] = {}
var _notice_place: String = ""


func _ready() -> void:
	for lift: Node in get_children():
		_baskets[lift.name] = 0
	EventBus.weights_move_requested.connect(_on_event_bus_weights_move_requested)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)
	EventBus.flag_changed.connect(_on_event_bus_flag_changed)
	_refresh(true)


func is_level(lift_name: String) -> bool:
	return GameState.get_flag(solved_flag) or _baskets[lift_name] == _carried + BODY_WEIGHT


func _refresh(is_instant: bool = false) -> void:
	for lift_name: String in _baskets:
		var lift: Node = get_node(lift_name)
		var is_open: bool = is_level(lift_name)
		(lift.get_node("Gate") as CollisionShape3D).set_deferred(&"disabled", is_open)
		(lift.get_node("Count") as Label3D).text = str(_baskets[lift_name])
		var height: float = 0.0
		if not is_open:
			height = HIGH_Y if _baskets[lift_name] > _carried + BODY_WEIGHT else LOW_Y
		var platform: Node3D = lift.get_node("Platform")
		if is_instant:
			platform.position.y = height
		else:
			create_tween().tween_property(
				platform, "position:y", height, MOVE_SECONDS).set_trans(Tween.TRANS_SINE)


func _on_event_bus_weights_move_requested(place: String, amount: int) -> void:
	var stored: int = rack_weights if place == RACK else _baskets.get(place, 0)
	# Positif: dari pemain ke tempat itu. Tidak bisa melebihi yang ada.
	var moved: int = -stored if amount == 0 else clampi(amount, -stored, _carried)
	_carried -= moved
	if place == RACK:
		rack_weights += moved
	elif _baskets.has(place):
		_baskets[place] = stored + moved
	else:
		push_warning("CounterweightLifts: tempat '%s' tidak ada." % place)
	_notice_place = place
	_refresh()


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	if _notice_place.is_empty():
		return
	var key: String = "weights_rack"
	var stored: int = rack_weights
	if _notice_place != RACK:
		stored = _baskets[_notice_place]
		key = "weights_level" if is_level(_notice_place) else (
			"weights_high" if stored > _carried + BODY_WEIGHT else "weights_low")
	EventBus.field_notice_requested.emit(key, {"carried": _carried, "stored": stored})
	_notice_place = ""


func _on_event_bus_flag_changed(flag_name: String, _value: bool) -> void:
	if flag_name == solved_flag:
		_refresh()
