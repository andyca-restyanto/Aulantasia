class_name BattleArena
extends Node3D
## Arena pertarungan: menempatkan party (GameState) dan musuh (`encounters.json`
## atau formasi acak dari EncounterManager) di 12 titik formasi, memancarkan
## `EventBus.battle_started`, lalu menjalankan TurnManager.
##
## Urutan anak PartySlots/EnemySlots = indeks slot: Front1-3 (0-2), lalu Back1-3 (3-5).

const BATTLE_UNIT_SCENE: PackedScene = preload("res://scenes/battle/BattleUnit.tscn")
## Latar bila encounter tidak menyebut `backdrop`.
const DEFAULT_BACKDROP: PackedScene = preload("res://scenes/battle/backdrops/ForestBackdrop.tscn")

## Lama kamera menyusun ulang bingkainya setelah musuh baru dipanggil.
const REFRAME_SECONDS: float = 0.6

## Kamera arena jauh lebih dekat daripada di peta, jadi cahayanya diturunkan supaya kulit tidak
## memutih dan garis mata serta mulut tetap terbaca. Warna suasana tetap milik latarnya.
@export_range(0.1, 2.0, 0.01) var exposure_scale: float = 0.88
## Tambahan untuk Web, yang di arena masih lebih terang daripada desktop.
@export_range(0.1, 2.0, 0.01) var web_exposure_scale: float = 0.82
## Pengali cahaya tepi sprite selama pertarungan; tepi yang terlalu terang memakan wajah.
@export_range(0.0, 2.0, 0.05) var rim_scale: float = 0.6

## ID entri di data/json/encounters.json bila scene dijalankan sendirian (F6).
@export var encounter_id: String = ""

## Dari `setup()`, atau dibuat dari `encounter_id`.
var _request: BattleRequest
var _party_units: Array[BattleUnit] = []
var _enemy_units: Array[BattleUnit] = []

@onready var _floor: MeshInstance3D = %Floor
@onready var _sun: DirectionalLight3D = %Sun
@onready var _world_environment: HD2DWorldEnvironment = %WorldEnvironment
@onready var _party_slots: Node3D = %PartySlots
@onready var _enemy_slots: Node3D = %EnemySlots
@onready var _turn_manager: TurnManager = %TurnManager
@onready var _hud: BattleHUD = %BattleHUD
@onready var _camera_rig: FieldCameraRig = $CameraRig


func _ready() -> void:
	if _request == null:
		_request = BattleRequest.new()
		_request.encounter_id = encounter_id
	var encounter: Dictionary = DataManager.get_encounter(encounter_id)
	_apply_floor_texture(DataManager.read_optional_string(encounter, "floor_texture"))
	_add_backdrop(DataManager.read_optional_string(encounter, "backdrop"))
	_soften_light()
	_spawn_party()
	_spawn_enemies(
		DataManager.read_array(encounter, "enemy_slots") if _request.enemy_slots.is_empty()
		else _request.enemy_slots)
	_frame_units()
	get_viewport().size_changed.connect(_frame_units)
	_hud.setup(_turn_manager, get_party_units(), _request)
	EventBus.battle_finished.connect(_on_event_bus_battle_finished)
	EventBus.battle_summon_requested.connect(_on_event_bus_battle_summon_requested)
	EventBus.battle_started.emit(encounter_id)
	_turn_manager.start_battle(get_party_units(), get_enemy_units(), _request)


## Panggil sebelum scene masuk tree.
func setup(request: BattleRequest) -> void:
	_request = request
	encounter_id = request.encounter_id


func _exit_tree() -> void:
	RenderingServer.global_shader_parameter_set(ExplorationDirector.RIM_PARAMETER, 1.0)


## Setelah `apply_mood()`, karena mengganti warna suasana menyusun ulang Environment-nya.
func _soften_light() -> void:
	RenderingServer.global_shader_parameter_set(ExplorationDirector.RIM_PARAMETER, rim_scale)
	_world_environment.environment.tonemap_exposure *= exposure_scale
	if RenderingServer.get_current_rendering_method() == "gl_compatibility":
		# Cahaya renderer Web jauh lebih terang, sama seperti di peta ber-preset.
		_world_environment.environment.tonemap_exposure *= ExplorationRules.get_setting(
			"web_exposure", 1.0) * web_exposure_scale


func get_party_units() -> Array[BattleUnit]:
	return _party_units.duplicate()


func get_enemy_units() -> Array[BattleUnit]:
	return _enemy_units.duplicate()


## `true` bila pertarungan ini berakhir dengan Game Over: seluruh party KO, bukan kabur, dan
## encounter-nya tidak memakai `"game_over": false` (mis. latihan tanding).
func is_game_over() -> bool:
	var encounter: Dictionary = DataManager.get_encounter(encounter_id)
	if encounter.has("game_over") and not DataManager.read_bool(encounter, "game_over", true):
		return false
	return not _turn_manager.has_fled() and not _party_units.any(
		func(unit: BattleUnit) -> bool: return unit.is_alive())


func _spawn_party() -> void:
	var members: Array[String] = GameState.get_party_slots()
	for slot: int in members.size():
		if members[slot] != GameState.EMPTY_SLOT:
			var unit: BattleUnit = _spawn_unit(_party_slots, slot)
			unit.setup_party_member(members[slot], slot)
			_party_units.append(unit)


func _spawn_enemies(enemy_slots: Array) -> void:
	if enemy_slots.size() > _enemy_slots.get_child_count():
		push_warning("BattleArena: encounter '%s' punya lebih dari %d slot musuh." % [
			encounter_id, _enemy_slots.get_child_count()])
	for slot: int in mini(enemy_slots.size(), _enemy_slots.get_child_count()):
		# `null` = slot kosong.
		if enemy_slots[slot] is String:
			var enemy_id: String = enemy_slots[slot]
			var unit: BattleUnit = _spawn_unit(_enemy_slots, slot)
			unit.setup_enemy(enemy_id, slot, _get_enemy_level(enemy_id))
			_enemy_units.append(unit)
	_number_duplicate_enemies()


## Slot musuh pertama yang belum pernah dipakai, atau -1. Mayat tidak digantikan.
func _find_empty_enemy_slot() -> int:
	for slot: int in _enemy_slots.get_child_count():
		if not _enemy_units.any(func(unit: BattleUnit) -> bool: return unit.slot == slot):
			return slot
	return -1


## Musuh pertarungan acak berlevel acak sesuai `level_range` petanya atau zona monsternya. Musuh cerita memakai level dari
## `enemy_levels` di `encounters.json`, atau level dasarnya bila tidak disebut.
## Latihan Madoc (`training`) mengikuti rata-rata level party.
func _get_enemy_level(enemy_id: String) -> int:
	if _is_training():
		return GameState.get_average_level()
	var monster: Dictionary = DataManager.get_enemy(enemy_id)
	if _request.enemy_slots.is_empty():
		var encounter: Dictionary = DataManager.get_encounter(encounter_id)
		if encounter.has("enemy_levels"):
			var levels: Dictionary = DataManager.read_dict(encounter, "enemy_levels")
			if levels.has(enemy_id):
				return DataManager.read_int(levels, enemy_id, 1)
		return MonsterRules.get_base_level(monster)
	if _request.enemy_level_range != Vector2i.ZERO:
		return randi_range(_request.enemy_level_range.x, _request.enemy_level_range.y)
	return MonsterRules.get_random_level(monster)


## Menambahkan A, B, C... pada musuh bernama sama agar bisa dibedakan saat memilih target.
func _number_duplicate_enemies() -> void:
	var name_totals: Dictionary[String, int] = {}
	for unit: BattleUnit in _enemy_units:
		name_totals[unit.display_name] = name_totals.get(unit.display_name, 0) + 1
	var name_counts: Dictionary[String, int] = {}
	for unit: BattleUnit in _enemy_units:
		var base_name: String = unit.display_name
		if name_totals[base_name] > 1:
			unit.display_name = "%s %s" % [base_name, char("A".unicode_at(0) + name_counts.get(base_name, 0))]
			name_counts[base_name] = name_counts.get(base_name, 0) + 1


## Memberi EXP, Potch, dan item jatuhan semua musuh yang dikalahkan. Jumlahnya dihitung TurnManager.
func _give_monster_rewards() -> void:
	var defeated: Array[BattleUnit] = _turn_manager.get_defeated_enemies()
	var experience: int = _turn_manager.get_total_reward("exp")
	var potch: int = _turn_manager.get_total_reward("potch")
	var drops: Dictionary[String, int] = {}
	var defeated_ids: Array[String] = []
	for unit: BattleUnit in defeated:
		defeated_ids.append(unit.unit_id)
		var monster: Dictionary = DataManager.get_enemy(unit.unit_id)
		for drop: Dictionary in MonsterRules.get_available_drops(monster):
			if randf() < DataManager.read_float(drop, "chance", 0.0):
				var item_id: String = DataManager.read_string(drop, "item_id", "")
				drops[item_id] = drops.get(item_id, 0) + 1
	GameState.record_defeated_monsters(defeated_ids)
	_hud.show_experience_reward(experience)
	_hud.show_potch_reward(potch)
	_hud.show_group_bonus(defeated.size())
	GameState.add_potch(potch)
	for item_id: String in drops:
		GameState.add_item(item_id, drops[item_id])
		_hud.show_reward(item_id, drops[item_id])
	# HUD menambahkan kenaikan level ke pesannya lewat `EventBus.character_leveled_up`.
	GameState.give_battle_experience(experience, _get_survivor_ids(), _is_training())


func _is_training() -> bool:
	var encounter: Dictionary = DataManager.get_encounter(encounter_id)
	return encounter.has("training") and DataManager.read_bool(encounter, "training", false)


func _get_survivor_ids() -> Array[String]:
	var ids: Array[String] = []
	for unit: BattleUnit in _party_units:
		if unit.is_alive():
			ids.append(unit.unit_id)
	return ids


## Kamera sedekat mungkin selama semua petarung terlihat utuh di luar HUD, dan semuanya tajam.
func _frame_units(seconds: float = 0.0) -> void:
	var bodies: Dictionary[Vector3, Vector2] = {}
	for unit: BattleUnit in _party_units + _enemy_units:
		bodies[(unit.get_parent() as Node3D).global_position] = unit.get_body_scale()
	var framing: BattleFraming = BattleFraming.fit(
		bodies, get_viewport().get_visible_rect().size, _camera_rig.tilt_degrees,
		_camera_rig.fov_degrees)
	_camera_rig.dof_near_margin = framing.near_margin
	_camera_rig.dof_far_margin = framing.far_margin
	if seconds <= 0.0:
		_camera_rig.global_position = framing.position
		_camera_rig.distance = framing.distance
		return
	var tween: Tween = create_tween().set_parallel().set_trans(Tween.TRANS_SINE)
	tween.tween_property(_camera_rig, "global_position", framing.position, seconds)
	tween.tween_property(_camera_rig, "distance", framing.distance, seconds)


func _spawn_unit(slots: Node3D, slot: int) -> BattleUnit:
	var unit: BattleUnit = BATTLE_UNIT_SCENE.instantiate()
	slots.get_child(slot).add_child(unit)
	return unit


## Memasang tekstur lantai encounter. Bila file belum ada, material prosedural
## bawaan scene tetap dipakai.
## Latar dan suasana cahaya sesuai lokasi pertarungan.
func _add_backdrop(path: String) -> void:
	var scene: PackedScene = DEFAULT_BACKDROP
	if not path.is_empty():
		if ResourceLoader.exists(path, "PackedScene"):
			scene = load(path)
		else:
			push_warning("BattleArena: latar '%s' tidak ditemukan." % path)
	var backdrop: BattleBackdrop = scene.instantiate()
	add_child(backdrop)
	backdrop.apply_mood(_world_environment, _sun)


## Normal map-nya diambil dari file berakhiran `_n` di sebelah tekstur itu, bila ada.
func _apply_floor_texture(path: String) -> void:
	if path.is_empty():
		return
	var texture: Texture2D = TextureFallback.load_texture(path)
	if texture == null:
		push_warning("BattleArena: '%s' belum ada, memakai lantai bawaan." % path)
		return
	var base_material: StandardMaterial3D = _floor.get_active_material(0) as StandardMaterial3D
	var material: StandardMaterial3D = base_material.duplicate()
	material.albedo_texture = texture
	var normal_path: String = "%s_n.%s" % [path.get_basename(), path.get_extension()]
	material.normal_enabled = ResourceLoader.exists(normal_path, "Texture2D")
	if material.normal_enabled:
		material.normal_texture = load(normal_path)
	_floor.material_override = material


func _on_event_bus_battle_summon_requested(enemy_id: String) -> void:
	var slot: int = _find_empty_enemy_slot()
	if slot < 0:
		return
	var unit: BattleUnit = _spawn_unit(_enemy_slots, slot)
	unit.setup_enemy(enemy_id, slot, _get_enemy_level(enemy_id))
	_enemy_units.append(unit)
	var twins: Array[BattleUnit] = _enemy_units.filter(
		func(other: BattleUnit) -> bool: return other.unit_id == enemy_id)
	if twins.size() > 1:
		# Sama seperti `_number_duplicate_enemies()`, tetapi nama yang sudah berhuruf tidak dihitung ulang.
		var base_name: String = DataManager.read_string(DataManager.get_enemy(enemy_id), "name", enemy_id)
		for index: int in twins.size():
			twins[index].display_name = "%s %s" % [base_name, char("A".unicode_at(0) + index)]
	_turn_manager.add_enemy(unit)
	_frame_units(REFRAME_SECONDS)


## Setelah menang: menyalakan `victory_flag` encounter (opsional), lalu memberi
## hadiah monster dan hadiah batas ronde.
func _on_event_bus_battle_finished(is_victory: bool) -> void:
	if not is_victory:
		return
	var victory_flag: String = DataManager.read_optional_string(
		DataManager.get_encounter(encounter_id), "victory_flag")
	if not victory_flag.is_empty():
		GameState.set_flag(victory_flag)
	if _request != null and not _request.victory_flag.is_empty():
		GameState.set_flag(_request.victory_flag)
	_give_monster_rewards()
	if _turn_manager.is_limit_reward_available():
		GameState.add_item(_request.on_win_in_limit_item)
		_hud.show_reward(_request.on_win_in_limit_item)
