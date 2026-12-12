class_name RandomLootChest
extends Interactable
## Peti di dalam rumah yang belum tentu ada. Peluang muncul dan isinya dari `loot.json`.
##
## Undiannya memakai `GameState.loot_seed` dan `chest_id`, jadi dalam satu simpanan hasilnya
## selalu sama: keluar-masuk rumah atau memuat ulang tidak mengundi lagi.

const OPENED_FLAG: String = "chest_%s_opened"
const LID_OPEN_ANGLE: float = deg_to_rad(-110.0)
const LID_OPEN_SECONDS: float = 0.35

## ID unik peti ini, biasanya sama dengan ID rumahnya. Jangan diubah setelah game dirilis.
@export var chest_id: String = ""
## ID tabel di `loot.json`.
@export var loot_table_id: String = "village_house"

var _has_spawned: bool = false
## Baris `rewards` yang terpilih.
var _reward: Dictionary = {}
var _potch: int = 0

@onready var _lid: Node3D = %Lid


func _ready() -> void:
	_roll_loot()
	if _is_opened():
		_lid.rotation.x = LID_OPEN_ANGLE
	super()


func is_available() -> bool:
	return super() and not _is_opened()


func interact(_player_position: Vector3) -> void:
	GameState.set_flag(OPENED_FLAG % chest_id)
	create_tween().tween_property(
		_lid, "rotation:x", LID_OPEN_ANGLE, LID_OPEN_SECONDS).set_trans(Tween.TRANS_BACK)
	if _potch > 0:
		GameState.add_potch(_potch)
		EventBus.field_notice_requested.emit("potch_obtained", {"amount": _potch})
		return
	var item_id: String = DataManager.read_string(_reward, "item_id", "")
	GameState.add_item(item_id)
	EventBus.field_notice_requested.emit("item_obtained", {
		"name": DataManager.read_string(DataManager.get_item(item_id), "name", item_id)})


func _is_present() -> bool:
	return super() and _has_spawned


func _is_opened() -> bool:
	return GameState.get_flag(OPENED_FLAG % chest_id)


func _roll_loot() -> void:
	if chest_id.is_empty():
		push_warning("RandomLootChest: '%s' belum punya chest_id, peti disembunyikan." % get_path())
		return
	var table: Dictionary = DataManager.get_entry("loot", loot_table_id)
	var random: RandomNumberGenerator = RandomNumberGenerator.new()
	random.seed = hash("%d:%s" % [GameState.loot_seed, chest_id])
	_has_spawned = random.randf() < DataManager.read_float(table, "spawn_chance", 0.0)

	var rewards: Array = DataManager.read_array(table, "rewards")
	var weights: PackedFloat32Array = []
	for reward: Dictionary in rewards:
		weights.append(DataManager.read_float(reward, "weight", 0.0))
	var index: int = random.rand_weighted(weights)
	if index == -1:
		_has_spawned = false
		return
	_reward = rewards[index]
	if _reward.has("potch"):
		var potch_range: Dictionary = DataManager.read_dict(_reward, "potch")
		_potch = random.randi_range(
			DataManager.read_int(potch_range, "min", 1), DataManager.read_int(potch_range, "max", 1))
