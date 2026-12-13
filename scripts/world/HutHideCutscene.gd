class_name HutHideCutscene
extends FieldCutscene
## Rombongan berlari masuk ke pondok, pintunya ditutup, lalu keluar lagi saat dialog sampai di
## `return_node_id`. Pemain disembunyikan selama di dalam.

@export var player: PlayerController3D
## Yang masuk lebih dulu, berurutan; pemain selalu terakhir.
@export var companions: Array[DialogueActor] = []
## Engsel pintu; diputar di sumbu Y.
@export var door_hinge: Node3D
@export_range(-180.0, 180.0, 1.0, "suffix:°") var open_degrees: float = -100.0
@export_range(0.05, 2.0, 0.05, "suffix:s") var door_seconds: float = 0.25

## Titik di depan pintu, lalu di ambang pintu.
@export var doorstep: Marker3D
@export var threshold: Marker3D
@export_range(0.5, 10.0, 0.1) var run_speed: float = 4.6
@export_range(0.0, 2.0, 0.05, "suffix:s") var stagger_seconds: float = 0.35

@export_group("Keluar Lagi")
@export var dialogue_id: String = ""
@export var return_node_id: String = ""
@export var return_point: Marker3D

var _is_hidden: bool = false


func _ready() -> void:
	super()
	EventBus.dialogue_node_shown.connect(_on_event_bus_dialogue_node_shown)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)


func _play() -> void:
	_turn_door(open_degrees)
	for companion: DialogueActor in companions:
		_send_inside(companion)
		await _wait(stagger_seconds)
	await player.run_to(doorstep.global_position, run_speed)
	await player.run_to(threshold.global_position, run_speed)
	player.hide()
	_is_hidden = true
	for companion: DialogueActor in companions:
		if companion.visible:
			await companion.visibility_changed
	await _turn_door(0.0).finished


func _send_inside(companion: DialogueActor) -> void:
	await companion.run_to(doorstep.global_position, run_speed)
	await companion.run_to(threshold.global_position, run_speed)
	companion.hide()


func _turn_door(degrees: float) -> Tween:
	var tween: Tween = create_tween().set_trans(Tween.TRANS_SINE)
	tween.tween_property(door_hinge, "rotation:y", deg_to_rad(degrees), door_seconds)
	return tween


func _come_out() -> void:
	if not _is_hidden:
		return
	_is_hidden = false
	player.global_position = return_point.global_position
	player.look(CharacterSprite3D.Facing.DOWN)
	player.show()


func _on_event_bus_dialogue_node_shown(shown_dialogue_id: String, node_id: String) -> void:
	if shown_dialogue_id == dialogue_id and node_id == return_node_id:
		_come_out()


## Pengaman: pemain tidak boleh tertinggal di dalam bila dialognya berakhir lebih cepat.
func _on_event_bus_dialogue_finished(_finished_dialogue_id: String) -> void:
	_come_out()
