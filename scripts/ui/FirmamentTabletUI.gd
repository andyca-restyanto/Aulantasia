class_name FirmamentTabletUI
extends CanvasLayer
## Prasasti 99 Gema Cakrawala: menampilkan semua nomor Gema dan siapa yang sudah direkrut.
##
## Dibuka lewat `EventBus.firmament_tablet_requested` (Key Item di InventoryUI); permainan dijeda selama terbuka.
## Pembagian tingkat Gema berasal dari `data/json/echoes.json`, teks dari `menu_text.json`.
## Gema yang belum direkrut sengaja tidak menampilkan nama atau gelarnya.

const GRID_COLUMNS: int = 12
const CELL_SIZE: Vector2 = Vector2(94, 70)
const CELL_SPACING: int = 6
const HEADER_FONT_SIZE: int = 26
const UNKNOWN_STYLE: StringName = &"EchoButton"
const FOUND_STYLE: StringName = &"FoundEchoButton"
## Warna sel dan potret Gema yang sudah gugur.
const FALLEN_TINT: Color = Color(0.45, 0.45, 0.52)

## Nomor Gema -> sel di loh.
var _cells: Dictionary[int, Button] = {}
## ID tingkat -> judul bagiannya.
var _tier_labels: Dictionary[String, Label] = {}
## Salinan `GameState.recruited_echoes` sejak loh dibuka.
var _recruited: Dictionary[int, String] = {}
## Gema yang sudah gugur (`GameState.fallen_members`): nomor -> ID karakter.
var _fallen: Dictionary[int, String] = {}
var _was_paused: bool = false

@onready var _title_label: Label = %TitleLabel
@onready var _progress_label: Label = %ProgressLabel
@onready var _close_button: Button = %CloseButton
@onready var _tiers: VBoxContainer = %Tiers
@onready var _detail_portrait: TextureRect = %DetailPortrait
@onready var _detail_number_label: Label = %DetailNumberLabel
@onready var _detail_name_label: Label = %DetailNameLabel
@onready var _detail_title_label: Label = %DetailTitleLabel
@onready var _detail_facility_label: Label = %DetailFacilityLabel


func _ready() -> void:
	hide()
	_title_label.text = _get_text("title")
	_close_button.text = _get_text("close")
	_close_button.pressed.connect(close)
	for tier_id: String in DataManager.get_ids("echoes"):
		_add_tier(tier_id)
	EventBus.firmament_tablet_requested.connect(open)
	if get_tree().current_scene == self:
		open()


func _exit_tree() -> void:
	if visible:
		get_tree().paused = _was_paused


func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	# Semua input ditahan di sini agar PartyMenu di baliknya tidak ikut menutup.
	get_viewport().set_input_as_handled()
	if event.is_action_pressed(&"ui_cancel") or event.is_action_pressed(&"open_menu"):
		close()


func open() -> void:
	if visible:
		return
	_was_paused = get_tree().paused
	get_tree().paused = true
	GameState.set_flag(GameState.TABLET_UNLOCKED_FLAG)
	_refresh()
	show()
	var first_cell: Button = _cells.values().front()
	if first_cell == null:
		_close_button.grab_focus()
	else:
		first_cell.grab_focus()


func close() -> void:
	if not visible:
		return
	hide()
	get_tree().paused = _was_paused
	EventBus.firmament_tablet_closed.emit()


func _add_tier(tier_id: String) -> void:
	var tier: Dictionary = DataManager.get_entry("echoes", tier_id)
	var label: Label = Label.new()
	label.add_theme_font_size_override(&"font_size", HEADER_FONT_SIZE)
	_tiers.add_child(label)
	_tier_labels[tier_id] = label

	var grid: GridContainer = GridContainer.new()
	grid.columns = GRID_COLUMNS
	grid.add_theme_constant_override(&"h_separation", CELL_SPACING)
	grid.add_theme_constant_override(&"v_separation", CELL_SPACING)
	_tiers.add_child(grid)
	for number: int in range(_get_first_number(tier), _get_last_number(tier) + 1):
		var cell: Button = Button.new()
		cell.custom_minimum_size = CELL_SIZE
		cell.expand_icon = true
		cell.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
		cell.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		cell.focus_entered.connect(_show_detail.bind(number, tier_id))
		cell.mouse_entered.connect(_show_detail.bind(number, tier_id))
		grid.add_child(cell)
		_cells[number] = cell


func _refresh() -> void:
	_recruited = GameState.recruited_echoes
	_fallen = _collect_fallen()
	for number: int in _cells:
		var cell: Button = _cells[number]
		var is_found: bool = _recruited.has(number) or _fallen.has(number)
		cell.theme_type_variation = FOUND_STYLE if is_found else UNKNOWN_STYLE
		cell.text = "" if is_found else str(number)
		cell.icon = null
		if is_found:
			cell.icon = TextureFallback.load_portrait(DataManager.get_character(_get_owner(number)))
		cell.modulate = FALLEN_TINT if _fallen.has(number) else Color.WHITE

	_progress_label.text = _get_text("progress").format(
		{"count": _recruited.size(), "total": _cells.size()})
	for tier_id: String in _tier_labels:
		var tier: Dictionary = DataManager.get_entry("echoes", tier_id)
		var first: int = _get_first_number(tier)
		var last: int = _get_last_number(tier)
		_tier_labels[tier_id].text = _get_text("tier_progress").format({
			"name": DataManager.read_string(tier, "name", tier_id),
			"count": _recruited.keys().filter(
				func(number: int) -> bool: return number >= first and number <= last).size(),
			"total": last - first + 1,
		})


func _show_detail(number: int, tier_id: String) -> void:
	_detail_number_label.text = _get_text("number").format({
		"tier": DataManager.read_string(DataManager.get_entry("echoes", tier_id), "name", tier_id),
		"number": number,
	})
	_detail_portrait.modulate = FALLEN_TINT if _fallen.has(number) else Color.WHITE
	if not _recruited.has(number) and not _fallen.has(number):
		_detail_portrait.texture = null
		_detail_name_label.text = _get_text("unknown_name")
		_detail_title_label.text = _get_text("unknown_title")
		_detail_facility_label.text = ""
		return
	var data: Dictionary = DataManager.get_character(_get_owner(number))
	_detail_portrait.texture = _cells[number].icon
	_detail_name_label.text = DataManager.read_string(data, "name", _get_owner(number))
	_detail_title_label.text = DataManager.read_optional_string(data, "echo_title")
	if _fallen.has(number):
		_detail_facility_label.text = _get_text("fallen")
		return
	var facility: String = DataManager.read_optional_string(data, "castle_facility")
	_detail_facility_label.text = "" if facility.is_empty() else _get_text("facility").format(
		{"name": facility})


func _get_owner(number: int) -> String:
	return _recruited.get(number, _fallen.get(number, ""))


## Gema yang gugur menurut nomornya: tetap tertulis di Prasasti, tetapi redup dan tidak dihitung.
func _collect_fallen() -> Dictionary[int, String]:
	var found: Dictionary[int, String] = {}
	for character_id: String in GameState.fallen_members:
		var data: Dictionary = DataManager.get_character(character_id)
		if data.get("echo_number") != null:
			found[DataManager.read_int(data, "echo_number", 0)] = character_id
	return found


func _get_first_number(tier: Dictionary) -> int:
	return DataManager.read_int(tier, "first_number", 1)


func _get_last_number(tier: Dictionary) -> int:
	return DataManager.read_int(tier, "last_number", 0)


func _get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "echoes"), key, "")
