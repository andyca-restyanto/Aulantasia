class_name ExplorationDirector
extends Node
## Menerapkan gaya sinematik (ExplorationPreset) pada peta yang terdaftar di `exploration.json`:
## kamera, cahaya, kabut, warna akhir, zona kamera, nama area, dan ucapan singkat.
##
## Ada di `FieldBase.tscn`, jadi siap lebih dulu daripada isi scene peta: CameraZone, FlickerLight,
## dan LightTransition membaca nilai yang sudah disesuaikan. Peta tanpa preset (Chapter 1 dan 2 selain kotanya)
## tidak diubah, kecuali pemain sendiri menurunkan kualitas gambarnya di Settings.

const ACCENT_LIGHT_SCENE: PackedScene = preload("res://scenes/world/props/AccentLight.tscn")
const COMPATIBILITY_METHOD: String = "gl_compatibility"
const RIM_PARAMETER: StringName = &"character_rim_scale"
const DIALOGUE_SHOT: String = "cutscene"
## Layer khusus sprite karakter (lihat CharacterSprite3D).
const CHARACTER_LAYER: int = 2

@export var player: PlayerController3D
@export var camera_rig: FieldCameraRig
## Mengganti preset dari `exploration.json` untuk satu scene.
@export var preset_override: ExplorationPreset

var _map_id: String = ""
var _preset: ExplorationPreset
var _zones: Array[ExplorationZone] = []
var _zones_inside: Array[ExplorationZone] = []
var _announced_titles: Array[String] = []
var _shot_id: String = ""
var _is_in_dialogue: bool = false
var _environment: Environment
var _has_volumetric_fog: bool = false
var _has_ssao: bool = false
## Lampu yang aslinya berbayangan, supaya bisa dinyalakan lagi.
var _shadow_lamps: Array[Light3D] = []


func _ready() -> void:
	_map_id = WorldMap.find_map_id(self)
	_preset = preset_override if preset_override != null else ExplorationRules.get_preset(_map_id)
	_remember_quality()
	EventBus.graphics_changed.connect(_apply_quality)
	set_physics_process(_preset != null)
	if _preset != null:
		_apply_preset()
		_read_map_data()
		EventBus.dialogue_started.connect(_on_event_bus_dialogue_started)
		EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)
	GraphicsSettings.watch_performance(GraphicsSettings.manages_map(_preset != null))
	_apply_quality()


func _exit_tree() -> void:
	GraphicsSettings.watch_performance(false)
	if _preset != null:
		RenderingServer.global_shader_parameter_set(RIM_PARAMETER, 1.0)


func _physics_process(_delta: float) -> void:
	for zone: ExplorationZone in _zones:
		var was_inside: bool = _zones_inside.has(zone)
		var is_inside: bool = zone.contains(player.global_position, was_inside)
		if was_inside and not is_inside:
			_zones_inside.erase(zone)
		# Nama dan ucapannya menunggu sampai dialog selesai.
		elif is_inside and not was_inside and not _is_in_dialogue:
			_zones_inside.append(zone)
			_enter_zone(zone)
	_refresh_shot()


# --- Preset ---

func _apply_preset() -> void:
	camera_rig.distance *= _preset.zoom
	camera_rig.tilt_degrees += _preset.tilt_offset
	camera_rig.follow_smoothing = _preset.follow_smoothing
	camera_rig.look_ahead_distance = _preset.look_ahead_distance
	camera_rig.look_ahead_smoothing = _preset.look_ahead_smoothing
	camera_rig.avoids_geometry = _preset.avoids_geometry
	camera_rig.dof_blur_amount *= _preset.blur_scale
	camera_rig.dof_far_margin += _preset.extra_focus
	RenderingServer.global_shader_parameter_set(RIM_PARAMETER, _preset.rim_scale)
	_apply_sun()
	_apply_environment()
	_scale_lamps()
	if _preset.fill_energy > 0.0:
		_add_fill_light()


func _apply_sun() -> void:
	var sun: DirectionalLight3D = get_parent().get_node_or_null(^"Sun") as DirectionalLight3D
	if sun == null:
		return
	sun.light_energy *= _preset.sun_energy_scale
	sun.light_color = sun.light_color.lerp(_preset.sun_tint, _preset.sun_tint_weight)


func _apply_environment() -> void:
	if _environment == null:
		return
	_environment.ambient_light_energy *= _preset.ambient_energy_scale
	_environment.ambient_light_color = _environment.ambient_light_color.lerp(
		_preset.ambient_tint, _preset.ambient_tint_weight)
	_environment.volumetric_fog_density *= _preset.fog_density_scale
	_environment.volumetric_fog_albedo = _environment.volumetric_fog_albedo.lerp(
		_preset.fog_tint, _preset.fog_tint_weight)
	_environment.tonemap_exposure *= _preset.exposure_scale
	if _is_compatibility():
		# Cahaya renderer ini jauh lebih terang dan warnanya mudah memudar.
		_environment.tonemap_exposure *= ExplorationRules.get_setting("web_exposure", 1.0)
	_environment.glow_intensity *= _preset.glow_scale
	_environment.adjustment_contrast *= _preset.contrast_scale
	_environment.adjustment_saturation *= _preset.saturation_scale


func _scale_lamps() -> void:
	for node: Node in get_parent().find_children("*", "OmniLight3D", true, false):
		var lamp: OmniLight3D = node as OmniLight3D
		var is_warm: bool = lamp.light_color.r >= lamp.light_color.b
		lamp.light_energy *= _preset.warm_light_scale if is_warm else _preset.cool_light_scale


## Mengangkat wajah karakter di tempat gelap tanpa menerangi petanya.
func _add_fill_light() -> void:
	var fill: OmniLight3D = OmniLight3D.new()
	fill.light_color = _preset.fill_color
	fill.light_energy = _preset.fill_energy
	fill.light_cull_mask = CHARACTER_LAYER
	fill.light_volumetric_fog_energy = 0.0
	fill.omni_range = ExplorationRules.get_setting("fill_range", 7.0)
	fill.position = Vector3(
		0.0, ExplorationRules.get_setting("fill_height", 1.6),
		ExplorationRules.get_setting("fill_depth", 2.6))
	player.add_child.call_deferred(fill)


func _read_map_data() -> void:
	var map_data: Dictionary = ExplorationRules.get_map_data(_map_id)
	if map_data.has("zones"):
		for entry: Variant in DataManager.read_array(map_data, "zones"):
			_zones.append(ExplorationZone.new(entry if entry is Dictionary else {}))
	if map_data.has("lights"):
		for entry: Variant in DataManager.read_array(map_data, "lights"):
			var data: Dictionary = entry if entry is Dictionary else {}
			var light: AccentLight = ACCENT_LIGHT_SCENE.instantiate()
			light.kind = DataManager.read_string(data, "kind", light.kind)
			light.position = DataManager.read_vector3(data, "position", Vector3.ZERO)
			get_parent().add_child.call_deferred(light)


# --- Zona dan sudut kamera ---

func _enter_zone(zone: ExplorationZone) -> void:
	if not zone.title.is_empty() and not _announced_titles.has(zone.title):
		_announced_titles.append(zone.title)
		EventBus.area_banner_requested.emit(zone.title, zone.subtitle)
	if not zone.callout.is_empty():
		_say_callout(zone.callout)


## Tiap ucapan hanya sekali; tandanya ikut tersimpan di simpanan.
func _say_callout(callout: Dictionary) -> void:
	var flag: String = DataManager.read_string(callout, "flag", "")
	if GameState.get_flag(flag):
		return
	var speaker: Node3D = _find_speaker(DataManager.read_optional_string(callout, "speaker"))
	if speaker == null:
		return
	GameState.set_flag(flag)
	EventBus.bark_requested.emit(
		speaker, DataManager.read_string(callout, "text", ""),
		ExplorationRules.get_setting("callout_seconds", 4.0))


## `null` bila tokohnya sedang tidak ada di peta.
func _find_speaker(npc_id: String) -> Node3D:
	if npc_id.is_empty():
		return player
	for node: Node in get_tree().get_nodes_in_group(PartyStage.CAST_GROUP):
		var npc: NPCInteractable = node as NPCInteractable
		if npc != null and npc.npc_id == npc_id and npc.is_visible_in_tree():
			return npc
	return null


## Dialog didahulukan, lalu zona yang terakhir dimasuki.
func _refresh_shot() -> void:
	var shot_id: String = ""
	if _is_in_dialogue:
		shot_id = DIALOGUE_SHOT
	else:
		for zone: ExplorationZone in _zones_inside:
			if not zone.shot_id.is_empty():
				shot_id = zone.shot_id
	if shot_id == _shot_id:
		return
	_shot_id = shot_id
	if shot_id.is_empty():
		camera_rig.blend_shot(
			1.0, 0.0, Vector3.ZERO, 0.0, ExplorationRules.get_setting("shot_return_seconds", 1.4))
		return
	var shot: Dictionary = ExplorationRules.get_shot(shot_id, _map_id)
	camera_rig.blend_shot(
		DataManager.read_float(shot, "zoom", 1.0),
		DataManager.read_float(shot, "tilt_offset", 0.0),
		DataManager.read_vector3(shot, "offset", Vector3.ZERO),
		DataManager.read_float(shot, "extra_focus", 0.0),
		DataManager.read_float(shot, "seconds", 1.0))


# --- Kualitas gambar ---

func _is_compatibility() -> bool:
	return RenderingServer.get_current_rendering_method() == COMPATIBILITY_METHOD


func _remember_quality() -> void:
	var world: WorldEnvironment = (
		get_parent().get_node_or_null(^"WorldEnvironment") as WorldEnvironment)
	if world != null and world.environment != null:
		_environment = world.environment
		_has_volumetric_fog = _environment.volumetric_fog_enabled
		_has_ssao = _environment.ssao_enabled
	for node: Node in get_parent().find_children("*", "OmniLight3D", true, false):
		var lamp: Light3D = node as Light3D
		if lamp.shadow_enabled:
			_shadow_lamps.append(lamp)


## Bayangan matahari dan skala render tidak pernah dikurangi: karakter tetap menapak dan tajam.
func _apply_quality() -> void:
	var level: Dictionary = GraphicsSettings.get_level(_preset != null)
	for lamp: Light3D in _shadow_lamps:
		if is_instance_valid(lamp):
			lamp.shadow_enabled = DataManager.read_bool(level, "lamp_shadows", true)
	if _environment == null:
		return
	_environment.ssao_enabled = _has_ssao and DataManager.read_bool(level, "ssao", true)
	var shows_volumetric: bool = DataManager.read_bool(level, "volumetric_fog", true)
	_environment.volumetric_fog_enabled = _has_volumetric_fog and shows_volumetric
	if _preset == null:
		return
	var is_compatibility: bool = _is_compatibility()
	if is_compatibility:
		# SSAO renderer ini meninggalkan tepi gelap di sekeliling sprite.
		_environment.ssao_enabled = false
	_environment.fog_enabled = (
		_preset.simple_fog_density > 0.0 and (is_compatibility or not shows_volumetric))
	_environment.fog_density = _preset.simple_fog_density * (
		ExplorationRules.get_setting("web_fog", 1.0) if is_compatibility else 1.0)
	# Dicampur dengan warna latar, supaya ruang gelap tidak menjadi abu-abu.
	_environment.fog_light_color = _environment.volumetric_fog_albedo.lerp(
		_environment.background_color, 0.6)
	_environment.fog_sky_affect = 0.0


func _on_event_bus_dialogue_started(_dialogue_id: String) -> void:
	_is_in_dialogue = true
	camera_rig.is_look_ahead_paused = true


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	_is_in_dialogue = false
	camera_rig.is_look_ahead_paused = false
