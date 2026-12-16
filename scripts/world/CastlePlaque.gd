class_name CastlePlaque
extends Interactable
## Papan keterangan kastil: level sekarang, jumlah Rekrutan Aktif, dan syarat level berikutnya.


func interact(_player_position: Vector3) -> void:
	var is_complete: bool = CastleRules.get_level() >= CastleRules.get_max_level()
	EventBus.field_notice_requested.emit(
		"castle_status_complete" if is_complete else "castle_status",
		CastleRules.get_status_values())
