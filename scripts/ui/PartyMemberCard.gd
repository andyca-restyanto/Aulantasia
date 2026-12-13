class_name PartyMemberCard
extends Button
## Kartu satu karakter di PartyMenu, untuk slot party maupun daftar cadangan.

## Nilai `slot` untuk kartu di daftar cadangan.
const RESERVE: int = -1
const NORMAL_STYLE: StringName = &"CompactButton"
const SELECTED_STYLE: StringName = &"SelectedCardButton"

## Indeks slot party (0-5), atau `RESERVE`.
var slot: int = RESERVE
## `GameState.EMPTY_SLOT` jika slotnya kosong.
var character_id: String = GameState.EMPTY_SLOT

@onready var _content: Control = %Content
@onready var _portrait: TextureRect = %Portrait
@onready var _name_label: Label = %NameLabel
@onready var _status_label: Label = %StatusLabel
@onready var _weapon_label: Label = %WeaponLabel
@onready var _range_warning: Label = %RangeWarning
@onready var _empty_label: Label = %EmptyLabel


func _ready() -> void:
	var texts: Dictionary = DataManager.get_entry("menu_text", "party")
	_empty_label.text = DataManager.read_string(texts, "empty_slot", "")
	_range_warning.text = DataManager.read_string(texts, "out_of_range", "")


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
	if GameState.is_guest(character_id):
		_name_label.text = DataManager.read_string(texts, "guest", "").format(
			{"name": _name_label.text})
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
