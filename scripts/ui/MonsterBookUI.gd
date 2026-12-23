class_name MonsterBookUI
extends CanvasLayer
## Buku monster Linnea: semua monster yang pernah dikalahkan beserta statistik, jatuhan, sifat, dan
## tempatnya.
##
## Dibuka lewat `EventBus.monster_book_requested` (aksi dialog `open_monster_book`); permainan dijeda
## selama terbuka. Datanya dari `monsters.json` dan `GameState.get_defeated_count()`, teksnya dari
## `monster_book` di `menu_text.json`. Monster yang belum dikalahkan hanya tampil sebagai "???".

const ROW_MINIMUM_HEIGHT: float = 52.0
const PICTURE_COLUMNS: int = 4
const PICTURE_ROWS: int = 3
const UNKNOWN_STYLE: StringName = &"EchoButton"
const STAT_ORDER: Array[String] = ["hp", "pwr", "def", "mgc", "mdf", "spd"]

## ID monster -> barisnya di daftar.
var _rows: Dictionary[String, Button] = {}
var _was_paused: bool = false

@onready var _title_label: Label = %TitleLabel
@onready var _progress_label: Label = %ProgressLabel
@onready var _close_button: Button = %CloseButton
@onready var _list: VBoxContainer = %List
@onready var _picture: TextureRect = %Picture
@onready var _name_label: Label = %NameLabel
@onready var _place_label: Label = %PlaceLabel
@onready var _stats_label: Label = %StatsLabel
@onready var _notes_label: Label = %NotesLabel
@onready var _drops_label: Label = %DropsLabel


func _ready() -> void:
	hide()
	_title_label.text = _get_text("title")
	_close_button.text = _get_text("close")
	_close_button.pressed.connect(close)
	EventBus.monster_book_requested.connect(open)
	if get_tree().current_scene == self:
		open()


func _exit_tree() -> void:
	if visible:
		get_tree().paused = _was_paused


func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	get_viewport().set_input_as_handled()
	if event.is_action_pressed(&"ui_cancel") or event.is_action_pressed(&"open_menu"):
		close()


func open() -> void:
	if visible:
		return
	_was_paused = get_tree().paused
	get_tree().paused = true
	if _rows.is_empty():
		_create_rows()
	_refresh()
	show()
	var first_row: Button = _get_first_row()
	if first_row == null:
		_close_button.grab_focus()
	else:
		first_row.grab_focus()


func close() -> void:
	if not visible:
		return
	hide()
	get_tree().paused = _was_paused


## Baris pertama yang sudah dikenal, supaya buku tidak terbuka di halaman kosong.
func _get_first_row() -> Button:
	for monster_id: String in _rows:
		if GameState.get_defeated_count(monster_id) > 0:
			return _rows[monster_id]
	return null if _rows.is_empty() else _rows.values().front()


func _create_rows() -> void:
	for monster_id: String in DataManager.get_ids("monsters"):
		var row: Button = Button.new()
		row.custom_minimum_size.y = ROW_MINIMUM_HEIGHT
		row.alignment = HORIZONTAL_ALIGNMENT_LEFT
		row.focus_entered.connect(_show_detail.bind(monster_id))
		row.mouse_entered.connect(_show_detail.bind(monster_id))
		_list.add_child(row)
		_rows[monster_id] = row


func _refresh() -> void:
	var known: int = 0
	var number: int = 0
	for monster_id: String in _rows:
		number += 1
		var count: int = GameState.get_defeated_count(monster_id)
		var row: Button = _rows[monster_id]
		row.theme_type_variation = &"" if count > 0 else UNKNOWN_STYLE
		var monster_name: String = _get_text("unknown_name")
		if count > 0:
			known += 1
			monster_name = DataManager.read_string(
				DataManager.get_enemy(monster_id), "name", monster_id)
		row.text = _get_text("row").format({"number": "%02d" % number, "name": monster_name})
	_progress_label.text = _get_text("progress").format({"count": known, "total": _rows.size()})


func _show_detail(monster_id: String) -> void:
	var count: int = GameState.get_defeated_count(monster_id)
	if count <= 0:
		_picture.texture = null
		_name_label.text = _get_text("unknown_name")
		_place_label.text = _get_text("unknown_note")
		_stats_label.text = ""
		_notes_label.text = ""
		_drops_label.text = ""
		return
	var monster: Dictionary = DataManager.get_enemy(monster_id)
	var level: int = MonsterRules.get_base_level(monster)
	_picture.texture = _load_picture(monster)
	_name_label.text = DataManager.read_string(monster, "name", monster_id)
	_place_label.text = _get_text("place").format({
		"place": _get_place_name(DataManager.read_string(monster, "zone", "")),
		"level": level,
		"count": count,
	})
	var stats: PackedStringArray = []
	for stat: String in STAT_ORDER:
		stats.append(_get_text("stat").format({
			"name": stat.to_upper(), "value": MonsterRules.get_stat(monster, stat, level)}))
	stats.append(_get_text("stat").format({
		"name": _get_text("weapon"), "value": MonsterRules.get_weapon_attack(monster, level)}))
	_stats_label.text = "   ".join(stats)
	_notes_label.text = "\n".join(_get_notes(monster))
	_drops_label.text = _get_text("drops").format({"items": _get_drops(monster)})


## Kalimat tentang sifat bawaan dan skill-nya.
func _get_notes(monster: Dictionary) -> PackedStringArray:
	var notes: PackedStringArray = []
	var trait_texts: Dictionary = DataManager.read_dict(
		DataManager.get_entry("menu_text", "monster_book"), "traits")
	if monster.has("traits"):
		for trait_id: String in DataManager.read_dict(monster, "traits"):
			if trait_texts.has(trait_id):
				notes.append(DataManager.read_string(trait_texts, trait_id, ""))
	if monster.has("skills"):
		for skill: Dictionary in DataManager.read_array(monster, "skills"):
			notes.append(_get_text("skill").format({
				"name": DataManager.read_string(skill, "name", ""),
				"description": DataManager.read_optional_string(skill, "description"),
			}))
	return notes


func _get_drops(monster: Dictionary) -> String:
	var names: PackedStringArray = []
	if monster.has("drop_table"):
		for drop: Dictionary in DataManager.read_array(monster, "drop_table"):
			var item_id: String = DataManager.read_string(drop, "item_id", "")
			names.append(_get_text("drop").format({
				"name": DataManager.read_string(DataManager.get_item(item_id), "name", item_id),
				"percent": roundi(DataManager.read_float(drop, "chance", 0.0) * 100.0),
			}))
	return _get_text("no_drops") if names.is_empty() else ", ".join(names)


func _get_place_name(zone: String) -> String:
	var places: Dictionary = DataManager.read_dict(
		DataManager.get_entry("menu_text", "monster_book"), "places")
	return DataManager.read_string(places, zone, "") if places.has(zone) else _get_text("no_place")


## Frame diam pertama dari sheet arena, atau dari sheet peta bila sheet arenanya belum ada.
func _load_picture(monster: Dictionary) -> Texture2D:
	var assets: Dictionary = DataManager.read_dict(monster, "assets")
	var path: String = DataManager.read_optional_string(assets, "battle_sheet")
	var rows: int = PICTURE_ROWS
	if path.is_empty() or not ResourceLoader.exists(path):
		path = DataManager.read_optional_string(assets, "sprite_sheet")
		rows = CharacterSprite3D.DIRECTION_ROWS
	var sheet: Texture2D = TextureFallback.load_texture(path)
	if sheet == null:
		return null
	var picture: AtlasTexture = AtlasTexture.new()
	picture.atlas = sheet
	picture.region = Rect2(Vector2.ZERO, sheet.get_size() / Vector2(PICTURE_COLUMNS, rows))
	return picture


func _get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "monster_book"), key, "")
