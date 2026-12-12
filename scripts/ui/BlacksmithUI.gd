class_name BlacksmithUI
extends CanvasLayer
## Menu tempa senjata di bengkel Darian, dibuka lewat `EventBus.blacksmith_requested`.
##
## Memilih anggota (party aktif dan cadangan) menampilkan pratinjau, lalu tombol Tempa
## mengonfirmasi. Aturan dan biayanya dari WeaponForge; semua teks dari `menu_text.json`.

const NORMAL_STYLE: StringName = &"CompactButton"
const SELECTED_STYLE: StringName = &"SelectedCardButton"
const MEMBER_FONT_SIZE: int = 24
const COST_FONT_SIZE: int = 26
const MEMBER_PORTRAIT_WIDTH: int = 88
const GAIN_COLOR: Color = Color(0.6, 0.95, 0.65)
const MISSING_COLOR: Color = Color(1.0, 0.55, 0.45)

## ID karakter -> tombolnya di daftar.
var _member_buttons: Dictionary[String, Button] = {}
var _selected_id: String = ""

@onready var _title_label: Label = %TitleLabel
@onready var _potch_label: Label = %PotchLabel
@onready var _close_button: Button = %CloseButton
@onready var _member_list: VBoxContainer = %MemberList
@onready var _portrait: TextureRect = %Portrait
@onready var _name_label: Label = %NameLabel
@onready var _weapon_label: Label = %WeaponLabel
@onready var _level_label: Label = %LevelLabel
@onready var _attack_label: Label = %AttackLabel
@onready var _cost_title_label: Label = %CostTitleLabel
@onready var _cost_list: VBoxContainer = %CostList
@onready var _hint_label: Label = %HintLabel
@onready var _forge_button: Button = %ForgeButton


func _ready() -> void:
	hide()
	_title_label.text = _get_text("title")
	_close_button.text = _get_text("close")
	_cost_title_label.text = _get_text("cost_title")
	_attack_label.add_theme_color_override("font_color", GAIN_COLOR)
	_close_button.pressed.connect(close)
	_forge_button.pressed.connect(_on_forge_button_pressed)
	EventBus.blacksmith_requested.connect(_on_event_bus_blacksmith_requested)
	if get_tree().current_scene == self:
		open()


func _exit_tree() -> void:
	if visible:
		get_tree().paused = false


func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	if event.is_action_pressed(&"ui_cancel"):
		# Dari tombol Tempa kembali dulu ke daftar.
		if _forge_button.has_focus():
			_member_buttons[_selected_id].grab_focus()
		else:
			close()
	elif event.is_action_pressed(&"open_menu"):
		close()
	else:
		return
	get_viewport().set_input_as_handled()


## Mengembalikan `false` jika menu sudah terbuka atau permainan sedang dijeda menu lain.
func open() -> bool:
	if visible or get_tree().paused:
		return false
	get_tree().paused = true
	_build_member_list()
	show()
	var members: Array[String] = _get_members()
	_show_member(members[0])
	_hint_label.text = _get_text("hint_pick")
	_member_buttons[members[0]].grab_focus()
	return true


func close() -> void:
	if not visible:
		return
	hide()
	get_tree().paused = false


# --- Daftar anggota ---

func _get_members() -> Array[String]:
	return GameState.active_party + GameState.reserve_party


func _build_member_list() -> void:
	for button: Button in _member_buttons.values():
		button.queue_free()
	_member_buttons.clear()
	for character_id: String in _get_members():
		var button: Button = Button.new()
		button.theme_type_variation = NORMAL_STYLE
		button.alignment = HORIZONTAL_ALIGNMENT_LEFT
		button.add_theme_font_size_override("font_size", MEMBER_FONT_SIZE)
		button.add_theme_constant_override("icon_max_width", MEMBER_PORTRAIT_WIDTH)
		button.add_theme_constant_override("h_separation", 20)
		button.icon = TextureFallback.load_portrait(DataManager.get_character(character_id))
		button.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		button.focus_entered.connect(_show_member.bind(character_id))
		button.mouse_entered.connect(button.grab_focus)
		button.pressed.connect(_on_member_button_pressed)
		_member_list.add_child(button)
		_member_buttons[character_id] = button
		_refresh_member(character_id)


func _refresh_member(character_id: String) -> void:
	var data: Dictionary = DataManager.get_character(character_id)
	var level: int = GameState.get_character_state(character_id).weapon_level
	_member_buttons[character_id].text = _get_text("member").format({
		"name": DataManager.read_string(data, "name", character_id),
		"weapon": WeaponForge.get_weapon_name(data, level),
		"level": level,
		"attack": WeaponForge.get_attack(data, level)})


# --- Pratinjau ---

func _show_member(character_id: String) -> void:
	_selected_id = character_id
	for member_id: String in _member_buttons:
		_member_buttons[member_id].theme_type_variation = (
			SELECTED_STYLE if member_id == character_id else NORMAL_STYLE)

	var data: Dictionary = DataManager.get_character(character_id)
	var level: int = GameState.get_character_state(character_id).weapon_level
	var status: WeaponForge.Status = WeaponForge.get_status(level)
	var weapon_name: String = WeaponForge.get_weapon_name(data, level)
	var attack: int = WeaponForge.get_attack(data, level)
	_potch_label.text = _get_text("potch").format({"amount": GameState.potch})
	_portrait.texture = TextureFallback.load_portrait(data)
	_name_label.text = DataManager.read_string(data, "name", character_id)
	_forge_button.disabled = status != WeaponForge.Status.READY
	_clear_costs()

	if status == WeaponForge.Status.MAX_LEVEL:
		_weapon_label.text = weapon_name
		_level_label.text = _get_text("level_max").format({"from": level})
		_attack_label.text = _get_text("attack_max").format({"from": attack})
		_cost_title_label.hide()
		_forge_button.text = _get_text("forge_max")
	else:
		var next_level: int = level + 1
		var next_name: String = WeaponForge.get_weapon_name(data, next_level)
		var next_attack: int = WeaponForge.get_attack(data, next_level)
		_weapon_label.text = weapon_name if next_name == weapon_name else (
			_get_text("evolution").format({"from": weapon_name, "to": next_name}))
		_level_label.text = _get_text("level").format({"from": level, "to": next_level})
		_attack_label.text = _get_text("attack").format({
			"from": attack, "to": next_attack, "gain": next_attack - attack})
		_cost_title_label.show()
		_forge_button.text = _get_text("forge").format({"level": next_level})
		_show_costs(next_level)
	_hint_label.text = _get_status_hint(status, level)


func _show_costs(target_level: int) -> void:
	_add_cost(
		_get_text("cost_potch"), WeaponForge.get_potch_cost(target_level), GameState.potch)
	var materials: Dictionary[String, int] = WeaponForge.get_material_costs(target_level)
	for item_id: String in materials:
		_add_cost(_get_item_name(item_id), materials[item_id], GameState.get_item_count(item_id))


func _add_cost(cost_name: String, required: int, owned: int) -> void:
	var label: Label = Label.new()
	label.text = _get_text("cost").format(
		{"name": cost_name, "required": required, "owned": owned})
	label.add_theme_font_size_override("font_size", COST_FONT_SIZE)
	if owned < required:
		label.add_theme_color_override("font_color", MISSING_COLOR)
	_cost_list.add_child(label)


func _clear_costs() -> void:
	for label: Node in _cost_list.get_children():
		_cost_list.remove_child(label)
		label.queue_free()


func _get_status_hint(status: WeaponForge.Status, level: int) -> String:
	match status:
		WeaponForge.Status.MAX_LEVEL:
			return _get_text("hint_max").format(
				{"level": level, "chapter": WeaponForge.get_current_chapter()})
		WeaponForge.Status.NEEDS_MATERIAL:
			return _get_text("hint_material").format(
				{"name": _get_item_name(WeaponForge.get_missing_material(level + 1))})
		WeaponForge.Status.NEEDS_POTCH:
			return _get_text("hint_potch")
	return _get_text("hint_ready")


func _get_item_name(item_id: String) -> String:
	return DataManager.read_string(DataManager.get_item(item_id), "name", item_id)


func _get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "blacksmith"), key, "")


# --- Sinyal ---

func _on_member_button_pressed() -> void:
	if not _forge_button.disabled:
		_forge_button.grab_focus()


func _on_forge_button_pressed() -> void:
	var character_id: String = _selected_id
	var data: Dictionary = DataManager.get_character(character_id)
	var state: GameState.CharacterState = GameState.get_character_state(character_id)
	var old_name: String = WeaponForge.get_weapon_name(data, state.weapon_level)
	if not GameState.forge_weapon(character_id):
		return
	_refresh_member(character_id)
	_show_member(character_id)
	var new_name: String = WeaponForge.get_weapon_name(data, state.weapon_level)
	_hint_label.text = _get_text(
		"hint_forged" if new_name == old_name else "hint_evolved").format({
			"name": DataManager.read_string(data, "name", character_id),
			"weapon": new_name,
			"level": state.weapon_level})
	# Tombol yang mati tidak bisa memegang fokus.
	if _forge_button.disabled:
		_member_buttons[character_id].grab_focus.call_deferred()


## Ditunda agar dialog yang meminta bengkel sempat ditutup lebih dulu.
func _on_event_bus_blacksmith_requested() -> void:
	open.call_deferred()
