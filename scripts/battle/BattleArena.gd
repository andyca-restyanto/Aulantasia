class_name BattleArena
extends Node3D
## Arena pertarungan: menempatkan party (GameState) dan musuh (`encounters.json`)
## di 12 titik formasi, memancarkan `EventBus.battle_started`, lalu menjalankan TurnManager.
##
## Urutan anak PartySlots/EnemySlots = indeks slot: Front1-3 (0-2), lalu Back1-3 (3-5).

const BATTLE_UNIT_SCENE: PackedScene = preload("res://scenes/battle/BattleUnit.tscn")

## ID entri di data/json/encounters.json bila scene dijalankan sendirian (F6).
@export var encounter_id: String = ""

## Dari `setup()`, atau dibuat dari `encounter_id`.
var _request: BattleRequest
var _party_units: Array[BattleUnit] = []
var _enemy_units: Array[BattleUnit] = []

@onready var _floor: MeshInstance3D = %Floor
@onready var _party_slots: Node3D = %PartySlots
@onready var _enemy_slots: Node3D = %EnemySlots
@onready var _turn_manager: TurnManager = %TurnManager
@onready var _hud: BattleHUD = %BattleHUD


func _ready() -> void:
	if _request == null:
		_request = BattleRequest.new()
		_request.encounter_id = encounter_id
	var encounter: Dictionary = DataManager.get_encounter(encounter_id)
	_apply_floor_texture(DataManager.read_optional_string(encounter, "floor_texture"))
	_spawn_party()
	_spawn_enemies(DataManager.read_array(encounter, "enemy_slots"))
	_hud.setup(_turn_manager, get_party_units(), _request)
	EventBus.battle_finished.connect(_on_event_bus_battle_finished)
	EventBus.battle_started.emit(encounter_id)
	_turn_manager.start_battle(get_party_units(), get_enemy_units(), _request)


## Panggil sebelum scene masuk tree.
func setup(request: BattleRequest) -> void:
	_request = request
	encounter_id = request.encounter_id


func get_party_units() -> Array[BattleUnit]:
	return _party_units.duplicate()


func get_enemy_units() -> Array[BattleUnit]:
	return _enemy_units.duplicate()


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
			unit.setup_enemy(enemy_id, slot)
			_enemy_units.append(unit)
	_number_duplicate_enemies()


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


## Jumlah `potch` semua musuh di pertarungan ini, dari `monsters.json`.
func _get_potch_reward() -> int:
	var total: int = 0
	for unit: BattleUnit in _enemy_units:
		if DataManager.has_entry("monsters", unit.unit_id):
			total += DataManager.read_int(DataManager.get_entry("monsters", unit.unit_id), "potch", 0)
	return total


func _spawn_unit(slots: Node3D, slot: int) -> BattleUnit:
	var unit: BattleUnit = BATTLE_UNIT_SCENE.instantiate()
	slots.get_child(slot).add_child(unit)
	return unit


## Memasang tekstur lantai encounter. Bila file belum ada, material prosedural
## bawaan scene tetap dipakai.
func _apply_floor_texture(path: String) -> void:
	if path.is_empty():
		return
	var texture: Texture2D = TextureFallback.load_texture(path)
	if texture == null:
		push_warning("BattleArena: '%s' belum ada, memakai lantai prosedural." % path)
		return
	var base_material: StandardMaterial3D = _floor.get_active_material(0) as StandardMaterial3D
	var material: StandardMaterial3D = base_material.duplicate()
	material.albedo_texture = texture
	# Normal map prosedural tidak cocok dengan pola tekstur buatan sendiri.
	material.normal_enabled = false
	_floor.material_override = material


## Setelah menang: menyalakan `victory_flag` encounter (opsional), lalu memberi Potch
## dan hadiah batas ronde.
func _on_event_bus_battle_finished(is_victory: bool) -> void:
	if not is_victory:
		return
	var victory_flag: String = DataManager.read_optional_string(
		DataManager.get_encounter(encounter_id), "victory_flag")
	if not victory_flag.is_empty():
		GameState.set_flag(victory_flag)
	var potch: int = _get_potch_reward()
	if potch > 0:
		GameState.add_potch(potch)
		_hud.show_potch_reward(potch)
	if _turn_manager.is_limit_reward_available():
		GameState.add_item(_request.on_win_in_limit_item)
		_hud.show_reward(_request.on_win_in_limit_item)
