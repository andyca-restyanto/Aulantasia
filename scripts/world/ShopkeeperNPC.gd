class_name ShopkeeperNPC
extends FacilityNPC
## Penjaga toko: setelah ucapannya selesai, ShopUI dibuka dengan dagangan fasilitasnya.


func interact(player_position: Vector3) -> void:
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished, CONNECT_ONE_SHOT)
	super(player_position)


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	EventBus.shop_requested.emit(town_id, facility_id)
