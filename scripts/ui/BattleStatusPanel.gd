class_name BattleStatusPanel
extends PanelContainer
## Ringkasan satu anggota party di BattleHUD: potret, nama, HP, dan sisa spell charge.

const PORTRAIT_SIZE: Vector2i = Vector2i(512, 512)
const PORTRAIT_EMOTION: String = "neutral"
const ACTIVE_TINT: Color = Color.WHITE
const WAITING_TINT: Color = Color(0.68, 0.68, 0.75)

var _unit: BattleUnit

@onready var _portrait: TextureRect = %Portrait
@onready var _name_label: Label = %NameLabel
@onready var _hp_label: Label = %HPLabel
@onready var _hp_bar: ProgressBar = %HPBar
@onready var _charges_label: Label = %ChargesLabel


## Panggil setelah panel masuk scene tree.
func setup(unit: BattleUnit) -> void:
	_unit = unit
	_name_label.text = unit.display_name
	var data: Dictionary = DataManager.get_character(unit.unit_id)
	_portrait.texture = TextureFallback.load_portrait(
		DataManager.read_string(DataManager.read_dict(data, "assets"), "portrait_prefix", ""),
		PORTRAIT_EMOTION,
		PORTRAIT_EMOTION,
		PORTRAIT_SIZE,
		DataManager.read_color(
			DataManager.read_dict(data, "field_sprite"), "placeholder_color", Color.SLATE_GRAY))
	EventBus.battle_unit_changed.connect(_on_event_bus_battle_unit_changed)
	EventBus.battle_turn_started.connect(_on_event_bus_battle_turn_started)
	modulate = WAITING_TINT
	_refresh()


func _refresh() -> void:
	var labels: Dictionary = DataManager.get_entry("battle_text", "labels")
	_hp_bar.max_value = _unit.get_max_hp()
	_hp_bar.value = _unit.current_hp
	_hp_label.text = DataManager.read_string(labels, "hp", "").format({
		"current": _unit.current_hp, "max": _unit.get_max_hp()})
	_charges_label.text = DataManager.read_string(labels, "charges", "").format({
		"charges": "/".join(PackedStringArray(_unit.spell_charges.map(str)))})


func _on_event_bus_battle_unit_changed(unit: BattleUnit) -> void:
	if unit == _unit:
		_refresh()


func _on_event_bus_battle_turn_started(unit: BattleUnit) -> void:
	modulate = ACTIVE_TINT if unit == _unit else WAITING_TINT
