class_name InnkeeperNPC
extends FacilityNPC
## Penjaga penginapan: setelah dibayar, party tidur, pulih penuh, lalu ditawari menyimpan.
## Dialognya selalu menawarkan Menginap (aksi `stay_at_inn`), Save Game (aksi `open_save`, langsung
## membuka layar simpan InnUI), dan Nanti Saja. Tarif menginap = `price` di `shops.json`.

@export var inn_ui: InnUI


func _ready() -> void:
	super()
	EventBus.inn_stay_requested.connect(_on_event_bus_inn_stay_requested)


func _offer_stay() -> void:
	if not await inn_ui.ask_stay(_facility):
		return
	if not GameState.spend_potch(DataManager.read_int(_facility, "price", 0)):
		return
	await inn_ui.play_sleep(GameState.heal_all_party)
	EventBus.save_requested.emit()


## Ditunda agar dialog yang memintanya sempat ditutup lebih dulu.
func _on_event_bus_inn_stay_requested() -> void:
	_offer_stay.call_deferred()
