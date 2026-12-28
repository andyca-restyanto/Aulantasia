class_name PixelSpriteRules
extends RefCounted
## Sheet 128 piksel per frame untuk peta yang terdaftar di `pixel_sprites.json` (dibuat
## `tools/build_pixel_sprites.py`), supaya pikselnya terlihat tanpa merusak wajahnya.
##
## Ukuran sheet dan susunan frame-nya sama dengan yang asli; hanya pikselnya yang berkelompok.

const TABLE: String = "pixel_sprites"
const SETTINGS: String = "settings"
const SPRITES_FOLDER: String = "res://assets/sprites"


## Versi 128 px dari `sheet_path` untuk peta itu, atau `sheet_path` sendiri bila petanya tidak
## terdaftar atau berkasnya belum dibuat.
static func get_sheet_path(sheet_path: String, map_id: String) -> String:
	if not DataManager.has_entry(TABLE, SETTINGS) or not sheet_path.begins_with(SPRITES_FOLDER):
		return sheet_path
	var settings: Dictionary = DataManager.get_entry(TABLE, SETTINGS)
	if not DataManager.read_array(settings, "maps").has(map_id):
		return sheet_path
	var pixel_path: String = (
		DataManager.read_string(settings, "folder", "") + sheet_path.trim_prefix(SPRITES_FOLDER))
	return pixel_path if ResourceLoader.exists(pixel_path, "Texture2D") else sheet_path


## Pengali tinggi semua tokoh di peta itu (`character_scale`), supaya sepadan dengan pagar dan
## bangunannya; 1 untuk peta yang tidak terdaftar.
static func get_character_scale(map_id: String) -> float:
	if not DataManager.has_entry(TABLE, SETTINGS):
		return 1.0
	var scales: Dictionary = DataManager.read_dict(
		DataManager.get_entry(TABLE, SETTINGS), "character_scale")
	return DataManager.read_float(scales, map_id, 1.0) if scales.has(map_id) else 1.0


## Banyaknya piksel sheet untuk satu piksel gambar versi 128 px.
static func get_block_size(frame_size: int) -> int:
	var settings: Dictionary = DataManager.get_entry(TABLE, SETTINGS)
	return maxi(1, frame_size / DataManager.read_int(settings, "frame_pixels", frame_size))
