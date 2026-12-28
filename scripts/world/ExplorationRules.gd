class_name ExplorationRules
extends RefCounted
## Pembaca `exploration.json`: preset, zona kamera, lampu, dan subjudul tiap peta.

const TABLE: String = "exploration"
const PRESET_PATH: String = "res://assets/environment/presets/%s.tres"


## Preset sebuah peta beserta `overrides`-nya; `null` bila peta itu tidak memakainya (Chapter 1, 2).
static func get_preset(map_id: String) -> ExplorationPreset:
	var preset_id: String = get_preset_id(map_id)
	if preset_id.is_empty():
		return null
	var path: String = PRESET_PATH % preset_id
	var preset: ExplorationPreset = null
	if ResourceLoader.exists(path):
		preset = load(path) as ExplorationPreset
	if preset == null:
		push_warning("ExplorationRules: preset '%s' tidak bisa dimuat." % path)
		return null
	var map_data: Dictionary = get_map_data(map_id)
	if not map_data.has("overrides"):
		return preset
	return preset.with_overrides(DataManager.read_dict(map_data, "overrides"))


## Baris pertama di `areas` yang polanya (`*` = apa saja) cocok dengan ID peta.
static func get_preset_id(map_id: String) -> String:
	var areas: Dictionary = DataManager.get_entry(TABLE, "areas")
	for entry: Variant in DataManager.read_array(areas, "list"):
		var area: Dictionary = entry if entry is Dictionary else {}
		for pattern: Variant in DataManager.read_array(area, "maps"):
			if map_id.match(str(pattern)):
				return DataManager.read_string(area, "preset", "")
	return ""


## Data khusus satu peta (`subtitle`, `zones`, `lights`, `overrides`, `shots`); kosong bila tidak ada.
static func get_map_data(map_id: String) -> Dictionary:
	var maps: Dictionary = DataManager.get_entry(TABLE, "maps")
	return DataManager.read_dict(maps, map_id) if maps.has(map_id) else {}


## Sudut kamera sementara. Nilai yang ditulis ulang di `maps.{map_id}.shots.{shot_id}` didahulukan.
static func get_shot(shot_id: String, map_id: String) -> Dictionary:
	var shot: Dictionary = DataManager.read_dict(DataManager.get_entry(TABLE, "shots"), shot_id)
	var map_data: Dictionary = get_map_data(map_id)
	if not map_data.has("shots"):
		return shot
	var map_shots: Dictionary = DataManager.read_dict(map_data, "shots")
	if not map_shots.has(shot_id):
		return shot
	return shot.merged(DataManager.read_dict(map_shots, shot_id), true)


static func get_accent_light(kind: String) -> Dictionary:
	return DataManager.read_dict(DataManager.get_entry(TABLE, "accent_lights"), kind)


static func get_setting(key: String, fallback: float) -> float:
	return DataManager.read_float(DataManager.get_entry(TABLE, "settings"), key, fallback)
