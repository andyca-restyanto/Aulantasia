class_name ItemPickup
extends Interactable
## Item di field yang bisa diambil sekali. `blocked_by_flag` wajib diisi: flag itu
## dinyalakan saat item diambil, sehingga item tidak muncul lagi.

## ID di `items_equip.json`.
@export var item_id: String = ""
@export_range(1, 99) var amount: int = 1


func interact(_player_position: Vector3) -> void:
	GameState.add_item(item_id, amount)
	GameState.set_flag(blocked_by_flag)
	if GameState.is_key_item(item_id):
		return
	EventBus.field_notice_requested.emit("item_obtained" if amount == 1 else "items_obtained", {
		"amount": amount,
		"name": DataManager.read_string(DataManager.get_item(item_id), "name", item_id)})
