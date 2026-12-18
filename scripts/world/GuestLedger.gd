class_name GuestLedger
extends Interactable
## Buku tamu di meja resepsionis. Memakainya sama dengan berbicara kepada penjaga penginapan, karena
## hanya lewat dialah pemain bisa menyimpan di sini.

@export var innkeeper: InnkeeperNPC


func interact(player_position: Vector3) -> void:
	if innkeeper != null and innkeeper.is_available():
		innkeeper.interact(player_position)
