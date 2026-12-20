class_name RiverBoarding
extends Interactable
## Tempat naik perahu di dermaga markas. Memutar dialog pertama di `dialogue_ids` yang syaratnya
## terpenuhi; pilihan tujuannya ada di dialog `hq_river_ferry`.

@export var dialogue_ids: Array[String] = []


func is_available() -> bool:
	return super() and not _find_dialogue().is_empty()


func interact(_player_position: Vector3) -> void:
	EventBus.dialogue_requested.emit(_find_dialogue())


func _find_dialogue() -> String:
	for dialogue_id: String in dialogue_ids:
		if GameState.can_trigger_dialogue(dialogue_id):
			return dialogue_id
	return ""
