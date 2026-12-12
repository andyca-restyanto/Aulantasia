class_name RandomEncounters
extends Node
## Pertarungan acak berdasarkan jarak tempuh pemain, diatur `random_encounters` di `maps.json`.

var _encounter_ids: Array[String] = []
var _min_distance: float = 0.0
var _max_distance: float = 0.0
var _distance_left: float = 0.0
var _last_position: Vector3 = Vector3.INF


func _ready() -> void:
	EventBus.map_entered.connect(_on_event_bus_map_entered)
	EventBus.player_moved.connect(_on_event_bus_player_moved)


func _on_event_bus_map_entered(map_id: String, _display_name: String) -> void:
	var settings: Dictionary = DataManager.read_dict(
		DataManager.get_entry("maps", map_id), "random_encounters")
	_encounter_ids.assign(DataManager.read_array(settings, "encounter_ids"))
	_min_distance = DataManager.read_float(settings, "min_distance", 0.0)
	_max_distance = DataManager.read_float(settings, "max_distance", 0.0)
	_distance_left = randf_range(_min_distance, _max_distance)


func _on_event_bus_player_moved(world_position: Vector3) -> void:
	if _encounter_ids.is_empty():
		return
	if _last_position.is_finite():
		_distance_left -= world_position.distance_to(_last_position)
	_last_position = world_position
	if _distance_left > 0.0:
		return
	_distance_left = randf_range(_min_distance, _max_distance)
	var request: BattleRequest = BattleRequest.new()
	request.encounter_id = _encounter_ids.pick_random()
	EventBus.battle_requested.emit(request)
