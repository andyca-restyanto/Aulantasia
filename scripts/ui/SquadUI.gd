class_name SquadUI
extends CanvasLayer
## Layar membagi petarung menjadi beberapa tim (`squads.json`), dibuka aksi dialog `open_squads`.
##
## Kolomnya satu untuk tiap tim: pemimpinnya tetap, dan sisanya diisi pemain. Menekan nama di daftar
## petarung memasukkannya ke slot yang dipilih, atau ke slot kosong pertama; menekan anggota yang sudah
## terpasang mengeluarkannya. Tim baru bisa berangkat setelah semuanya lengkap. Aturannya di SquadRules,
## perubahannya lewat GameState (`set_squad()`, `start_squad()`), teksnya `squads` di `menu_text.json`.

const ROW_STYLE: StringName = &"CompactButton"
const SELECTED_STYLE: StringName = &"SelectedCardButton"
const COLUMN_WIDTH: float = 440.0
const TITLE_SIZE: int = 32
const SMALL_SIZE: int = 22
const TITLE_COLOR: Color = Color(0.98, 0.83, 0.5)
const MUTED_COLOR: Color = Color(0.7, 0.72, 0.8)

## Slot kosong yang dipilih pemain; `""` = pakai slot kosong pertama.
var _selected_squad: String = ""
## Tombol yang dicari lagi setelah isi layar disusun ulang: kunci bebas -> Button.
var _buttons: Dictionary[String, Button] = {}

@onready var _page: Control = %Page
@onready var _title_label: Label = %TitleLabel
@onready var _fill_button: Button = %FillButton
@onready var _close_button: Button = %CloseButton
@onready var _columns: HBoxContainer = %Columns
@onready var _free_label: Label = %FreeLabel
@onready var _free_list: VBoxContainer = %FreeList
@onready var _hint_label: Label = %HintLabel
@onready var _confirm_panel: ConfirmPanel = %ConfirmPanel


func _ready() -> void:
	hide()
	_title_label.text = _get_text("title")
	_fill_button.text = _get_text("fill")
	_close_button.text = _get_text("close")
	_free_label.text = _get_text("free")
	_fill_button.pressed.connect(_on_fill_button_pressed)
	_close_button.pressed.connect(close)
	EventBus.squads_requested.connect(open)


func _exit_tree() -> void:
	if visible:
		get_tree().paused = false


func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	if event.is_action_pressed(&"ui_cancel") or event.is_action_pressed(&"open_menu"):
		get_viewport().set_input_as_handled()
		if _selected_squad.is_empty():
			close()
		else:
			_selected_squad = ""
			_rebuild("fill")


func open() -> void:
	if visible or get_tree().paused or not SquadRules.is_open():
		return
	get_tree().paused = true
	_selected_squad = ""
	show()
	_rebuild("fill")
	_hint_label.text = _get_text("hint").format({"count": SquadRules.get_squad_size()})


func close() -> void:
	if not visible:
		return
	hide()
	get_tree().paused = false


## Menyusun ulang seluruh isi layar, lalu memusatkan fokus ke `focus_key` bila tombolnya ada.
func _rebuild(focus_key: String) -> void:
	_buttons.clear()
	_buttons["fill"] = _fill_button
	for list: Node in [_columns, _free_list]:
		for child: Node in list.get_children():
			list.remove_child(child)
			child.queue_free()
	for squad_id: String in SquadRules.get_squad_ids():
		_add_column(squad_id)
	for character_id: String in SquadRules.get_fighters():
		if GameState.get_squad_of(character_id).is_empty():
			var row: Button = _add_button(_free_list, "free_" + character_id, _describe(character_id))
			row.pressed.connect(_on_free_pressed.bind(character_id))
	var focus: Button = _buttons.get(focus_key, _fill_button)
	if focus.disabled:
		focus = _fill_button
	focus.grab_focus()


func _add_column(squad_id: String) -> void:
	var column: VBoxContainer = VBoxContainer.new()
	column.custom_minimum_size.x = COLUMN_WIDTH
	column.add_theme_constant_override(&"separation", 10)
	_columns.add_child(column)
	var leader: String = SquadRules.get_leader(squad_id)
	_add_label(column, SquadRules.get_text(squad_id, "place"), TITLE_SIZE, TITLE_COLOR)
	_add_label(column, SquadRules.get_text(squad_id, "hint"), SMALL_SIZE, MUTED_COLOR)
	var is_done: bool = SquadRules.is_done(squad_id)
	var members: Array[String] = GameState.get_squad(squad_id)
	_add_label(column, _get_text("leader"), SMALL_SIZE, TITLE_COLOR)
	for index: int in SquadRules.get_squad_size():
		var key: String = "%s_%d" % [squad_id, index]
		if index >= members.size():
			var empty: Button = _add_button(column, key, _get_text("empty"))
			empty.disabled = is_done
			if _selected_squad == squad_id and index == members.size():
				empty.theme_type_variation = SELECTED_STYLE
			empty.pressed.connect(_on_empty_pressed.bind(squad_id, key))
			continue
		var member: String = members[index]
		var text: String = _describe(member)
		var button: Button = _add_button(column, key, text)
		button.disabled = is_done or member == leader
		button.pressed.connect(_on_member_pressed.bind(squad_id, member))
	var has_healer: bool = members.any(SquadRules.can_heal)
	_add_label(
		column, "" if is_done or has_healer else _get_text("no_healer"), SMALL_SIZE,
		Color(1, 0.62, 0.5))
	var start: Button = _add_button(
		column, "start_" + squad_id, _get_text("done" if is_done else "start"))
	start.alignment = HORIZONTAL_ALIGNMENT_CENTER
	start.disabled = is_done or not GameState.are_squads_ready()
	start.pressed.connect(_on_start_pressed.bind(squad_id))


func _add_label(parent: Node, text: String, font_size: int, color: Color) -> void:
	var label: Label = Label.new()
	label.text = text
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_font_size_override(&"font_size", font_size)
	label.add_theme_color_override(&"font_color", color)
	# Dua baris, supaya tombol ketiga kolom tetap sejajar.
	if font_size == SMALL_SIZE:
		label.custom_minimum_size.y = font_size * 3.0
	parent.add_child(label)


func _add_button(parent: Node, key: String, text: String) -> Button:
	var button: Button = Button.new()
	button.text = text
	button.theme_type_variation = ROW_STYLE
	button.alignment = HORIZONTAL_ALIGNMENT_LEFT
	button.clip_text = true
	button.custom_minimum_size.y = 62.0
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	parent.add_child(button)
	_buttons[key] = button
	return button


func _describe(character_id: String) -> String:
	return _get_text("healer" if SquadRules.can_heal(character_id) else "member").format({
		"name": CharacterNames.get_display_name(character_id),
		"level": GameState.get_character_state(character_id).level,
		"range": SquadRules.get_weapon_range(character_id)})


func _find_open_squad() -> String:
	for squad_id: String in SquadRules.get_squad_ids():
		if (
				not SquadRules.is_done(squad_id)
				and GameState.get_squad(squad_id).size() < SquadRules.get_squad_size()):
			return squad_id
	return ""


func _get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "squads"), key, "")


# --- Sinyal ---

func _on_fill_button_pressed() -> void:
	SquadRules.fill_squads()
	_selected_squad = ""
	_rebuild("fill")
	_hint_label.text = _get_text("ready")


func _on_empty_pressed(squad_id: String, key: String) -> void:
	_selected_squad = squad_id
	_rebuild(key)
	_hint_label.text = _get_text("pick")


func _on_member_pressed(squad_id: String, character_id: String) -> void:
	var members: Array[String] = GameState.get_squad(squad_id)
	members.erase(character_id)
	GameState.set_squad(squad_id, members)
	_selected_squad = squad_id
	_rebuild("free_" + character_id)
	_hint_label.text = _get_text("pick")


func _on_free_pressed(character_id: String) -> void:
	var squad_id: String = _selected_squad if not _selected_squad.is_empty() else _find_open_squad()
	if squad_id.is_empty():
		_hint_label.text = _get_text("full")
		return
	var members: Array[String] = GameState.get_squad(squad_id)
	members.append(character_id)
	GameState.set_squad(squad_id, members)
	if members.size() >= SquadRules.get_squad_size():
		_selected_squad = ""
	# Fokus tetap di daftar selama masih ada tempat.
	var free: Array[String] = SquadRules.get_fighters().filter(
		func(id: String) -> bool: return GameState.get_squad_of(id).is_empty())
	var is_ready: bool = GameState.are_squads_ready()
	_rebuild("fill" if is_ready or free.is_empty() else "free_" + free[0])
	_hint_label.text = _get_text("ready" if is_ready else "pick")


func _on_start_pressed(squad_id: String) -> void:
	_page.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_DISABLED
	var is_confirmed: bool = await _confirm_panel.ask(
		_get_text("start_question").format({
			"name": CharacterNames.get_display_name(SquadRules.get_leader(squad_id)),
			"place": SquadRules.get_text(squad_id, "place")}),
		_get_text("start_confirm"), _get_text("start_cancel"))
	_page.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_INHERITED
	if not is_confirmed:
		_buttons["start_" + squad_id].grab_focus()
		return
	if not GameState.start_squad(squad_id):
		return
	close()
	EventBus.scene_fade_requested.emit(0.6)
	EventBus.scene_change_requested.emit(
		SquadRules.get_text(squad_id, "scene_path"), SquadRules.get_text(squad_id, "spawn_id"))
