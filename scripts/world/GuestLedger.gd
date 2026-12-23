class_name GuestLedger
extends Interactable
## Buku tamu di meja resepsionis. Memakainya sama dengan berbicara kepada penjaga penginapan, karena
## hanya lewat dialah pemain bisa menyimpan di sini. Bila layanannya sudah diambil alih rekrutan
## (`successor`), dialah yang diajak bicara.

@export var innkeeper: InnkeeperNPC


func interact(player_position: Vector3) -> void:
	if innkeeper == null:
		return
	var keeper: NPCInteractable = innkeeper
	var successor_id: String = innkeeper.get_successor_id()
	for npc: Node in get_tree().get_nodes_in_group(PartyStage.CAST_GROUP):
		var resident: CastleResidentNPC = npc as CastleResidentNPC
		if resident != null and resident.npc_id == successor_id:
			keeper = resident
	if keeper.is_available():
		keeper.interact(player_position)
