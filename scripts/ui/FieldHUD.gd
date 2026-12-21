class_name FieldHUD
extends CanvasLayer
## Informasi di field: tujuan cerita saat ini, petunjuk interaksi, dan pemberitahuan singkat.
## Tujuan berasal dari `objectives` di `maps.json`, teks lain dari `field_text.json`. Peta bisa memakai
## daftar tujuan milik peta lain lewat `objectives_of` (ID petanya).

@export var notice_seconds: float = 2.5

var _map_id: String = ""
var _notice_tween: Tween

@onready var _objective_panel: Control = %ObjectivePanel
@onready var _objective_label: Label = %ObjectiveLabel
@onready var _prompt_panel: Control = %PromptPanel
@onready var _prompt_label: Label = %PromptLabel
@onready var _notice_panel: Control = %NoticePanel
@onready var _notice_label: Label = %NoticeLabel


func _ready() -> void:
	_objective_panel.hide()
	_prompt_panel.hide()
	_notice_panel.hide()
	EventBus.map_entered.connect(_on_event_bus_map_entered)
	EventBus.flag_changed.connect(_on_event_bus_flag_changed)
	EventBus.item_count_changed.connect(_on_event_bus_item_count_changed)
	EventBus.interaction_prompt_changed.connect(_on_event_bus_interaction_prompt_changed)
	EventBus.field_notice_requested.connect(_on_event_bus_field_notice_requested)
	EventBus.dialogue_started.connect(_on_event_bus_dialogue_started)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)
	EventBus.reserve_overflowed.connect(_on_event_bus_reserve_overflowed)
	# Kelebihan cadangan dari simpanan yang baru dimuat diumumkan begitu petanya tampil.
	_show_reserve_overflow.call_deferred()


## Menampilkan tujuan pertama yang kondisinya terpenuhi.
func _refresh_objective() -> void:
	_objective_panel.hide()
	if _map_id.is_empty():
		return
	var map_data: Dictionary = DataManager.get_entry("maps", _map_id)
	if map_data.has("objectives_of"):
		map_data = DataManager.get_entry(
			"maps", DataManager.read_string(map_data, "objectives_of", ""))
	if not map_data.has("objectives"):
		return
	for objective: Variant in DataManager.read_array(map_data, "objectives"):
		var data: Dictionary = objective if objective is Dictionary else {}
		if GameState.is_condition_met(DataManager.read_dict(data, "condition")):
			_objective_label.text = DataManager.read_string(data, "text", "")
			_objective_panel.show()
			return


func _on_event_bus_map_entered(map_id: String, _display_name: String) -> void:
	_map_id = map_id
	_refresh_objective()


func _on_event_bus_flag_changed(_flag_name: String, _value: bool) -> void:
	_refresh_objective()


func _on_event_bus_item_count_changed(_item_id: String, _count: int) -> void:
	_refresh_objective()


func _on_event_bus_interaction_prompt_changed(prompt: String) -> void:
	_prompt_label.text = prompt
	_prompt_panel.visible = not prompt.is_empty()


func _on_event_bus_field_notice_requested(notice_key: String, values: Dictionary) -> void:
	_notice_label.text = DataManager.read_string(
		DataManager.get_entry("field_text", "notices"), notice_key, "").format(values)
	if _notice_tween != null:
		_notice_tween.kill()
	_notice_panel.show()
	_notice_tween = create_tween()
	_notice_tween.tween_interval(notice_seconds)
	_notice_tween.tween_callback(_notice_panel.hide)


func _on_event_bus_dialogue_started(_dialogue_id: String) -> void:
	hide()


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	show()
	_show_reserve_overflow()


## Memberi tahu siapa saja yang dipindah ke bar markas karena cadangan penuh. Selama dialog HUD
## tersembunyi, jadi pemberitahuannya menunggu sampai dialog selesai.
func _show_reserve_overflow() -> void:
	if not visible:
		return
	var moved: Array[String] = GameState.take_reserve_overflow()
	if moved.is_empty():
		return
	var names: PackedStringArray = PackedStringArray(moved.map(
		func(id: String) -> String:
			return DataManager.read_string(DataManager.get_character(id), "name", id)))
	_on_event_bus_field_notice_requested("reserve_overflow", {
		"max": GameState.get_reserve_limit(), "names": ", ".join(names)})


func _on_event_bus_reserve_overflowed(_character_ids: Array[String]) -> void:
	_show_reserve_overflow()
