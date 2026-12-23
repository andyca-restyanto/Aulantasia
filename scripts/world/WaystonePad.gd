class_name WaystonePad
extends Interactable
## Batu Jalan di dungeon: memindahkan pemain ke batu kembarannya di peta yang sama.
##
## Batu yang belum menyala tetap bisa diperiksa dan memutar `dim_dialogue_id`.

## Batu kembarannya; pemain muncul di titik `Arrival`-nya.
@export var twin: WaystonePad
## Batu baru menyala setelah flag ini; kosong = selalu menyala.
@export var lit_flag: String = ""
@export var dim_dialogue_id: String = ""
@export var camera_rig: FieldCameraRig

const FADE_SECONDS: float = 0.18
const TRAVEL_SFX: String = "sfx_waystone"

var _is_travelling: bool = false

@onready var _glow: Node3D = %Glow
@onready var _arrival: Marker3D = %Arrival


func interact(_player_position: Vector3) -> void:
	if not is_lit():
		if not dim_dialogue_id.is_empty():
			EventBus.dialogue_requested.emit(dim_dialogue_id)
		return
	if twin == null or _is_travelling:
		return
	_travel()


func is_lit() -> bool:
	return lit_flag.is_empty() or GameState.get_flag(lit_flag)


func _refresh_presence() -> void:
	super()
	_glow.visible = is_lit()


func _travel() -> void:
	var player: PlayerController3D = _find_player()
	if player == null:
		return
	_is_travelling = true
	AudioManager.play_sfx(TRAVEL_SFX)
	var light: OmniLight3D = _glow.get_node(^"Light")
	var energy: float = light.light_energy
	var tween: Tween = create_tween()
	tween.tween_property(light, ^"light_energy", energy * 5.0, FADE_SECONDS)
	await tween.finished
	light.light_energy = energy
	_is_travelling = false
	if not is_instance_valid(player):
		return
	player.global_position = twin._arrival.global_position
	if camera_rig != null:
		camera_rig.snap_to_target()


func _find_player() -> PlayerController3D:
	for body: Node in get_tree().current_scene.find_children("*", "CharacterBody3D", true, false):
		if body is PlayerController3D:
			return body as PlayerController3D
	return null
