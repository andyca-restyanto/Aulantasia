class_name PartyMemberCard
extends Button
## Kartu satu karakter di PartyMenu, untuk slot party, daftar cadangan, maupun Guest.

## Nilai `slot` untuk kartu di daftar cadangan.
const RESERVE: int = -1
## Nilai `slot` untuk kartu Guest: lebih pendek dan tidak bisa dipindahkan.
const GUEST: int = -2
const GUEST_HEIGHT: float = 90.0
const GUEST_PORTRAIT_SIZE: float = 72.0
const NORMAL_STYLE: StringName = &"CompactButton"
const SELECTED_STYLE: StringName = &"SelectedCardButton"

## Indeks slot party (0-5), `RESERVE`, atau `GUEST`. Atur sebelum masuk scene tree.
var slot: int = RESERVE
## `GameState.EMPTY_SLOT` jika slotnya kosong.
var character_id: String = GameState.EMPTY_SLOT

@onready var _content: Control = %Content
@onready var _portrait: TextureRect = %Portrait
@onready var _name_label: Label = %NameLabel
@onready var _status_label: Label = %StatusLabel
@onready var _weapon_label: Label = %WeaponLabel
@onready var _range_warning: Label = %RangeWarning
@onready var _story_label: Label = %StoryLabel
@onready var _empty_label: Label = %EmptyLabel


func _ready() -> void:
	var texts: Dictionary = DataManager.get_entry("menu_text", "party")
	_empty_label.text = DataManager.read_string(texts, "empty_slot", "")
	_range_warning.text = DataManager.read_string(texts, "out_of_range", "")
	_story_label.text = DataManager.read_string(texts, "story_member", "")
	if slot == GUEST:
		custom_minimum_size.y = GUEST_HEIGHT
		_portrait.custom_minimum_size = Vector2.ONE * GUEST_PORTRAIT_SIZE
		_weapon_label.hide()
		_range_warning.hide()


## Panggil setelah kartu masuk scene tree. `new_character_id` kosong = slot kosong.
func show_character(new_character_id: String) -> void:
	var is_same_character: bool = new_character_id == character_id
	character_id = new_character_id
	var is_filled: bool = character_id != GameState.EMPTY_SLOT
	_content.visible = is_filled
	_empty_label.visible = not is_filled
	if not is_filled:
		_portrait.texture = null
		return

	var texts: Dictionary = DataManager.get_entry("menu_text", "party")
	var data: Dictionary = DataManager.get_character(character_id)
	var weapon: Dictionary = DataManager.read_dict(data, "weapon")
	var weapon_range: String = DataManager.read_string(weapon, "range", "")
	var state: GameState.CharacterState = GameState.get_character_state(character_id)
	if not is_same_character:
		_portrait.texture = TextureFallback.load_portrait(data)
	_name_label.text = DataManager.read_string(data, "name", character_id)
	_story_label.visible = slot >= 0 and GameState.is_story_member(character_id)
	if slot == GUEST:
		_status_label.text = DataManager.read_string(texts, "guest_status", "").format(
			{"level": state.level})
		return
	_status_label.text = "%s   %s" % [
		DataManager.read_string(texts, "level", "").format({"level": state.level}),
		DataManager.read_string(texts, "hp", "").format({
			"current": state.current_hp,
			"max": GameState.get_total_stats(state)["hp"]}),
	]
	_weapon_label.text = DataManager.read_string(texts, "weapon", "").format({
		"name": WeaponForge.get_weapon_name(data, state.weapon_level), "range": weapon_range})
	# Peringatan bila dari baris ini senjatanya tidak mencapai baris depan musuh sekalipun.
	_range_warning.visible = slot != RESERVE and not DamageCalculator.is_in_range(
		weapon_range, GameState.is_front_row(slot), true)


func set_selected(is_selected: bool) -> void:
	theme_type_variation = SELECTED_STYLE if is_selected else NORMAL_STYLE
