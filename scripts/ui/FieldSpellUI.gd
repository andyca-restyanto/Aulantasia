class_name FieldSpellUI
extends Control
## Opsi Rune di PartyMenu: memakai sihir penyembuh di luar pertarungan. Pilih sihir milik seorang
## anggota, lalu sasarannya. Isinya dari spell `heal` yang `usable_in`-nya berisi `field`
## (`runes.json`); aturannya dijaga `GameState.cast_field_spell()`.
## Teksnya `field_spells` di `menu_text.json`.

signal closed

const COMPACT_STYLE: StringName = &"CompactButton"
const SELECTED_STYLE: StringName = &"SelectedCardButton"
const FONT_SIZE: int = 24
const NO_CHARGE_COLOR: Color = Color(0.55, 0.55, 0.62)
const HEAL_SOUND: String = "sfx_heal"
const SPARK_TEXTURE: Texture2D = preload("res://assets/textures/fx_spark.png")
const SPARK_COUNT: int = 18
const EFFECT_SECONDS: float = 0.9
const AMOUNT_FONT_SIZE: int = 34

## Perapal dan sihir tiap baris, seurutan dengan `_entry_buttons`.
var _caster_ids: Array[String] = []
var _spells: Array[Dictionary] = []
var _entry_buttons: Array[Button] = []
var _selected_index: int = 0
## ID karakter -> baris sasarannya.
var _target_rows: Dictionary[String, Button] = {}

@onready var _title_label: Label = %TitleLabel
@onready var _close_button: Button = %CloseButton
@onready var _entry_list: VBoxContainer = %EntryList
@onready var _empty_label: Label = %EmptyLabel
@onready var _name_label: Label = %NameLabel
@onready var _info_label: Label = %InfoLabel
@onready var _description_label: Label = %DescriptionLabel
@onready var _target_list: VBoxContainer = %TargetList
@onready var _hint_label: Label = %HintLabel
@onready var _effects: Control = %Effects


func _ready() -> void:
	hide()
	_title_label.text = _get_text("title")
	_close_button.text = _get_text("close")
	_empty_label.text = _get_text("empty")
	_close_button.pressed.connect(close)
	if get_tree().current_scene == self:
		open()


func _unhandled_input(event: InputEvent) -> void:
	if not is_visible_in_tree():
		return
	if event.is_action_pressed(&"ui_cancel"):
		var focused: Control = get_viewport().gui_get_focus_owner()
		if focused != null and _target_list.is_ancestor_of(focused):
			_entry_buttons[_selected_index].grab_focus()
		else:
			close()
	elif event.is_action_pressed(&"open_menu"):
		close()
	else:
		return
	get_viewport().set_input_as_handled()


func open() -> void:
	show()
	_build_entries()
	if _entry_buttons.is_empty():
		_clear_children(_target_list)
		_set_detail("", "", "", "")
		_close_button.grab_focus()
	else:
		_entry_buttons[0].grab_focus()


func close() -> void:
	hide()
	closed.emit()


# --- Daftar sihir ---

func _build_entries() -> void:
	_clear_children(_entry_list)
	_caster_ids.clear()
	_spells.clear()
	_entry_buttons.clear()
	for character_id: String in GameState.active_party + GameState.reserve_party:
		for spell: Dictionary in GameState.get_field_spells(character_id):
			var button: Button = _create_button(_entry_list)
			button.focus_entered.connect(_select_entry.bind(_entry_buttons.size()))
			button.pressed.connect(_choose_target.bind(""))
			_caster_ids.append(character_id)
			_spells.append(spell)
			_entry_buttons.append(button)
	_empty_label.visible = _entry_buttons.is_empty()
	_refresh_entries()


func _refresh_entries() -> void:
	for index: int in _entry_buttons.size():
		var level: int = _get_spell_level(index)
		var state: GameState.CharacterState = GameState.get_character_state(_caster_ids[index])
		_entry_buttons[index].text = _get_text("entry").format({
			"character": _get_character_name(_caster_ids[index]),
			"level": level,
			"name": DataManager.read_string(_spells[index], "name", ""),
			"charges": state.spell_charges[level - 1],
			"max_charges": GameState.get_max_spell_charges(state)[level - 1]})
		if state.spell_charges[level - 1] < GameState.SPELL_CHARGE_COST:
			_entry_buttons[index].add_theme_color_override(&"font_color", NO_CHARGE_COLOR)


func _select_entry(index: int) -> void:
	_selected_index = index
	for other: int in _entry_buttons.size():
		_entry_buttons[other].theme_type_variation = (
			SELECTED_STYLE if other == index else COMPACT_STYLE)
	var spell: Dictionary = _spells[index]
	_set_detail(
		DataManager.read_string(spell, "name", ""),
		_get_text("info").format({
			"rune": RuneText.get_rune_name(GameState.get_spell_rune_id(_caster_ids[index], spell)),
			"cost": GameState.SPELL_CHARGE_COST,
			"level": _get_spell_level(index),
			"amount": GameState.get_field_heal_amount(_caster_ids[index], spell)}),
		DataManager.read_string(spell, "description", ""),
		_get_text("hint_use"))
	_build_targets()


func _set_detail(title: String, info: String, description: String, hint: String) -> void:
	_name_label.text = title
	_info_label.text = info
	_description_label.text = description
	_hint_label.text = hint


# --- Sasaran ---

## Untuk sihir `all_allies`, satu tombol mengenai semuanya dan baris anggotanya hanya menampilkan HP.
func _build_targets() -> void:
	_clear_children(_target_list)
	_clear_children(_effects)
	_target_rows.clear()
	var target_ids: Array[String] = GameState.active_party
	var is_for_all: bool = _is_for_all()
	if is_for_all:
		var button: Button = _create_button(_target_list)
		button.text = _get_text("target_all")
		button.pressed.connect(_cast.bind(""))
		_set_enabled(button, _can_cast(""))
	else:
		target_ids += GameState.reserve_party
	for character_id: String in target_ids:
		var state: GameState.CharacterState = GameState.get_character_state(character_id)
		var row: Button = _create_button(_target_list)
		row.text = _get_text("target").format({
			"name": _get_character_name(character_id),
			"hp": state.current_hp,
			"max_hp": GameState.get_total_stats(state)["hp"]})
		row.pressed.connect(_cast.bind(character_id))
		_set_enabled(row, not is_for_all and _can_cast(character_id))
		_target_rows[character_id] = row


## Memindahkan fokus ke `focus_id`, atau ke sasaran pertama yang bisa dipilih.
func _choose_target(focus_id: String) -> void:
	var caster_id: String = _caster_ids[_selected_index]
	var level: int = _get_spell_level(_selected_index)
	var charges: Array[int] = GameState.get_character_state(caster_id).spell_charges
	if charges[level - 1] < GameState.SPELL_CHARGE_COST:
		_hint_label.text = _get_text("hint_no_charge").format(
			{"level": level, "name": _get_character_name(caster_id)})
		return
	var choice: Button = null
	for row: Button in _target_list.get_children():
		if not row.disabled and (choice == null or row == _target_rows.get(focus_id)):
			choice = row
	if choice == null:
		_hint_label.text = _get_text("hint_no_need")
		return
	_hint_label.text = _get_text("hint_target")
	choice.grab_focus()


func _cast(target_id: String) -> void:
	var caster_id: String = _caster_ids[_selected_index]
	var spell: Dictionary = _spells[_selected_index]
	var healed: Dictionary[String, int] = GameState.cast_field_spell(caster_id, spell, target_id)
	if healed.is_empty():
		return
	AudioManager.play_sfx(HEAL_SOUND)
	_refresh_entries()
	# Fokus ke barisnya juga membangun ulang daftar sasaran. Selama masih berguna, sasarannya
	# langsung bisa dipilih lagi.
	_entry_buttons[_selected_index].grab_focus()
	_choose_target(target_id)
	_hint_label.text = _get_text("hint_used_all" if target_id.is_empty() else "hint_used").format({
		"character": _get_character_name(caster_id),
		"spell": DataManager.read_string(spell, "name", ""),
		"name": _get_character_name(target_id)})
	# Letak baris barunya baru pasti setelah container menyusunnya di akhir frame ini.
	await get_tree().process_frame
	await get_tree().process_frame
	for character_id: String in healed:
		if _target_rows.has(character_id):
			_play_heal_effect(_target_rows[character_id], healed[character_id])


func _can_cast(target_id: String) -> bool:
	return GameState.can_cast_field_spell(
		_caster_ids[_selected_index], _spells[_selected_index], target_id)


# --- Efek ---

## Baris sasaran menyala, percikan naik, dan jumlah HP yang pulih melayang.
func _play_heal_effect(row: Button, amount: int) -> void:
	var color: Color = BattleEffect.get_color("action_colors", "heal")
	row.modulate = color
	row.create_tween().tween_property(row, "modulate", Color.WHITE, EFFECT_SECONDS)
	var area: Rect2 = row.get_global_rect()
	for index: int in SPARK_COUNT:
		var spark: TextureRect = TextureRect.new()
		spark.texture = SPARK_TEXTURE
		spark.modulate = color
		spark.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_effects.add_child(spark)
		spark.global_position = area.position + Vector2(
			randf() * area.size.x, area.size.y * 0.5)
		spark.scale = Vector2.ONE * randf_range(0.4, 1.0)
		_float_away(spark, randf_range(40.0, 90.0), randf_range(0.5, 1.0) * EFFECT_SECONDS)
	var label: Label = Label.new()
	label.text = _get_text("healed").format({"amount": amount})
	label.add_theme_font_size_override(&"font_size", AMOUNT_FONT_SIZE)
	label.add_theme_color_override(&"font_color", color)
	_effects.add_child(label)
	label.global_position = area.position + Vector2(area.size.x * 0.75, 0.0)
	_float_away(label, 40.0, EFFECT_SECONDS)


func _float_away(item: Control, height: float, seconds: float) -> void:
	var tween: Tween = item.create_tween().set_parallel()
	tween.tween_property(item, "position:y", item.position.y - height, seconds).set_trans(
		Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tween.tween_property(item, "modulate:a", 0.0, seconds).set_trans(
		Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	tween.chain().tween_callback(item.queue_free)


# --- Bantuan ---

func _create_button(parent: Container) -> Button:
	var button: Button = Button.new()
	button.theme_type_variation = COMPACT_STYLE
	button.alignment = HORIZONTAL_ALIGNMENT_LEFT
	button.add_theme_font_size_override(&"font_size", FONT_SIZE)
	parent.add_child(button)
	return button


func _set_enabled(button: Button, is_enabled: bool) -> void:
	button.disabled = not is_enabled
	button.focus_mode = Control.FOCUS_ALL if is_enabled else Control.FOCUS_NONE


## Bisa dipanggil dari sinyal tombol di dalamnya, jadi penghapusannya ditunda.
func _clear_children(container: Control) -> void:
	for child: Node in container.get_children():
		container.remove_child(child)
		child.queue_free()


func _get_spell_level(index: int) -> int:
	return DataManager.read_int(_spells[index], "spell_level", 1)


func _is_for_all() -> bool:
	return DataManager.read_string(
		_spells[_selected_index], "target", "") == GameState.TARGET_ALL_ALLIES


func _get_character_name(character_id: String) -> String:
	if character_id.is_empty():
		return ""
	return DataManager.read_string(DataManager.get_character(character_id), "name", character_id)


func _get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "field_spells"), key, "")
