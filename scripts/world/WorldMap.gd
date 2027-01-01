class_name WorldMap
extends Node3D
## Root semua scene peta (lihat FieldBase.tscn): menempatkan tokoh utama di titik spawn map dan
## mengumumkannya via EventBus. Anggota party lain tidak tampil saat menjelajah (lihat PartyStage).

## ID entri di data/json/maps.json.
@export var map_id: String = "world_map"

## Titik masuk di sisi bawah layar; pemain yang tiba di sana berjalan ke atas.
const SOUTH_SPAWN: String = "from_south"

@onready var _player: PlayerController3D = %Player
@onready var _camera_rig: FieldCameraRig = %CameraRig


## Sebelum anak-anaknya siap, supaya NPC dan warga membaca party yang benar: tim cerita yang sudah
## tidak berada di petanya sendiri (SquadRules) berakhir, dan party asalnya kembali.
func _enter_tree() -> void:
	var squad_id: String = GameState.get_active_squad()
	if not squad_id.is_empty() and not SquadRules.is_squad_map(squad_id, map_id):
		GameState.end_squad()


func _ready() -> void:
	var map_data: Dictionary = DataManager.get_entry("maps", map_id)
	_player.global_position = _get_start_position(map_data)
	_player.setup(GameState.get_leader_id())
	if SceneFlow.get_spawn_id() == SOUTH_SPAWN and not SceneFlow.has_field_position():
		_player.look(CharacterSprite3D.Facing.UP)
	_camera_rig.snap_to_target()
	PatrolRules.restore_guards(map_id)
	EventBus.map_entered.emit(map_id, DataManager.read_string(map_data, "display_name", map_id))


## ID map yang memuat `node`, juga bila node itu ada di scene bagian. Aman dipanggil dari `_ready()`.
static func find_map_id(node: Node) -> String:
	var parent: Node = node.get_parent()
	while parent != null:
		if parent is WorldMap:
			return (parent as WorldMap).map_id
		parent = parent.get_parent()
	return "world_map"


func get_player_position() -> Vector3:
	return _player.global_position


## Dipanggil sekembali dari pertarungan: menggeser pemain bila ia berdiri terlalu dekat dengan pintu
## keluar (lihat SafeReturn). Langsung selesai bila posisinya sudah aman.
func leave_exit_area() -> void:
	if not SafeReturn.is_near_exit(_player):
		return
	# Tabrakan peta yang baru dimuat belum terdaftar sebelum langkah fisika pertama.
	await get_tree().physics_frame
	await get_tree().physics_frame
	if not is_inside_tree():
		return
	_player.global_position = SafeReturn.find_position(_player)
	_camera_rig.snap_to_target()
	EventBus.player_moved.emit(_player.global_position)


## Bisa diganti kelas turunan (lihat WorldMapController).
func _get_start_position(map_data: Dictionary) -> Vector3:
	return SceneFlow.get_field_position(map_data, _player.global_position)
