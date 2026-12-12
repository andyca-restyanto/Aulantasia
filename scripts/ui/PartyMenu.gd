class_name PartyMenu
extends CanvasLayer
## Menu formasi: menukar posisi Front/Back Row dan karakter cadangan.
##
## Dibuka dengan aksi input `open_menu` di field; permainan dijeda selama menu terbuka.
## Cara pakai: pilih satu anggota, lalu pilih tujuannya. Formasi disimpan di GameState.
## Semua teks berasal dari `data/json/menu_text.json`.

const CARD_SCENE: PackedScene = preload("res://scenes/ui/PartyMemberCard.tscn")

var _slot_cards: Array[PartyMemberCard] = []
var _reserve_cards: Array[PartyMemberCard] = []
## Kartu yang menunggu tujuan; `null` jika belum ada yang dipilih.
var _selected: PartyMemberCard
var _is_in_dialogue: bool = false
## Menu disembunyikan sementara karena FirmamentTabletUI sedang terbuka di atasnya.
var _is_waiting_for_tablet: bool = false

@onready var _title_label: Label = %TitleLabel
@onready var _save_load_panel: SaveLoadPanel = %SaveLoadPanel
@onready var _tablet_button: Button = %TabletButton
@onready var _close_button: Button = %CloseButton
@onready var _front_label: Label = %FrontLabel
@onready var _front_row: HBoxContainer = %FrontRow
@onready var _back_label: Label = %BackLabel
@onready var _back_row: HBoxContainer = %BackRow
@onready var _reserve_label: Label = %ReserveLabel
@onready var _reserve_list: VBoxContainer = %ReserveList
@onready var _reserve_empty_label: Label = %ReserveEmptyLabel
@onready var _send_to_reserve_button: Button = %SendToReserveButton
@onready var _hint_label: Label = %HintLabel
@onready var _detail_name_label: Label = %DetailNameLabel
@onready var _detail_stats_label: Label = %DetailStatsLabel
@onready var _detail_range_label: Label = %DetailRangeLabel


func _ready() -> void:
	hide()
	_title_label.text = _get_text("title")
	_tablet_button.text = _get_text("open_tablet")
	_close_button.text = _get_text("close")
	_front_label.text = _get_text("front_row")
	_back_label.text = _get_text("back_row")
	_reserve_empty_label.text = _get_text("reserve_empty")
	_send_to_reserve_button.text = _get_text("send_to_reserve")
	for slot: int in GameState.PARTY_SIZE:
		_slot_cards.append(
			_add_card(_front_row if GameState.is_front_row(slot) else _back_row, slot))

	_tablet_button.pressed.connect(_on_tablet_button_pressed)
	_close_button.pressed.connect(close)
	_send_to_reserve_button.pressed.connect(_on_send_to_reserve_button_pressed)
	EventBus.party_changed.connect(_on_event_bus_party_changed)
	EventBus.dialogue_started.connect(_on_event_bus_dialogue_started)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)
	EventBus.firmament_tablet_closed.connect(_on_event_bus_firmament_tablet_closed)
	if get_tree().current_scene == self:
		open()


func _exit_tree() -> void:
	if visible or _is_waiting_for_tablet:
		get_tree().paused = false


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"open_menu"):
		if visible:
			close()
		elif not open():
			return
	elif visible and event.is_action_pressed(&"ui_cancel"):
		if _selected != null:
			_select(null)
		else:
			close()
	else:
		return
	get_viewport().set_input_as_handled()


## Mengembalikan `false` jika menu tidak boleh dibuka (dialog berjalan atau permainan dijeda).
func open() -> bool:
	if visible or _is_in_dialogue or get_tree().paused:
		return false
	get_tree().paused = true
	_tablet_button.disabled = not EventBus.firmament_tablet_requested.has_connections()
	_select(null)
	_refresh()
	_save_load_panel.refresh()
	show()
	_slot_cards[0].grab_focus()
	return true


func close() -> void:
	if not visible:
		return
	_select(null)
	hide()
	get_tree().paused = false


# --- Kartu ---

func _add_card(parent: Container, slot: int) -> PartyMemberCard:
	var card: PartyMemberCard = CARD_SCENE.instantiate()
	card.slot = slot
	parent.add_child(card)
	card.pressed.connect(_on_card_pressed.bind(card))
	card.focus_entered.connect(_show_detail.bind(card))
	card.mouse_entered.connect(_show_detail.bind(card))
	return card


func _refresh() -> void:
	var slots: Array[String] = GameState.get_party_slots()
	for slot: int in slots.size():
		_slot_cards[slot].show_character(slots[slot])

	var reserve: Array[String] = GameState.reserve_party
	while _reserve_cards.size() < reserve.size():
		_reserve_cards.append(_add_card(_reserve_list, PartyMemberCard.RESERVE))
	while _reserve_cards.size() > reserve.size():
		var surplus: PartyMemberCard = _reserve_cards.pop_back()
		if surplus.has_focus():
			_slot_cards[0].grab_focus()
		surplus.queue_free()
	for index: int in reserve.size():
		_reserve_cards[index].show_character(reserve[index])
	_reserve_label.text = _get_text("reserve").format({"count": reserve.size()})
	_reserve_empty_label.visible = reserve.is_empty()


func _select(card: PartyMemberCard) -> void:
	if _selected != null:
		_selected.set_selected(false)
	_selected = card
	# Anggota aktif terakhir tidak boleh dikeluarkan dari party.
	_send_to_reserve_button.disabled = (
		card == null
		or card.slot == PartyMemberCard.RESERVE
		or GameState.active_party.size() <= 1)
	if card == null:
		_hint_label.text = _get_text("hint_pick")
		return
	card.set_selected(true)
	_hint_label.text = _get_text("hint_place").format({
		"name": DataManager.read_string(
			DataManager.get_character(card.character_id), "name", card.character_id)})


## Memindahkan isi kartu `from` ke `to`; penghuni lama `to` mengisi tempat `from`.
func _move(from: PartyMemberCard, to: PartyMemberCard) -> void:
	if to.slot == PartyMemberCard.RESERVE:
		GameState.set_party_slot(from.slot, to.character_id)
	else:
		GameState.set_party_slot(to.slot, from.character_id)


func _show_detail(card: PartyMemberCard) -> void:
	if card.character_id == GameState.EMPTY_SLOT:
		_detail_name_label.text = _get_text("empty_slot")
		_detail_stats_label.text = ""
		_detail_range_label.text = ""
		return
	var data: Dictionary = DataManager.get_character(card.character_id)
	var title: String = DataManager.read_optional_string(data, "echo_title")
	_detail_name_label.text = DataManager.read_string(data, "name", card.character_id)
	if not title.is_empty():
		_detail_name_label.text += "  -  " + title

	var stats: Dictionary = DataManager.read_dict(data, "base_stats")
	var stat_names: Dictionary = DataManager.get_entry("menu_text", "stats")
	var parts: PackedStringArray = []
	for stat: String in stat_names:
		parts.append("%s %d" % [
			DataManager.read_string(stat_names, stat, stat), DataManager.read_int(stats, stat, 0)])
	_detail_stats_label.text = "     ".join(parts)
	_detail_range_label.text = DataManager.read_string(
		DataManager.get_entry("menu_text", "ranges"),
		DataManager.read_string(DataManager.read_dict(data, "weapon"), "range", ""), "")


func _get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "party"), key, "")


# --- Sinyal ---

func _on_card_pressed(card: PartyMemberCard) -> void:
	if card == _selected:
		_select(null)
	elif _selected == null or (
			_selected.slot == PartyMemberCard.RESERVE and card.slot == PartyMemberCard.RESERVE):
		if card.character_id != GameState.EMPTY_SLOT:
			_select(card)
	else:
		var from: PartyMemberCard = _selected
		_select(null)
		_move(from, card)
		_show_detail(card)


func _on_send_to_reserve_button_pressed() -> void:
	var card: PartyMemberCard = _selected
	_select(null)
	GameState.clear_party_slot(card.slot)
	card.grab_focus()


func _on_tablet_button_pressed() -> void:
	_select(null)
	_is_waiting_for_tablet = true
	hide()
	EventBus.firmament_tablet_requested.emit()


func _on_event_bus_firmament_tablet_closed() -> void:
	if _is_waiting_for_tablet:
		_is_waiting_for_tablet = false
		show()
		_tablet_button.grab_focus()


func _on_event_bus_party_changed(_party_slots: Array[String]) -> void:
	if visible:
		_refresh()


func _on_event_bus_dialogue_started(_dialogue_id: String) -> void:
	_is_in_dialogue = true


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	_is_in_dialogue = false
