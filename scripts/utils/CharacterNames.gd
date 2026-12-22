class_name CharacterNames
extends RefCounted
## Nama tampilan karakter untuk semua pesan (party, bar, Atur Unit War Battle). ID dinormalkan dulu
## (spasi di tepi dibuang), dan ID yang tidak ada di `characters.json` tidak pernah menampilkan
## nama karakter lain: hasilnya teks `characters.unknown` di `menu_text.json`.


## ID yang sudah dinormalkan; `""` bila kosong.
static func normalize_id(character_id: Variant) -> String:
	return str(character_id).strip_edges() if character_id != null else ""


## `true` bila `character_id` (setelah dinormalkan) ada di `characters.json`.
static func exists(character_id: Variant) -> bool:
	var id: String = normalize_id(character_id)
	return not id.is_empty() and DataManager.has_entry("characters", id)


## Nama karakter `character_id`; `""` untuk ID kosong, teks pengganti untuk ID yang tidak dikenal.
static func get_display_name(character_id: Variant) -> String:
	var id: String = normalize_id(character_id)
	if id.is_empty():
		return ""
	if not DataManager.has_entry("characters", id):
		if OS.is_debug_build():
			push_warning("CharacterNames: ID karakter '%s' tidak dikenal." % id)
		return DataManager.read_string(
			DataManager.get_entry("menu_text", "characters"), "unknown", "")
	var name: String = DataManager.read_string(DataManager.get_character(id), "name", "")
	return name if not name.is_empty() else DataManager.read_string(
		DataManager.get_entry("menu_text", "characters"), "unknown", "")
