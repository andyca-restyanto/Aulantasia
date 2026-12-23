class_name ShopkeeperNPC
extends FacilityNPC
## Penjaga toko: setelah ucapannya selesai, ShopUI dibuka dengan dagangan fasilitasnya. Bila
## layanannya sudah diambil alih rekrutan (`successor`), ia hanya mengobrol.


func interact(player_position: Vector3) -> void:
	if get_successor_id().is_empty():
		EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished, CONNECT_ONE_SHOT)
	super(player_position)


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	EventBus.shop_requested.emit(town_id, facility_id)
