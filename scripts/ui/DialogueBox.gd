class_name DialogueBox
extends CanvasLayer
## Kotak dialog bercabang yang dibaca dari `data/json/dialogue.json` lewat DataManager.
##
## Dimulai dengan `EventBus.dialogue_requested.emit(dialogue_id)`. Potret mengikuti
## `speaker_id`, `emotion`, dan `portrait_side` tiap node. `actions` sebuah node dijalankan
## GameState saat pemain melewati node itu; aksi yang berpindah scene (`start_battle`,
## `change_scene`, `trigger_chapter_end`) baru berjalan setelah dialog ditutup, lewat SceneFlow.
## Aksi dengan `pause_dialogue: true` menyembunyikan kotak ini sampai scene memancarkan
## `EventBus.cutscene_action_completed`; selama itu pemain tetap dikunci.
##
## `enter_actions` sebuah node dijalankan saat barisnya mulai tampil. Di sini `pause_dialogue: true`
## tidak menyembunyikan kotaknya; barisnya hanya belum bisa dilewati sampai adegannya selesai.

const ACTIVE_TINT: Color = Color.WHITE
const INACTIVE_TINT: Color = Color(0.45, 0.45, 0.55)

## 0 = teks langsung tampil penuh.
@export_range(0.0, 200.0, 1.0) var characters_per_second: float = 45.0
@export_range(0.0, 1.0, 0.05) var portrait_fade_seconds: float = 0.2
## Dialog yang diputar saat scene ini dijalankan sendirian (F6), tanpa memeriksa kondisi pemicu.
@export var preview_dialogue_id: String = ""

var _dialogue_id: String = ""
var _node: Dictionary = {}
var _is_typing: bool = false
## `type` aksi `pause_dialogue` yang adegannya belum selesai.
var _pending_actions: Array[String] = []
## Sama, untuk `enter_actions` node yang sedang tampil.
var _pending_enter_actions: Array[String] = []
## Node yang ditampilkan setelah `_pending_actions` habis.
var _resume_node_id: String = ""
var _text_tween: Tween
var _portrait_tween: Tween

@onready var _left_portrait: TextureRect = %LeftPortrait
@onready var _right_portrait: TextureRect = %RightPortrait
@onready var _name_label: Label = %NameLabel
@onready var _text_label: Label = %TextLabel
@onready var _continue_indicator: Control = %ContinueIndicator
@onready var _choices: VBoxContainer = %Choices


func _ready() -> void:
	hide()
	EventBus.dialogue_requested.connect(_on_event_bus_dialogue_requested)
	EventBus.npc_line_requested.connect(_on_event_bus_npc_line_requested)
	EventBus.cutscene_action_completed.connect(_on_event_bus_cutscene_action_completed)
	if get_tree().current_scene == self and not preview_dialogue_id.is_empty():
		start_dialogue(preview_dialogue_id)


func _unhandled_input(event: InputEvent) -> void:
	if not is_active() or is_paused():
		return
	var mouse_button: InputEventMouseButton = event as InputEventMouseButton
	var is_click: bool = (
		mouse_button != null
		and mouse_button.pressed
		and mouse_button.button_index == MOUSE_BUTTON_LEFT)
	if (
			is_click or event.is_action_pressed(&"ui_accept")
			or event.is_action_pressed(&"interact")):
		get_viewport().set_input_as_handled()
		advance()


func is_active() -> bool:
	return not _dialogue_id.is_empty()


## `true` selama dialog menunggu adegan sebuah aksi selesai.
func is_paused() -> bool:
	return not (_pending_actions.is_empty() and _pending_enter_actions.is_empty())


## Memulai dialog dari node pertamanya. Mengembalikan `false` jika tidak bisa dimulai.
func start_dialogue(dialogue_id: String) -> bool:
	if is_active():
		push_warning("DialogueBox: dialog '%s' masih berjalan." % _dialogue_id)
		return false
	var nodes: Array = DataManager.read_array(DataManager.get_dialogue(dialogue_id), "nodes")
	if nodes.is_empty() or not nodes[0] is Dictionary:
		push_warning("DialogueBox: dialog '%s' tidak punya node." % dialogue_id)
		return false

	_open(dialogue_id, nodes[0])
	return true


## Menampilkan sisa teks bila masih mengetik; selain itu lanjut ke node berikutnya.
## Tidak berpengaruh saat menunggu pemain memilih jawaban.
func advance() -> void:
	if not is_active() or is_paused():
		return
	if _is_typing:
		_finish_typing()
	elif not _has_choices():
		_leave_node(DataManager.read_optional_string(_node, "next_node"))


func _open(dialogue_id: String, first_node: Dictionary) -> void:
	_dialogue_id = dialogue_id
	_left_portrait.texture = null
	_right_portrait.texture = null
	show()
	EventBus.dialogue_started.emit(dialogue_id)
	_show_node(first_node)


func _show_node(node: Dictionary) -> void:
	_node = node
	_clear_choices()
	var speaker_id: String = DataManager.read_optional_string(node, "speaker_id")
	var speaker: Dictionary = {}
	if DataManager.has_entry("characters", speaker_id):
		speaker = DataManager.get_character(speaker_id)
	elif _has_enemy_portrait(speaker_id):
		speaker = DataManager.get_entry("monsters", speaker_id)

	var speaker_name: String = DataManager.read_optional_string(node, "speaker_name")
	if speaker_name.is_empty():
		speaker_name = DataManager.read_optional_string(speaker, "name")
	_name_label.text = speaker_name
	_update_portraits(node, speaker)
	_pending_enter_actions = _get_pausing_actions(node, "enter_actions")
	_start_typing(DataManager.read_string(node, "text", ""))
	EventBus.dialogue_node_shown.emit(_dialogue_id, DataManager.read_string(node, "node_id", ""))
	GameState.apply_dialogue_actions(node, "enter_actions")


## Menjalankan aksi pilihan (bila ada) dan node saat ini, lalu pindah ke `next_node_id`
## (`""` = dialog selesai) setelah semua aksi `pause_dialogue` selesai.
func _leave_node(next_node_id: String, choice: Dictionary = {}) -> void:
	_pending_actions = _get_pausing_actions(choice) + _get_pausing_actions(_node)
	var must_wait: bool = is_paused()
	if must_wait:
		_resume_node_id = next_node_id
		hide()
	var node: Dictionary = _node
	GameState.apply_dialogue_actions(choice)
	GameState.apply_dialogue_actions(node)
	if not must_wait:
		_go_to_node(next_node_id)


func _get_pausing_actions(source: Dictionary, key: String = "actions") -> Array[String]:
	var types: Array[String] = []
	if source.has(key):
		for action: Variant in DataManager.read_array(source, key):
			if (
					action is Dictionary and (action as Dictionary).has("pause_dialogue")
					and DataManager.read_bool(action, "pause_dialogue", false)):
				types.append(DataManager.read_string(action, "type", ""))
	return types


func _go_to_node(next_node_id: String) -> void:
	if next_node_id.is_empty():
		_finish_dialogue()
		return
	var next_node: Dictionary = DataManager.get_dialogue_node(_dialogue_id, next_node_id)
	# Baris ber-`condition` yang belum terpenuhi dilewati, beserta aksinya.
	while next_node.has("condition") and not GameState.is_condition_met(
			DataManager.read_dict(next_node, "condition")):
		next_node_id = DataManager.read_optional_string(next_node, "next_node")
		if next_node_id.is_empty():
			next_node = {}
		else:
			next_node = DataManager.get_dialogue_node(_dialogue_id, next_node_id)
	if next_node.is_empty():
		_finish_dialogue()
	else:
		show()
		_show_node(next_node)


func _finish_dialogue() -> void:
	var finished_id: String = _dialogue_id
	_dialogue_id = ""
	_node = {}
	_pending_actions.clear()
	_pending_enter_actions.clear()
	_clear_choices()
	hide()
	EventBus.dialogue_finished.emit(finished_id)


# --- Teks ---

func _start_typing(text: String) -> void:
	_text_label.text = text
	_continue_indicator.hide()
	_is_typing = true
	if characters_per_second <= 0.0 or text.is_empty():
		_finish_typing()
		return
	_text_label.visible_ratio = 0.0
	_text_tween = create_tween()
	_text_tween.tween_property(
		_text_label, "visible_ratio", 1.0, text.length() / characters_per_second)
	_text_tween.finished.connect(_finish_typing)


func _finish_typing() -> void:
	if _text_tween != null:
		_text_tween.kill()
	_is_typing = false
	_text_label.visible_ratio = 1.0
	if is_paused():
		return
	if _has_choices():
		_show_choices()
	else:
		_continue_indicator.show()


# --- Pilihan ---

func _has_choices() -> bool:
	return not _get_available_choices().is_empty()


## Pilihan node saat ini, tanpa yang `condition`-nya belum terpenuhi atau `required_item`-nya belum dimiliki.
func _get_available_choices() -> Array[Dictionary]:
	var available: Array[Dictionary] = []
	if not _node.has("choices"):
		return available
	for choice: Variant in DataManager.read_array(_node, "choices"):
		if not choice is Dictionary:
			push_warning("DialogueBox: pilihan di dialog '%s' harus berupa object." % _dialogue_id)
			continue
		if (choice as Dictionary).has("condition") and not GameState.is_condition_met(
				DataManager.read_dict(choice, "condition")):
			continue
		var required_item: String = DataManager.read_optional_string(choice, "required_item")
		if required_item.is_empty() or GameState.get_item_count(required_item) > 0:
			available.append(choice)
	return available


func _show_choices() -> void:
	var first_button: Button = null
	for choice: Dictionary in _get_available_choices():
		var button: Button = Button.new()
		button.text = DataManager.read_string(choice, "label", "")
		button.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		button.pressed.connect(_choose.bind(choice), CONNECT_ONE_SHOT)
		_choices.add_child(button)
		if first_button == null:
			first_button = button
	_choices.show()
	if first_button != null:
		first_button.grab_focus()


## Pilihan boleh punya `actions` sendiri, dijalankan sebelum pindah ke `next_node`-nya.
func _choose(choice: Dictionary) -> void:
	_leave_node(DataManager.read_optional_string(choice, "next_node"), choice)


func _clear_choices() -> void:
	_choices.hide()
	for button: Node in _choices.get_children():
		button.queue_free()


# --- Potret ---

## Memasang potret pembicara di sisinya dan meredupkan sisi lawan bicara.
func _update_portraits(node: Dictionary, speaker: Dictionary) -> void:
	var is_right: bool = DataManager.read_optional_string(node, "portrait_side") == "right"
	var active: TextureRect = _right_portrait if is_right else _left_portrait
	var inactive: TextureRect = _left_portrait if is_right else _right_portrait
	# Pembicara tanpa data karakter (mis. narator) tampil tanpa potret.
	active.texture = null if speaker.is_empty() else _load_portrait(
		speaker, DataManager.read_optional_string(node, "emotion"))

	if _portrait_tween != null:
		_portrait_tween.kill()
	_portrait_tween = create_tween().set_parallel()
	_portrait_tween.tween_property(active, "modulate", ACTIVE_TINT, portrait_fade_seconds)
	_portrait_tween.tween_property(inactive, "modulate", INACTIVE_TINT, portrait_fade_seconds)


## Musuh hanya berpotret bila datanya menyebut `portrait_prefix` (mis. Gubernur Hadrik).
func _has_enemy_portrait(speaker_id: String) -> bool:
	return DataManager.has_entry("monsters", speaker_id) and DataManager.read_dict(
		DataManager.get_entry("monsters", speaker_id), "assets").has("portrait_prefix")


func _load_portrait(speaker: Dictionary, emotion: String) -> Texture2D:
	return TextureFallback.load_portrait(
		speaker, TextureFallback.DEFAULT_EMOTION if emotion.is_empty() else emotion)


func _on_event_bus_cutscene_action_completed(action_type: String) -> void:
	if _pending_enter_actions.has(action_type):
		_pending_enter_actions.erase(action_type)
		# Teksnya sudah selesai lebih dulu: baru sekarang tanda lanjut atau pilihannya muncul.
		if not is_paused() and not _is_typing:
			_finish_typing()
		return
	if not _pending_actions.has(action_type):
		return
	_pending_actions.erase(action_type)
	if not is_paused():
		_go_to_node(_resume_node_id)


func _on_event_bus_dialogue_requested(dialogue_id: String) -> void:
	if not is_active() and GameState.can_trigger_dialogue(dialogue_id):
		start_dialogue(dialogue_id)


## Ucapan satu baris tidak ada di `dialogue.json`, jadi node-nya dibentuk di sini dan
## ID warga dipakai sebagai ID dialog.
func _on_event_bus_npc_line_requested(npc_id: String, text: String) -> void:
	if not is_active():
		_open(npc_id, {
			"node_id": npc_id,
			"speaker_id": npc_id,
			"speaker_name": DataManager.read_string(DataManager.get_actor(npc_id), "name", npc_id),
			"text": text,
		})
