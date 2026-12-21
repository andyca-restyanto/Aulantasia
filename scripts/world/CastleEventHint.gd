class_name CastleEventHint
extends Node
## Di Aula Utama: memberi tahu pemain bahwa ada adegan yang menunggu di Balairung
## (`CastleEventHall.tscn`), karena semua adegan aula markas hanya diputar di sana. Aula sendiri tidak
## punya pemicu cerita. Daftar adegannya `event_hall.dialogues` di `castle.json`; kenaikan level
## kastil yang tertunda (lihat CastleProgress) juga dihitung.


func _ready() -> void:
	EventBus.map_entered.connect(_on_event_bus_map_entered, CONNECT_ONE_SHOT)


func _on_event_bus_map_entered(_map_id: String, _display_name: String) -> void:
	if CastleRules.has_pending_hall_event():
		EventBus.field_notice_requested.emit(CastleRules.get_event_hall_notice(), {})
