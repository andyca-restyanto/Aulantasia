class_name RecruitableNPC
extends NPCInteractable
## Calon rekrutan di peta: hilang begitu ia bergabung. Saat tidak ada dialog yang bisa diputar ia
## mengucapkan `recruitment.waiting_line` dari `characters.json`, biasanya petunjuk langkah berikutnya.
##
## Yang hanya mau bergabung bila seseorang ikut punya `recruitment.companion_id`. Bila syarat ceritanya
## (`required_flag`) sudah terpenuhi tetapi orang itu tidak ada di party, ia mengucapkan
## `recruitment.companion_line`, yang menyebut namanya.


func _ready() -> void:
	super()
	EventBus.character_recruited.connect(_on_event_bus_character_recruited)


func _is_present() -> bool:
	return super() and not GameState.is_recruited(npc_id) and not GameState.is_fallen(npc_id)


func _get_next_line() -> String:
	var recruitment: Dictionary = DataManager.read_dict(
		DataManager.get_character(npc_id), "recruitment")
	if _is_missing_companion(recruitment):
		return DataManager.read_string(recruitment, "companion_line", "")
	return DataManager.read_optional_string(recruitment, "waiting_line")


func _is_missing_companion(recruitment: Dictionary) -> bool:
	if not recruitment.has("companion_id"):
		return false
	var companion_id: String = DataManager.read_string(recruitment, "companion_id", "")
	return (
		GameState.get_flag(DataManager.read_optional_string(recruitment, "required_flag"))
		and not GameState.is_condition_met({"in_party": companion_id}))


func _on_event_bus_character_recruited(_character_id: String, _recruit_type: String) -> void:
	_refresh_presence()
