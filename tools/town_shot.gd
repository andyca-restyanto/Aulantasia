extends Node
## Memotret sebuah peta di beberapa titik, untuk membandingkan tampilannya sebelum dan sesudah diubah.
##
## Dijalankan sebagai scene supaya autoload aktif, dan tidak boleh `--headless`:
##   godot --path . res://tools/town_shot.tscn -- --name=sebelum --points="-6,2.6;4,14"
##
## Pilihan (semuanya opsional):
##   --scene=res://...   peta yang dipotret (bawaan: Amberfield)
##   --points="x,z;x,z"  tempat pemain berdiri
##   --flags=a,b         flag cerita yang dinyalakan sebelum peta dimuat
##   --recruit=a,b       karakter yang direkrut sebelum peta dimuat
##   --name=teks         awalan nama gambar di `_shots/`
##   --quality=id        tingkat di `graphics.json` (bawaan: full)
##   --fps               mengukur FPS di tiap titik setelah dipotret
##
## Tidak pernah menulis simpanan permainan maupun `user://graphics.cfg`: kualitas gambar hanya diganti
## di memori, dan game langsung ditutup setelah selesai.

const OUTPUT_FOLDER: String = "res://_shots"
const SHOT_SIZE: Vector2i = Vector2i(1280, 720)
const DEFAULT_SCENE: String = "res://scenes/world/chapter5/Amberfield.tscn"
const DEFAULT_POINTS: String = "-6,2.6;4,14;-6,-4.6;-20,2.6;22,2.6"
## Lama kamera, bayangan, dan kabut volumetrik menjadi stabil.
const LOAD_SECONDS: float = 2.0
const SETTLE_SECONDS: float = 1.6
const FPS_SECONDS: float = 5.0
const GROUND_PROBE_HEIGHT: float = 2.0

var _options: Dictionary[String, String] = {}


func _ready() -> void:
	_read_options()
	get_window().mode = Window.MODE_WINDOWED
	get_window().size = SHOT_SIZE
	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
	_override_graphics()
	# Induknya masih sibuk memasang node ini.
	_run.call_deferred()


func _read_options() -> void:
	for argument: String in OS.get_cmdline_user_args():
		var parts: PackedStringArray = argument.trim_prefix("--").split("=", true, 1)
		_options[parts[0]] = parts[1] if parts.size() > 1 else ""


## Langsung mengisi variabelnya, karena `set_quality()` menyimpan pilihan pemain.
func _override_graphics() -> void:
	GraphicsSettings.quality = _options.get("quality", "full")
	GraphicsSettings.has_depth_of_field = true


func _run() -> void:
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(OUTPUT_FOLDER))
	for flag: String in _options.get("flags", "").split(",", false):
		GameState.set_flag(flag)
	for character_id: String in _options.get("recruit", "").split(",", false):
		GameState.recruit_character(character_id)
	var map: WorldMap = _load_map()
	if map == null:
		get_tree().quit(1)
		return
	await get_tree().create_timer(LOAD_SECONDS).timeout
	for point: Vector2 in _read_points():
		await _take_shot(map, point)
	get_tree().quit()


func _load_map() -> WorldMap:
	var path: String = _options.get("scene", DEFAULT_SCENE)
	var scene: PackedScene = load(path) as PackedScene
	var map: WorldMap = scene.instantiate() as WorldMap if scene != null else null
	if map == null:
		push_error("town_shot: %s bukan peta." % path)
		return null
	get_tree().root.add_child(map)
	get_tree().current_scene = map
	return map


func _read_points() -> Array[Vector2]:
	var points: Array[Vector2] = []
	for text: String in _options.get("points", DEFAULT_POINTS).split(";", false):
		var values: PackedFloat64Array = text.split_floats(",")
		if values.size() == 2:
			points.append(Vector2(values[0], values[1]))
	return points


func _take_shot(map: WorldMap, point: Vector2) -> void:
	var player: PlayerController3D = map.get_node(^"%Player")
	var camera_rig: FieldCameraRig = map.get_node(^"%CameraRig")
	player.global_position = _find_ground(map, point)
	camera_rig.snap_to_target()
	await get_tree().create_timer(SETTLE_SECONDS).timeout
	_hide_interface()
	await RenderingServer.frame_post_draw
	var path: String = "%s/%s_%s_%s.png" % [
		OUTPUT_FOLDER, _options.get("name", "foto"), String.num(point.x, 1), String.num(point.y, 1)]
	var error: Error = get_viewport().get_texture().get_image().save_png(path)
	if error != OK:
		push_error("town_shot: gagal menyimpan %s (%s)." % [path, error_string(error)])
		return
	print("FOTO %s" % path)
	if _options.has("fps"):
		print("FPS %s %.1f" % [point, await _measure_fps()])


## Titik itu di atas tanahnya, termasuk di teras dan tangga.
func _find_ground(map: WorldMap, point: Vector2) -> Vector3:
	var top: Vector3 = Vector3(point.x, GROUND_PROBE_HEIGHT, point.y)
	var query: PhysicsRayQueryParameters3D = PhysicsRayQueryParameters3D.create(
		top, top + Vector3.DOWN * GROUND_PROBE_HEIGHT * 2.0, 1)
	var hit: Dictionary = map.get_world_3d().direct_space_state.intersect_ray(query)
	return Vector3(point.x, 0.0, point.y) if hit.is_empty() else hit["position"]


## Dicari ulang tiap foto, karena balon ucapan dan banner bisa dibuat belakangan.
func _hide_interface() -> void:
	for node: Node in get_tree().root.find_children("*", "CanvasLayer", true, false):
		(node as CanvasLayer).hide()


func _measure_fps() -> float:
	var started: int = Time.get_ticks_usec()
	var frames: int = 0
	while Time.get_ticks_usec() - started < FPS_SECONDS * 1000000.0:
		await get_tree().process_frame
		frames += 1
	return frames * 1000000.0 / (Time.get_ticks_usec() - started)
