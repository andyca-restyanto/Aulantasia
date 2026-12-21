class_name RiverBoarding
extends Interactable
## Tempat naik perahu di dermaga markas. Memutar dialog pertama di `dialogue_ids` yang syaratnya
## terpenuhi; pilihan tujuannya ada di dialog `hq_river_ferry`, yang hanya terbuka bila syarat
## perahu bebas terpenuhi (FerryRules). Bila tidak ada dialog yang cocok, syarat yang belum
## terpenuhi diumumkan lewat pemberitahuan field.

@export var dialogue_ids: Array[String] = []


func is_available() -> bool:
	if not super():
		return false
	return not _find_dialogue().is_empty() or not FerryRules.get_blocked_notice().is_empty()


func interact(_player_position: Vector3) -> void:
	var dialogue_id: String = _find_dialogue()
	if dialogue_id.is_empty():
		EventBus.field_notice_requested.emit(FerryRules.get_blocked_notice(), {})
	else:
		EventBus.dialogue_requested.emit(dialogue_id)


func _find_dialogue() -> String:
	for dialogue_id: String in dialogue_ids:
		if GameState.can_trigger_dialogue(dialogue_id):
			return dialogue_id
	return ""
