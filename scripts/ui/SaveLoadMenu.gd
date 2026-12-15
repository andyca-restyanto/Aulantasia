class_name SaveLoadMenu
extends Control
## Daftar slot simpanan di atas menu lain. Panggil dengan `await choose_slot(...)`, lalu pemanggil
## yang menyimpan (InnUI) atau memuat (TitleScreen, GameOverUI) slot pilihannya.
##
## Saat menyimpan, slot yang sudah terisi ditanyakan dulu sebelum ditimpa. Saat memuat, slot yang
## kosong atau rusak tidak bisa dipilih.

signal _answered(slot_id: int)

enum Mode { SAVE, LOAD }

const CARD_SCENE: PackedScene = preload("res://scenes/ui/SaveSlotCard.tscn")

var _mode: Mode = Mode.LOAD
var _cards: Array[SaveSlotCard] = []

@onready var _page: Control = %Page
@onready var _title_label: Label = %TitleLabel
@onready var _hint_label: Label = %HintLabel
@onready var _slot_list: VBoxContainer = %SlotList
@onready var _close_button: Button = %CloseButton
@onready var _confirm_panel: ConfirmPanel = %ConfirmPanel


func _ready() -> void:
	hide()
	_close_button.text = SaveSlotCard.read_text("cancel")
	_close_button.pressed.connect(_answered.emit.bind(GameState.NO_SAVE_SLOT))
	for slot_id: int in range(1, GameState.SAVE_SLOT_COUNT + 1):
		var card: SaveSlotCard = CARD_SCENE.instantiate()
		card.slot_id = slot_id
		_slot_list.add_child(card)
		card.pressed.connect(_on_card_pressed.bind(card))
		_cards.append(card)


## Berjalan sebelum menu induknya, jadi Batal hanya menutup daftar ini.
func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	get_viewport().set_input_as_handled()
	if event.is_action_pressed(&"ui_cancel") or event.is_action_pressed(&"open_menu"):
		_answered.emit(GameState.NO_SAVE_SLOT)


## Menunggu pemain memilih slot; `GameState.NO_SAVE_SLOT` bila batal. `title` menggantikan judul
## bawaannya.
func choose_slot(mode: Mode, title: String = "") -> int:
	_mode = mode
	var is_saving: bool = mode == Mode.SAVE
	_title_label.text = (
		SaveSlotCard.read_text("title_save" if is_saving else "title_load") if title.is_empty()
		else title)
	_hint_label.text = SaveSlotCard.read_text("hint_save" if is_saving else "hint_load")
	var latest_slot: int = GameState.get_latest_slot()
	for card: SaveSlotCard in _cards:
		var summary: GameState.SaveSummary = GameState.get_slot_summary(card.slot_id)
		card.refresh(summary, card.slot_id == latest_slot, is_saving or summary != null)
	show()
	_focus_first_card(_get_save_focus() if is_saving else latest_slot)
	var slot_id: int = await _answered
	hide()
	return slot_id


## Slot permainan ini, atau slot kosong pertama bila belum pernah menyimpan.
func _get_save_focus() -> int:
	if GameState.active_slot != GameState.NO_SAVE_SLOT:
		return GameState.active_slot
	for card: SaveSlotCard in _cards:
		if not GameState.has_save(card.slot_id):
			return card.slot_id
	return _cards[0].slot_id


func _focus_first_card(slot_id: int) -> void:
	for card: SaveSlotCard in _cards:
		if card.slot_id == slot_id:
			card.grab_focus()
			return
	_close_button.grab_focus()


func _on_card_pressed(card: SaveSlotCard) -> void:
	if _mode == Mode.SAVE and GameState.has_save(card.slot_id):
		# Selama ditanya, fokus tidak boleh berpindah ke daftar di belakangnya.
		_page.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_DISABLED
		var is_confirmed: bool = await _confirm_panel.ask(
			SaveSlotCard.read_text("overwrite_question").format({"number": card.slot_id}),
			SaveSlotCard.read_text("overwrite_confirm"),
			SaveSlotCard.read_text("cancel"))
		_page.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_INHERITED
		if not is_confirmed:
			card.grab_focus()
			return
	_answered.emit(card.slot_id)
