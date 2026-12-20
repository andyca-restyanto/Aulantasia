extends Node
## Kualitas gambar: pilihan pemain (`user://graphics.cfg`), bawaan tiap platform, dan penurunan
## otomatis saat FPS rendah. Tingkat dan batasnya ada di `graphics.json`.
##
## Penurunan otomatis hanya berlaku di peta ber-preset (lihat ExplorationDirector) dan hanya selama
## game berjalan; pilihan yang disimpan pemain tidak ikut berubah.

const TABLE: String = "graphics"
const CONFIG_PATH: String = "user://graphics.cfg"
const CONFIG_SECTION: String = "graphics"
const AUTO: String = "auto"
const COMPATIBILITY_METHOD: String = "gl_compatibility"
## Jeda lebih panjang dari ini berarti game sedang memuat, bukan FPS rendah.
const LONGEST_FRAME: float = 0.5

## `auto`, atau ID tingkat di `levels`.
var quality: String = AUTO
var has_depth_of_field: bool = true

## Banyaknya tingkat yang sudah diturunkan otomatis.
var _dropped_levels: int = 0
## `true` selama pemain berada di peta ber-preset.
var _is_watching: bool = false
var _grace_left: float = 0.0
var _elapsed: float = 0.0
var _frames: int = 0
var _slow_windows: int = 0


func _ready() -> void:
	set_process(false)
	_load()


func _process(delta: float) -> void:
	if _grace_left > 0.0:
		_grace_left -= delta
		return
	if delta > LONGEST_FRAME or not get_window().has_focus():
		_restart_window()
		return
	_elapsed += delta
	_frames += 1
	if _elapsed < _get_monitor_value("window_seconds", 4.0):
		return
	var fps: float = _frames / _elapsed
	_restart_window()
	_judge(fps)


## Tingkat yang berlaku. `is_preset_map` = `false` untuk peta tanpa preset, yang hanya mengikuti
## pilihan pemain sendiri.
func get_level(is_preset_map: bool = true) -> Dictionary:
	var levels: Array = _get_levels()
	return {} if levels.is_empty() else levels[_get_level_index(is_preset_map)]


func get_quality_ids() -> Array[String]:
	var ids: Array[String] = [AUTO]
	for level: Dictionary in _get_levels():
		ids.append(DataManager.read_string(level, "id", ""))
	return ids


func get_quality_label(quality_id: String) -> String:
	for level: Dictionary in _get_levels():
		if DataManager.read_string(level, "id", "") == quality_id:
			return DataManager.read_string(level, "label", quality_id)
	return get_text("auto")


func get_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry(TABLE, "labels"), key, "")


func set_quality(quality_id: String) -> void:
	quality = quality_id
	_dropped_levels = 0
	_restart_window()
	_save()
	EventBus.graphics_changed.emit()


func set_depth_of_field(is_enabled: bool) -> void:
	has_depth_of_field = is_enabled
	_save()
	EventBus.graphics_changed.emit()


## Renderer Compatibility (Web) tidak punya Depth of Field.
func supports_depth_of_field() -> bool:
	return RenderingServer.get_current_rendering_method() != COMPATIBILITY_METHOD


## Dipakai semua kamera, termasuk di arena pertarungan.
func shows_depth_of_field() -> bool:
	return has_depth_of_field and supports_depth_of_field() and DataManager.read_bool(
		get_level(_is_watching), "depth_of_field", true)


func reset_to_default() -> void:
	has_depth_of_field = DataManager.read_bool(_get_platform(), "depth_of_field", true)
	set_quality(AUTO)


## Dipanggil tiap peta dimuat dan ditinggalkan; FPS dihitung lagi setelah masa tenggang.
func watch_performance(is_enabled: bool) -> void:
	_is_watching = is_enabled
	_grace_left = _get_monitor_value("grace_seconds", 3.0)
	_slow_windows = 0
	_restart_window()
	set_process(is_enabled)


func _judge(fps: float) -> void:
	if quality != AUTO:
		return
	var minimum: float = _get_monitor_value("minimum_fps", 45.0)
	if Engine.max_fps > 0:
		# Batas FPS yang dipasang sendiri bukan tanda komputernya kewalahan.
		minimum = minf(minimum, Engine.max_fps * 0.8)
	_slow_windows = _slow_windows + 1 if fps < minimum else 0
	if (
			_slow_windows < int(_get_monitor_value("slow_windows", 2.0))
			or _get_level_index(true) >= _get_levels().size() - 1):
		return
	_slow_windows = 0
	_dropped_levels += 1
	_grace_left = _get_monitor_value("grace_seconds", 3.0)
	EventBus.graphics_changed.emit()


func _get_level_index(is_preset_map: bool) -> int:
	# Urutan pertama di daftar ini adalah `auto`.
	var ids: Array[String] = get_quality_ids()
	if quality != AUTO:
		return maxi(ids.find(quality) - 1, 0)
	if not is_preset_map:
		return 0
	var first: int = maxi(
		ids.find(DataManager.read_string(_get_platform(), "level", "")) - 1, 0)
	return mini(first + _dropped_levels, ids.size() - 2)


func _get_levels() -> Array:
	return DataManager.read_array(DataManager.get_entry(TABLE, "levels"), "list")


func _get_platform() -> Dictionary:
	var platforms: Dictionary = DataManager.get_entry(TABLE, "platforms")
	for feature: String in ["web", "mobile"]:
		if OS.has_feature(feature) and platforms.has(feature):
			return DataManager.read_dict(platforms, feature)
	return DataManager.read_dict(platforms, "desktop")


func _get_monitor_value(key: String, fallback: float) -> float:
	return DataManager.read_float(DataManager.get_entry(TABLE, "monitor"), key, fallback)


func _restart_window() -> void:
	_elapsed = 0.0
	_frames = 0


func _load() -> void:
	has_depth_of_field = DataManager.read_bool(_get_platform(), "depth_of_field", true)
	if not FileAccess.file_exists(CONFIG_PATH):
		return
	var config: ConfigFile = ConfigFile.new()
	if config.load(CONFIG_PATH) != OK:
		push_warning("GraphicsSettings: %s tidak bisa dibaca, memakai bawaan." % CONFIG_PATH)
		return
	var saved_quality: Variant = config.get_value(CONFIG_SECTION, "quality", AUTO)
	if saved_quality is String and get_quality_ids().has(saved_quality):
		quality = saved_quality
	var saved_blur: Variant = config.get_value(
		CONFIG_SECTION, "depth_of_field", has_depth_of_field)
	if saved_blur is bool:
		has_depth_of_field = saved_blur


func _save() -> void:
	var config: ConfigFile = ConfigFile.new()
	config.set_value(CONFIG_SECTION, "quality", quality)
	config.set_value(CONFIG_SECTION, "depth_of_field", has_depth_of_field)
	var error: Error = config.save(CONFIG_PATH)
	if error != OK:
		push_error("GraphicsSettings: gagal menyimpan %s (%s)." % [CONFIG_PATH, error_string(error)])
