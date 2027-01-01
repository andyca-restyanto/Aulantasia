class_name PartyMenu
extends CanvasLayer
## Menu party: menukar posisi Front/Back Row dan karakter cadangan, memasang perlengkapan lewat
## GearPanel, membuka isi tas lewat InventoryUI, memakai sihir penyembuh lewat FieldSpellUI, dan
## melihat peta dunia lewat WorldMapUI.
##
## Dibuka dengan aksi input `open_menu` di field; permainan dijeda selama menu terbuka.
## Guest punya bagian sendiri: tidak bisa dipindahkan dan perlengkapannya hanya bisa dilihat.
## Cara pakai: pilih satu anggota, lalu pilih tujuannya. Formasi disimpan di GameState.
## Tombol Save Game hanya tampil di titik simpan luar penginapan; di penginapan lewat penjaganya.
## Memuat tidak bisa di sini, hanya di TitleScreen lewat tombol Return to Title.
## Semua teks berasal dari `data/json/menu_text.json`.

const CARD_SCENE: PackedScene = preload("res://scenes/ui/PartyMemberCard.tscn")

var _slot_cards: Array[PartyMemberCard] = []
var _reserve_cards: Array[PartyMemberCard] = []
var _guest_cards: Array[PartyMemberCard] = []
## Kartu yang perlengkapannya sedang dibuka di GearPanel.
var _gear_card: PartyMemberCard
## Kartu yang rinciannya sedang ditampilkan.
var _detail_card: PartyMemberCard
## Kartu yang menunggu tujuan; `null` jika belum ada yang dipilih.
var _selected: PartyMemberCard
var _is_in_dialogue: bool = false

## WorldMapUI dibuka dari tas (Atlas), bukan dari tombolnya.
var _returns_to_inventory: bool = false

@onready var _page: Control = %Page
@onready var _gear_panel: GearPanel = %GearPanel
@onready var _gear_button: Button = %GearButton
@onready var _title_label: Label = %TitleLabel
@onready var _potch_label: Label = %PotchLabel
@onready var _inventory_button: Button = %InventoryButton
@onready var _inventory: InventoryUI = %InventoryUI
@onready var _field_spell_button: Button = %FieldSpellButton
@onready var _field_spells: FieldSpellUI = %FieldSpellUI
@onready var _world_map_button: Button = %WorldMapButton
@onready var _world_map: WorldMapUI = %WorldMapUI
@onready var _save_button: Button = %SaveButton
@onready var _settings_button: Button = %SettingsButton
@onready var _control_settings: ControlSettingsUI = %ControlSettingsUI
@onready var _title_button: Button = %ReturnToTitleButton
@onready var _confirm_panel: ConfirmPanel = %ConfirmPanel
@onready var _close_button: Button = %CloseButton
@onready var _front_label: Label = %FrontLabel
@onready var _front_row: HBoxContainer = %FrontRow
@onready var _back_label: Label = %BackLabel
@onready var _back_row: HBoxContainer = %BackRow
@onready var _guest_label: Label = %GuestLabel
@onready var _guest_row: HBoxContainer = %GuestRow
@onready var _reserve_label: Label = %ReserveLabel
@onready var _reserve_list: VBoxContainer = %ReserveList
@onready var _reserve_empty_label: Label = %ReserveEmptyLabel
@onready var _duty_label: Label = %DutyLabel
@onready var _send_to_reserve_button: Button = %SendToReserveButton
@onready var _hint_label: Label = %HintLabel
@onready var _detail_name_label: Label = %DetailNameLabel
@onready var _detail_stats_label: Label = %DetailStatsLabel
@onready var _detail_rune_label: Label = %DetailRuneLabel
@onready var _detail_spell_label: Label = %DetailSpellLabel
@onready var _detail_range_label: Label = %DetailRangeLabel


func _ready() -> void:
	hide()
	_title_label.text = _get_text("title")
	_inventory_button.text = _get_text("open_inventory")
	_field_spell_button.text = _get_text("open_field_spells")
	_world_map_button.text = _get_text("open_world_map")
	_save_button.text = _get_text("save_game")
	_settings_button.text = _get_text("settings")
	_title_button.text = _get_text("return_to_title")
	_close_button.text = _get_text("close")
	_front_label.text = _get_text("front_row")
	_back_label.text = _get_text("back_row")
	_reserve_empty_label.text = _get_text("reserve_empty")
	_gear_button.text = _get_text("gear")
	_send_to_reserve_button.text = _get_text("send_to_reserve")
	for slot: int in GameState.PARTY_SIZE:
		_slot_cards.append(
			_add_card(_front_row if GameState.is_front_row(slot) else _back_row, slot))
	_guest_label.text = _get_text("guest").format({"max": GameState.GUEST_SIZE})
	for index: int in GameState.GUEST_SIZE:
		_guest_cards.append(_add_card(_guest_row, PartyMemberCard.GUEST))

	_inventory_button.pressed.connect(_on_inventory_button_pressed)
	_inventory.closed.connect(_on_sub_page_closed.bind(_inventory_button))
	_field_spell_button.pressed.connect(_on_field_spell_button_pressed)
	_field_spells.closed.connect(_on_sub_page_closed.bind(_field_spell_button))
	_world_map_button.pressed.connect(_on_world_map_button_pressed)
	_world_map.closed.connect(_on_world_map_closed)
	_inventory.world_map_requested.connect(_on_inventory_world_map_requested)
	_inventory.return_home_requested.connect(_on_inventory_return_home_requested)
	_save_button.pressed.connect(_on_save_button_pressed)
	_settings_button.pressed.connect(_on_settings_button_pressed)
	_title_button.pressed.connect(_on_title_button_pressed)
	_control_settings.closed.connect(_on_control_settings_closed)
	_close_button.pressed.connect(close)
	_gear_button.pressed.connect(_on_gear_button_pressed)
	_gear_panel.closed.connect(_on_gear_panel_closed)
	_send_to_reserve_button.pressed.connect(_on_send_to_reserve_button_pressed)
	EventBus.party_changed.connect(_on_event_bus_party_changed)
	EventBus.dialogue_started.connect(_on_event_bus_dialogue_started)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)
	if get_tree().current_scene == self:
		open()


func _exit_tree() -> void:
	if visible:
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
	_select(null)
	_refresh()
	_save_button.visible = InnUI.can_save_from_menu(get_tree())
	_save_button.disabled = not _save_button.visible
	_potch_label.text = _get_text("potch").format({"amount": GameState.potch})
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

	var guests: Array[String] = GameState.guest_party
	for index: int in _guest_cards.size():
		_guest_cards[index].show_character(
			guests[index] if index < guests.size() else GameState.EMPTY_SLOT)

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
	_reserve_label.text = _get_text("reserve").format(
		{"count": reserve.size(), "max": GameState.get_reserve_limit()})
	_reserve_empty_label.visible = reserve.is_empty()
	var specialists: Array[String] = GameState.hq_specialists
	_duty_label.visible = not specialists.is_empty()
	_duty_label.text = _get_text("on_hq_duty").format({"names": ", ".join(
		PackedStringArray(specialists.map(_get_member_name)))})


func _select(card: PartyMemberCard) -> void:
	if _selected != null:
		_selected.set_selected(false)
	_selected = card
	_gear_button.disabled = card == null
	# Anggota aktif terakhir tidak boleh dikeluarkan dari party.
	_send_to_reserve_button.disabled = (
		card == null
		or card.slot == PartyMemberCard.RESERVE
		or GameState.active_party.size() <= 1
		or GameState.is_story_member(card.character_id))
	if card == null:
		_hint_label.text = _get_text("hint_pick")
		return
	card.set_selected(true)
	_hint_label.text = _get_text("hint_place").format({"name": _get_character_name(card)})


func _get_character_name(card: PartyMemberCard) -> String:
	return _get_member_name(card.character_id)


func _get_member_name(character_id: String) -> String:
	return CharacterNames.get_display_name(character_id)


## Menampilkan perlengkapan sebuah kartu; fokus kembali kepadanya setelah GearPanel ditutup.
func _open_gear(card: PartyMemberCard) -> void:
	_gear_card = card
	_select(null)
	_page.hide()
	_gear_panel.open(card.character_id, card.slot == PartyMemberCard.GUEST)


## Memindahkan isi kartu `from` ke `to`; penghuni lama `to` mengisi tempat `from`. Tokoh kunci fase
## cerita ini hanya bisa bertukar tempat dengan sesama anggota aktif.
func _move(from: PartyMemberCard, to: PartyMemberCard) -> void:
	var active: PartyMemberCard = from if to.slot == PartyMemberCard.RESERVE else to
	var other: PartyMemberCard = to if active == from else from
	var is_locked: bool = (
		other.slot == PartyMemberCard.RESERVE
		and GameState.is_story_member(active.character_id))
	if not is_locked:
		GameState.set_party_slot(active.slot, other.character_id)
	_show_detail(to)
	if is_locked:
		_hint_label.text = _get_text("story_locked").format(
			{"name": _get_character_name(active)})


func _show_detail(card: PartyMemberCard) -> void:
	_detail_card = card
	if _selected == null:
		var is_guest: bool = (
			card.slot == PartyMemberCard.GUEST and card.character_id != GameState.EMPTY_SLOT)
		_hint_label.text = _get_text("hint_guest" if is_guest else "hint_pick").format(
			{"name": _get_character_name(card)} if is_guest else {})
	if card.character_id == GameState.EMPTY_SLOT:
		_detail_name_label.text = _get_text("empty_slot")
		_detail_stats_label.text = ""
		_detail_rune_label.text = ""
		_detail_spell_label.text = ""
		_detail_spell_label.hide()
		_detail_range_label.text = ""
		return
	var data: Dictionary = DataManager.get_character(card.character_id)
	var title: String = DataManager.read_optional_string(data, "echo_title")
	_detail_name_label.text = DataManager.read_string(data, "name", card.character_id)
	# Nama Gema baru dikenal setelah Prasasti Cakrawala dibuka.
	if not title.is_empty() and GameState.get_flag(GameState.TABLET_UNLOCKED_FLAG):
		_detail_name_label.text = _get_text("echo_name").format(
			{"name": _detail_name_label.text, "title": title})

	var state: GameState.CharacterState = GameState.get_character_state(card.character_id)
	var gear: Dictionary[String, String] = state.equipped_gear
	var stats: Dictionary[String, int] = GameState.get_total_stats(state)
	var parts: PackedStringArray = []
	if card.slot != PartyMemberCard.GUEST:
		parts.append(_get_text("experience").format({
			"current": state.experience,
			"next": LevelRules.get_experience_to_next(state.level)}))
	for stat: String in stats:
		parts.append("%s %d" % [GearText.get_stat_name(stat), stats[stat]])
	# Serangan senjata yang dipakai pertarungan, termasuk hasil tempa (`WeaponForge`).
	parts.append(_get_text("weapon_attack").format({
		"name": WeaponForge.get_weapon_name(data, state.weapon_level),
		"level": state.weapon_level,
		"attack": WeaponForge.get_attack(data, state.weapon_level)}))
	var block_chance: float = GearRules.get_block_chance(gear)
	if block_chance > 0.0:
		parts.append("%s %s" % [
			GearText.get_block_name(), GearText.format_percent(block_chance)])
	_detail_stats_label.text = "     ".join(parts)
	_detail_rune_label.text = _describe_runes(card.character_id)
	_detail_spell_label.text = RuneText.describe_character_spells(state)
	_detail_spell_label.visible = not _detail_spell_label.text.is_empty()
	var notes: PackedStringArray = [DataManager.read_string(
		DataManager.get_entry("menu_text", "ranges"),
		DataManager.read_string(DataManager.read_dict(data, "weapon"), "range", ""), "")]
	for set_id: String in GearRules.get_worn_set_ids(gear):
		notes.append(GearText.describe_set_progress(set_id, gear))
	_detail_range_label.text = "     ".join(notes)


## Spell charge dan isi slot Rune. Slot yang belum terbuka tidak disebut.
func _describe_runes(character_id: String) -> String:
	var texts: Dictionary = DataManager.get_entry("menu_text", "runes")
	var slot_names: Dictionary = DataManager.read_dict(texts, "slots")
	var state: GameState.CharacterState = GameState.get_character_state(character_id)
	var parts: PackedStringArray = [DataManager.read_string(texts, "charges", "").format({
		"charges": "/".join(PackedStringArray(state.spell_charges.map(str)))})]
	for slot_name: String in RuneRules.SLOTS:
		if not GameState.is_rune_slot_unlocked(character_id, slot_name):
			continue
		var rune_id: String = state.equipped_runes[slot_name]
		var rune_text: String = (
			DataManager.read_string(texts, "empty", "") if rune_id.is_empty()
			else RuneText.get_rune_name(rune_id))
		parts.append(DataManager.read_string(texts, "slot", "").format({
			"slot": DataManager.read_string(slot_names, slot_name, slot_name), "rune": rune_text}))
	return "     ".join(parts)


func _get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "party"), key, "")


# --- Sinyal ---

func _on_card_pressed(card: PartyMemberCard) -> void:
	if card.slot == PartyMemberCard.GUEST:
		if card.character_id == GameState.EMPTY_SLOT:
			return
		if _selected == null:
			_open_gear(card)
		else:
			_hint_label.text = _get_text("guest_locked").format(
				{"name": _get_character_name(card)})
	elif card == _selected:
		_select(null)
	elif _selected == null or (
			_selected.slot == PartyMemberCard.RESERVE and card.slot == PartyMemberCard.RESERVE):
		if card.character_id != GameState.EMPTY_SLOT:
			_select(card)
	else:
		var from: PartyMemberCard = _selected
		_select(null)
		_move(from, card)


func _on_send_to_reserve_button_pressed() -> void:
	var card: PartyMemberCard = _selected
	_select(null)
	var is_on_duty: bool = not GameState.get_active_squad().is_empty()
	var is_full: bool = not is_on_duty and GameState.is_reserve_full()
	if not is_full and not is_on_duty:
		GameState.clear_party_slot(card.slot)
	card.grab_focus()
	# Setelah fokus, karena kartu yang menerima fokus menimpa petunjuknya.
	if is_on_duty:
		_hint_label.text = _get_text("squad_locked")
	elif is_full:
		_hint_label.text = _get_text("reserve_full").format({
			"max": GameState.get_reserve_limit(), "name": _get_character_name(card)})


func _on_gear_button_pressed() -> void:
	_open_gear(_selected)


func _on_gear_panel_closed() -> void:
	_page.show()
	_gear_card.grab_focus()


## InnUI menolak selama permainan dijeda, jadi menu ini ditutup dulu.
func _on_save_button_pressed() -> void:
	if not InnUI.can_save_from_menu(get_tree()):
		return
	close()
	EventBus.save_requested.emit()


func _on_settings_button_pressed() -> void:
	_select(null)
	_page.hide()
	_control_settings.open()


func _on_control_settings_closed() -> void:
	_page.show()
	_settings_button.grab_focus()


func _on_title_button_pressed() -> void:
	_select(null)
	# Selama ditanya, fokus tidak boleh berpindah ke menu di belakangnya.
	_page.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_DISABLED
	var is_confirmed: bool = await _confirm_panel.ask(
		_get_text("return_to_title_question"),
		_get_text("return_to_title_confirm"),
		_get_text("return_to_title_cancel"))
	if is_confirmed:
		# Permainan tetap dijeda sampai menu ini ikut dilepas bersama scene-nya.
		EventBus.scene_change_requested.emit(
			ProjectSettings.get_setting("application/run/main_scene", ""), "")
		return
	_page.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_INHERITED
	_title_button.grab_focus()


func _on_inventory_button_pressed() -> void:
	_select(null)
	_page.hide()
	_inventory.open()


func _on_field_spell_button_pressed() -> void:
	_select(null)
	_page.hide()
	_field_spells.open()


func _on_world_map_button_pressed() -> void:
	_select(null)
	_page.hide()
	_world_map.open()


## World Map dibuka lewat Atlas di tas, jadi menutupnya kembali ke tas.
func _on_inventory_world_map_requested() -> void:
	_returns_to_inventory = true
	_world_map.open()


func _on_inventory_return_home_requested() -> void:
	var texts: Dictionary = DataManager.get_entry("menu_text", "waystone")
	var is_confirmed: bool = await _confirm_panel.ask(
		DataManager.read_string(texts, "return_confirm", ""),
		DataManager.read_string(texts, "return_yes", ""),
		DataManager.read_string(texts, "return_no", ""))
	if not is_confirmed:
		_inventory.resume()
		return
	close()
	WaystoneRules.return_home()


func _on_world_map_closed() -> void:
	if _returns_to_inventory:
		_returns_to_inventory = false
		_inventory.resume()
		return
	_on_sub_page_closed(_world_map_button)


## HP dan MP bisa berubah karena item atau sihir yang dipakai, dan Nama Gema muncul setelah Prasasti
## dibuka. Fokusnya kembali ke `button`, yang membuka halaman itu.
func _on_sub_page_closed(button: Button) -> void:
	_refresh()
	if is_instance_valid(_detail_card):
		_show_detail(_detail_card)
	_page.show()
	button.grab_focus()


func _on_event_bus_party_changed(_party_slots: Array[String]) -> void:
	if visible:
		_refresh()


func _on_event_bus_dialogue_started(_dialogue_id: String) -> void:
	_is_in_dialogue = true


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	_is_in_dialogue = false
