extends Node
## Sumber tunggal data statis game: memuat setiap file `*.json` di `data/json/` saat startup.
##
## Tiap file menjadi satu tabel dengan nama file tanpa ekstensi
## (`characters.json` -> tabel `"characters"`) yang di-key dengan ID. Bentuk file yang didukung:
## - `{"characters": [{"id": "hero_01", ...}]}`: array terbungkus, diindeks lewat `id`
## - `{"dialogues": {"ch01_...": {...}}}`: object terbungkus
## - `{"world_map": {...}}`: object langsung tanpa pembungkus
## Data di sini dikunci read-only; state runtime disimpan di GameState.

## Tabel semua item: consumable, item kunci, dan perlengkapan.
const ITEM_TABLE: String = "items_equip"
const DATA_DIR: String = "res://data/json/"

var _tables: Dictionary[String, Dictionary] = {}
## Entri penjaga toko dan penginapan kota dengan sprite seragamnya, menurut `npc_id` (lihat
## `_build_keepers()`).
var _keepers: Dictionary[String, Dictionary] = {}


func _ready() -> void:
	reload()


## Memuat ulang semua tabel dari disk.
func reload() -> void:
	_tables.clear()
	for file_name: String in DirAccess.get_files_at(DATA_DIR):
		if file_name.get_extension() == "json":
			_load_table(DATA_DIR.path_join(file_name))
	_build_keepers()


func has_table(table_name: String) -> bool:
	return _tables.has(table_name)


func get_table(table_name: String) -> Dictionary:
	if not _tables.has(table_name):
		push_warning("DataManager: tabel '%s' tidak ditemukan di %s." % [table_name, DATA_DIR])
		return {}
	return _tables[table_name]


func has_entry(table_name: String, entry_id: String) -> bool:
	return has_table(table_name) and _tables[table_name].has(entry_id)


## Semua ID di sebuah tabel, sesuai urutan di file JSON.
func get_ids(table_name: String) -> Array[String]:
	var ids: Array[String] = []
	ids.assign(get_table(table_name).keys())
	return ids


func get_character(character_id: String) -> Dictionary:
	return get_entry("characters", character_id)


func get_rune(rune_id: String) -> Dictionary:
	return get_entry("runes", rune_id)


func get_dialogue(dialogue_id: String) -> Dictionary:
	return get_entry("dialogue", dialogue_id)


func get_enemy(enemy_id: String) -> Dictionary:
	return get_entry("monsters", enemy_id)


## Entri apa pun yang punya sprite field: karakter, musuh, atau NPC.
## Penjaga toko dan penginapan kota sudah memakai sprite seragamnya; entri aslinya di `npcs`.
func get_actor(actor_id: String) -> Dictionary:
	if _keepers.has(actor_id):
		return _keepers[actor_id]
	for table_name: String in ["characters", "monsters"]:
		if has_entry(table_name, actor_id):
			return get_entry(table_name, actor_id)
	return get_entry("npcs", actor_id)


func get_item(item_id: String) -> Dictionary:
	return get_entry(ITEM_TABLE, item_id)


func get_encounter(encounter_id: String) -> Dictionary:
	return get_entry("encounters", encounter_id)


## Mengembalikan satu node percakapan, atau `{}` (dengan warning) jika tidak ada.
func get_dialogue_node(dialogue_id: String, node_id: String) -> Dictionary:
	for node: Variant in read_array(get_dialogue(dialogue_id), "nodes"):
		if node is Dictionary and (node as Dictionary).get("node_id") == node_id:
			return node
	push_warning("DataManager: node '%s' tidak ada di dialog '%s'." % [node_id, dialogue_id])
	return {}


## Mengembalikan satu entri berdasarkan ID, atau `{}` (dengan warning) jika tidak ada.
func get_entry(table_name: String, entry_id: String) -> Dictionary:
	var entry: Variant = get_table(table_name).get(entry_id)
	if entry is Dictionary:
		return entry
	push_warning("DataManager: entri '%s' tidak ada di tabel '%s'." % [entry_id, table_name])
	return {}


# Pembaca bertipe untuk isi entri. JSON menyimpan semua angka sebagai float,
# jadi pembaca di bawah melakukan konversi dan memberi warning bila kunci hilang/salah tipe.

func read_dict(data: Dictionary, key: String) -> Dictionary:
	var value: Variant = data.get(key)
	if value is Dictionary:
		return value
	_warn_invalid(key, "object")
	return {}


func read_array(data: Dictionary, key: String) -> Array:
	var value: Variant = data.get(key)
	if value is Array:
		return value
	_warn_invalid(key, "array")
	return []


func read_bool(data: Dictionary, key: String, fallback: bool) -> bool:
	var value: Variant = data.get(key)
	if value is bool:
		return value
	_warn_invalid(key, "boolean")
	return fallback


func read_float(data: Dictionary, key: String, fallback: float) -> float:
	var value: Variant = data.get(key)
	if value is float or value is int:
		return float(value)
	_warn_invalid(key, "number")
	return fallback


func read_int(data: Dictionary, key: String, fallback: int) -> int:
	var value: Variant = data.get(key)
	if value is float or value is int:
		return int(value)
	_warn_invalid(key, "number")
	return fallback


func read_string(data: Dictionary, key: String, fallback: String) -> String:
	var value: Variant = data.get(key)
	if value is String:
		return value
	_warn_invalid(key, "string")
	return fallback


## Untuk kunci yang boleh `null` atau tidak ada (`next_node`, `equipped_rune_id`):
## mengembalikan `""` tanpa warning.
func read_optional_string(data: Dictionary, key: String) -> String:
	if data.get(key) == null:
		return ""
	return read_string(data, key, "")


## Membaca warna dari string HTML (`"#3d7bd9"`) atau nama warna.
func read_color(data: Dictionary, key: String, fallback: Color) -> Color:
	var value: Variant = data.get(key)
	if value is String:
		return Color.from_string(value, fallback)
	_warn_invalid(key, "color string")
	return fallback


## Membaca array `[x, y, z]` sebagai Vector3.
func read_vector3(data: Dictionary, key: String, fallback: Vector3) -> Vector3:
	var value: Variant = data.get(key)
	if value is Array and (value as Array).size() == 3:
		var parts: Array = value
		return Vector3(float(parts[0]), float(parts[1]), float(parts[2]))
	_warn_invalid(key, "[x, y, z]")
	return fallback


## Semua penjaga fasilitas yang sama di kota mana pun memakai satu sprite (`looks` di
## `keeper_looks.json`), dan hanya warna bajunya yang mengikuti kotanya (`clothes`). Kota yang tidak
## ditulis di sana (markas) memakai sprite penjaganya sendiri.
func _build_keepers() -> void:
	_keepers.clear()
	var rules: Dictionary = get_table("keeper_looks")
	var looks: Dictionary = read_dict(rules, "looks")
	var clothes: Dictionary = read_dict(rules, "clothes")
	for town_id: String in clothes:
		var town: Dictionary = get_entry("shops", town_id)
		for facility_id: String in looks:
			if not town.has(facility_id):
				continue
			var look: Dictionary = looks[facility_id]
			var source: Dictionary = get_entry("npcs", read_string(look, "npc_id", ""))
			var keeper_id: String = read_string(read_dict(town, facility_id), "npc_id", "")
			var keeper: Dictionary = get_entry("npcs", keeper_id).duplicate()
			var sprite: Dictionary = read_dict(source, "field_sprite").duplicate()
			sprite["clothes_base"] = look.get("clothes_base")
			sprite["clothes_color"] = clothes[town_id]
			keeper["assets"] = source.get("assets")
			keeper["field_sprite"] = sprite
			_make_read_only_recursive(keeper)
			_keepers[keeper_id] = keeper


func _load_table(path: String) -> void:
	var text: String = FileAccess.get_file_as_string(path)
	if text.is_empty():
		push_error("DataManager: gagal membaca %s (%s)." % [path, error_string(FileAccess.get_open_error())])
		return
	var json: JSON = JSON.new()
	if json.parse(text) != OK:
		push_error("DataManager: JSON tidak valid di %s baris %d: %s" % [
			path, json.get_error_line(), json.get_error_message()])
		return
	if not json.data is Dictionary:
		push_error("DataManager: root %s harus berupa object." % path)
		return
	var table_name: String = path.get_file().get_basename()
	var table: Dictionary = _normalize_table(table_name, json.data)
	_make_read_only_recursive(table)
	_tables[table_name] = table


## Membuka pembungkus root (`"characters"`, atau bentuk jamak seperti `"dialogues"`) bila ada.
func _normalize_table(table_name: String, root: Dictionary) -> Dictionary:
	if root.size() != 1:
		return root
	var root_key: String = root.keys()[0]
	if root_key != table_name and root_key != table_name + "s":
		return root
	var content: Variant = root[root_key]
	if content is Array:
		return _index_by_id(table_name, content)
	if content is Dictionary:
		return content
	push_error("DataManager: isi '%s' di tabel '%s' harus array atau object." % [root_key, table_name])
	return {}


func _index_by_id(table_name: String, entries: Array) -> Dictionary:
	var table: Dictionary = {}
	for entry: Variant in entries:
		var entry_id: Variant = (entry as Dictionary).get("id") if entry is Dictionary else null
		if not entry_id is String:
			push_error("DataManager: ada entri tanpa 'id' string di tabel '%s'." % table_name)
			continue
		if table.has(entry_id):
			push_error("DataManager: id '%s' ganda di tabel '%s'." % [entry_id, table_name])
			continue
		table[entry_id] = entry
	return table


func _make_read_only_recursive(value: Variant) -> void:
	if value is Dictionary:
		var dictionary: Dictionary = value
		for child: Variant in dictionary.values():
			_make_read_only_recursive(child)
		dictionary.make_read_only()
	elif value is Array:
		var array: Array = value
		for child: Variant in array:
			_make_read_only_recursive(child)
		array.make_read_only()


func _warn_invalid(key: String, expected: String) -> void:
	push_warning("DataManager: kunci '%s' hilang atau bukan %s." % [key, expected])
