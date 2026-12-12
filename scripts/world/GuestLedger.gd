class_name GuestLedger
extends Interactable
## Buku tamu di meja resepsionis penginapan: menyimpan permainan tanpa harus menginap.


func interact(_player_position: Vector3) -> void:
	EventBus.save_requested.emit()
