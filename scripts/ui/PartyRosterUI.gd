class_name PartyRosterUI
extends CanvasLayer
## Layar memilih siapa yang ikut di party aktif, untuk dua keperluan:
##
## - Pilihan party penuh: terbuka sendiri setelah dialog perekrutan selesai bila tidak ada slot
##   kosong. Pemain memilih satu dari anggota aktif atau anggota baru untuk pergi ke bar markas.
##   Layar ini tidak bisa ditutup tanpa memilih.
## - Tokoh kunci wajib: terbuka sendiri setelah dialog bila tokoh kunci fase cerita masuk party
##   yang penuh dan menggeser seseorang (`GameState.get_pending_story_swap()`). Pemain memilih anggota
##   lain yang keluar, atau membiarkan yang tergeser tetap di luar. Yang keluar pindah ke cadangan, atau
##   ke bar markas bila cadangan sudah penuh. Juga tidak bisa ditutup tanpa memilih.
## - Bar markas: dibuka Penjaga Bar (aksi dialog `open_party_bar`). Pemain menukar anggota aktif
##   dengan yang menunggu di bar atau cadangan, menukar cadangan dengan yang menunggu di bar satu
##   lawan satu (juga saat cadangan penuh), mengajak yang menunggu ke cadangan bila masih ada tempat,
##   dan menitipkan anggota aktif atau cadangan di bar.
##
## Datanya di GameState (`waiting_party`, `swap_into_party()`, `swap_reserve_with_bar()`,
## `call_from_hq_bar()`, `send_to_hq_bar()`, `send_reserve_to_hq_bar()`); semua teks
## berasal dari `party_roster` di `data/json/menu_text.json`.

const CARD_SCENE: PackedScene = preload("res://scenes/ui/PartyMemberCard.tscn")
## Jeda setelah dialog atau pindah scene, supaya adegan lanjutannya sempat mulai lebih dulu.
const CHOICE_DELAY: float = 0.35

var _slot_cards: Array[PartyMemberCard] = []
var _waiting_cards: Array[PartyMemberCard] = []
var _reserve_cards: Array[PartyMemberCard] = []
## Anggota baru yang sedang diputuskan; kosong saat dibuka dari Penjaga Bar.
var _new_member_id: String = GameState.EMPTY_SLOT
## Tokoh kunci yang baru masuk; tidak kosong selama mode tokoh kunci wajib (`_new_member_id` lalu
## berisi anggota yang tergeser olehnya).
var _story_member_id: String = GameState.EMPTY_SLOT
## Kartu yang menunggu tujuan di bar; `null` jika belum ada yang dipilih.
var _selected: PartyMemberCard
var _is_in_dialogue: bool = false
var _idle_seconds: float = 0.0

@onready var _page: Control = %Page
@onready var _title_label: Label = %TitleLabel
@onready var _close_button: Button = %CloseButton
@onready var _front_label: Label = %FrontLabel
@onready var _front_row: HBoxContainer = %FrontRow
@onready var _back_label: Label = %BackLabel
@onready var _back_row: HBoxContainer = %BackRow
@onready var _waiting_label: Label = %WaitingLabel
@onready var _waiting_list: VBoxContainer = %WaitingList
@onready var _waiting_empty_label: Label = %WaitingEmptyLabel
@onready var _reserve_label: Label = %ReserveLabel
@onready var _reserve_list: VBoxContainer = %ReserveList
@onready var _send_button: Button = %SendToBarButton
@onready var _hint_label: Label = %HintLabel
@onready var _confirm_panel: ConfirmPanel = %ConfirmPanel


func _ready() -> void:
	hide()
	_close_button.text = _get_text("close")
	_front_label.text = _get_text("front_row")
	_back_label.text = _get_text("back_row")
	_waiting_empty_label.text = _get_text("waiting_empty")
	_send_button.text = _get_text("send_to_bar")
	for slot: int in GameState.PARTY_SIZE:
		_slot_cards.append(
			_add_card(_front_row if GameState.is_front_row(slot) else _back_row, slot))
	_close_button.pressed.connect(close)
	_send_button.pressed.connect(_on_send_button_pressed)
	EventBus.party_bar_requested.connect(_on_event_bus_party_bar_requested)
	EventBus.dialogue_started.connect(_on_event_bus_dialogue_started)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)


func _exit_tree() -> void:
	if visible:
		get_tree().paused = false


## Pilihan party penuh baru ditawarkan saat tidak ada dialog, menu, atau perpindahan scene.
func _process(delta: float) -> void:
	if visible or (
			GameState.get_pending_party_choice() == GameState.EMPTY_SLOT
			and GameState.get_pending_story_swap().is_empty()):
		return
	# Selama tim cerita bertugas pilihannya ditunda sampai party asalnya kembali.
	if not GameState.get_active_squad().is_empty():
		return
	if _is_in_dialogue or get_tree().paused or SceneFlow.is_changing_scene():
		_idle_seconds = 0.0
		return
	_idle_seconds += delta
	if _idle_seconds >= CHOICE_DELAY:
		_idle_seconds = 0.0
		if GameState.get_pending_party_choice() != GameState.EMPTY_SLOT:
			_open(GameState.get_pending_party_choice())
		else:
			_open_story_swap(GameState.get_pending_story_swap())


func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	if event.is_action_pressed(&"ui_cancel") or event.is_action_pressed(&"open_menu"):
		get_viewport().set_input_as_handled()
		if _selected != null:
			_select(null)
		elif not _is_choosing():
			close()


## Hanya untuk mode bar; pilihan party penuh selesai setelah pemain memutuskan.
func close() -> void:
	if not visible or _is_choosing():
		return
	_hide()


func _is_choosing() -> bool:
	return _new_member_id != GameState.EMPTY_SLOT


func _is_story_swap() -> bool:
	return _story_member_id != GameState.EMPTY_SLOT


## Mode tokoh kunci wajib: `swap` dari `GameState.get_pending_story_swap()`.
func _open_story_swap(swap: Dictionary) -> void:
	if swap.is_empty() or visible or get_tree().paused:
		return
	_story_member_id = DataManager.read_string(swap, "member", GameState.EMPTY_SLOT)
	_open(DataManager.read_string(swap, "displaced", GameState.EMPTY_SLOT))
	if not visible:
		_story_member_id = GameState.EMPTY_SLOT


## `new_member_id` kosong = mode bar.
func _open(new_member_id: String) -> void:
	if visible or get_tree().paused:
		return
	_new_member_id = new_member_id
	get_tree().paused = true
	_title_label.text = _get_text(
		"story_title" if _is_story_swap() else "choice_title" if _is_choosing() else "bar_title")
	_close_button.visible = not _is_choosing()
	_send_button.visible = not _is_choosing()
	_select(null)
	_refresh()
	show()
	if _is_choosing():
		_waiting_cards[0].grab_focus()
	else:
		_slot_cards[0].grab_focus()


func _hide() -> void:
	_select(null)
	_new_member_id = GameState.EMPTY_SLOT
	_story_member_id = GameState.EMPTY_SLOT
	hide()
	get_tree().paused = false


# --- Kartu ---

func _add_card(parent: Container, slot: int) -> PartyMemberCard:
	var card: PartyMemberCard = CARD_SCENE.instantiate()
	card.slot = slot
	parent.add_child(card)
	card.pressed.connect(_on_card_pressed.bind(card))
	return card


func _refresh() -> void:
	var slots: Array[String] = GameState.get_party_slots()
	for slot: int in slots.size():
		_slot_cards[slot].show_character(slots[slot])
	var waiting: Array[String] = GameState.waiting_party
	var reserve: Array[String] = GameState.reserve_party
	if _is_choosing():
		waiting = [_new_member_id]
		reserve = []
	_fill_list(_waiting_list, _waiting_cards, waiting)
	_fill_list(_reserve_list, _reserve_cards, reserve)
	var list_key: String = "waiting"
	if _is_story_swap():
		list_key = "story_leaving"
	elif _is_choosing():
		list_key = "new_member"
	_waiting_label.text = _get_text(list_key).format(
		{"count": waiting.size()})
	_waiting_empty_label.visible = waiting.is_empty()
	_reserve_label.text = _get_text("reserve").format(
		{"count": reserve.size(), "max": GameState.get_reserve_limit()})
	_reserve_label.visible = not reserve.is_empty()


func _fill_list(
		list: VBoxContainer, cards: Array[PartyMemberCard], character_ids: Array[String]) -> void:
	while cards.size() < character_ids.size():
		cards.append(_add_card(list, PartyMemberCard.RESERVE))
	while cards.size() > character_ids.size():
		var surplus: PartyMemberCard = cards.pop_back()
		if surplus.has_focus():
			_slot_cards[0].grab_focus()
		surplus.queue_free()
	for index: int in character_ids.size():
		cards[index].show_character(character_ids[index])


func _select(card: PartyMemberCard) -> void:
	if _selected != null:
		_selected.set_selected(false)
	_selected = card
	var is_waiting: bool = _waiting_cards.has(card)
	_send_button.text = _get_text("to_reserve" if is_waiting else "send_to_bar")
	if card == null:
		_send_button.disabled = true
	elif is_waiting:
		_send_button.disabled = GameState.is_reserve_full()
	elif _reserve_cards.has(card):
		_send_button.disabled = false
	else:
		_send_button.disabled = not GameState.can_leave_party(card.character_id)
	if card != null:
		card.set_selected(true)
		_hint_label.text = _get_text("hint_place").format({"name": _get_name(card.character_id)})
		if is_waiting and GameState.is_reserve_full():
			_hint_label.text = _get_text("reserve_full_swap").format(
				{"name": _get_name(card.character_id), "max": GameState.get_reserve_limit()})
	elif _is_story_swap():
		_hint_label.text = _get_text(
			"story_hint_bar" if GameState.is_awaiting_hq_bar(_new_member_id) else "story_hint").format({
				"member": _get_name(_story_member_id), "name": _get_name(_new_member_id),
				"max": GameState.get_reserve_limit()})
	elif _is_choosing():
		_hint_label.text = _get_text("choice_hint").format({"name": _get_name(_new_member_id)})
	else:
		_hint_label.text = _get_text("hint_pick")


# --- Pilihan party penuh ---

## Menekan anggota aktif mengirimnya ke bar dan memasukkan anggota baru; menekan anggota baru
## berarti ia sendiri yang pergi dulu.
func _choose(card: PartyMemberCard) -> void:
	var is_new_member: bool = card.slot == PartyMemberCard.RESERVE
	if (
			not is_new_member and card.character_id != GameState.EMPTY_SLOT
			and not GameState.can_leave_party(card.character_id)):
		_hint_label.text = _get_text("must_stay").format({"name": _get_name(card.character_id)})
		return
	_select(null)
	var question: String = "choice_wait" if is_new_member else "choice_swap"
	# Slotnya bisa kosong bila anggotanya dipinjam cerita setelah perekrutan.
	if card.character_id == GameState.EMPTY_SLOT:
		question = "choice_join"
	if _is_story_swap():
		question = "story_keep_out" if is_new_member else "story_swap"
		if card.character_id == GameState.EMPTY_SLOT:
			question = "choice_join"
	_page.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_DISABLED
	var is_confirmed: bool = await _confirm_panel.ask(
		_get_text(question).format({
			"name": _get_name(_new_member_id), "leaving": _get_name(card.character_id)}),
		_get_text("confirm"), _get_text("cancel"))
	_page.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_INHERITED
	if not is_confirmed:
		card.grab_focus()
		return
	if not is_new_member and not GameState.swap_into_party(card.slot, _new_member_id):
		card.grab_focus()
		return
	if _is_story_swap():
		GameState.finish_story_swap()
	else:
		GameState.finish_party_choice()
	_hide()


# --- Bar markas ---

## Kartu daftar (cadangan atau bar) ke kartu di daftar yang lain: tukar satu lawan satu.
func _swap_lists(first: PartyMemberCard, second: PartyMemberCard) -> void:
	var reserve: PartyMemberCard = first if _reserve_cards.has(first) else second
	var waiting: PartyMemberCard = second if reserve == first else first
	GameState.swap_reserve_with_bar(reserve.character_id, waiting.character_id)


func _is_list_card(card: PartyMemberCard) -> bool:
	return card != null and card.slot == PartyMemberCard.RESERVE


func _move(from: PartyMemberCard, to: PartyMemberCard) -> void:
	var active: PartyMemberCard = from if from.slot != PartyMemberCard.RESERVE else to
	var other: PartyMemberCard = to if active == from else from
	if other.slot != PartyMemberCard.RESERVE:
		GameState.set_party_slot(to.slot, from.character_id)
	elif (
			active.character_id != GameState.EMPTY_SLOT
			and not GameState.can_leave_party(active.character_id)):
		_hint_label.text = _get_text("must_stay").format(
			{"name": _get_name(active.character_id)})
	else:
		GameState.swap_into_party(active.slot, other.character_id)


func _get_name(character_id: String) -> String:
	if character_id == GameState.EMPTY_SLOT:
		return ""
	return CharacterNames.get_display_name(character_id)


func _get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "party_roster"), key, "")


# --- Sinyal ---

func _on_card_pressed(card: PartyMemberCard) -> void:
	if _is_choosing():
		_choose(card)
	elif card == _selected:
		_select(null)
	elif _is_list_card(_selected) and _is_list_card(card):
		# Cadangan dan bar saling bertukar; sesama daftar hanya berganti pilihan.
		if _waiting_cards.has(_selected) == _waiting_cards.has(card):
			_select(card)
		else:
			var first: PartyMemberCard = _selected
			_select(null)
			_swap_lists(first, card)
			_refresh()
	elif _selected == null:
		if card.character_id != GameState.EMPTY_SLOT:
			_select(card)
	else:
		var from: PartyMemberCard = _selected
		_select(null)
		_move(from, card)
		_refresh()


func _on_send_button_pressed() -> void:
	var card: PartyMemberCard = _selected
	var character_id: String = card.character_id
	_select(null)
	if _waiting_cards.has(card):
		GameState.call_from_hq_bar(character_id)
	elif _reserve_cards.has(card):
		GameState.send_reserve_to_hq_bar(character_id)
	else:
		GameState.send_to_hq_bar(card.slot)
	_refresh()
	# Kartu daftar bisa sudah dibuang karena daftarnya memendek.
	if is_instance_valid(card) and not card.is_queued_for_deletion():
		card.grab_focus()
	else:
		_slot_cards[0].grab_focus()


func _on_event_bus_party_bar_requested() -> void:
	_open(GameState.EMPTY_SLOT)


func _on_event_bus_dialogue_started(_dialogue_id: String) -> void:
	_is_in_dialogue = true


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	_is_in_dialogue = false
