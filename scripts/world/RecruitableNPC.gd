class_name RecruitableNPC
extends NPCInteractable
## Calon rekrutan di peta: hilang begitu ia bergabung. Saat tidak ada dialog yang bisa diputar ia
## mengucapkan `recruitment.waiting_line` dari `characters.json`, biasanya petunjuk langkah berikutnya.


func _ready() -> void:
	super()
	EventBus.character_recruited.connect(_on_event_bus_character_recruited)


func _is_present() -> bool:
	return super() and not GameState.is_recruited(npc_id)


func _get_next_line() -> String:
	return DataManager.read_optional_string(DataManager.read_dict(
		DataManager.get_character(npc_id), "recruitment"), "waiting_line")


func _on_event_bus_character_recruited(_character_id: String, _recruit_type: String) -> void:
	_refresh_presence()
