extends Node
## Membuka scene satu per satu di browser supaya `record.mjs` bisa mencatat semua shader yang dipakainya.
## Hanya dijalankan `record.mjs`; tidak pernah menyimpan permainan maupun pengaturan.
##
## Argumen: `--scenes=res://a.tscn,res://b.tscn`. `battle` = arena beserta semua sihir dan efek.

const EFFECT_FOLDER: String = "res://scenes/battle/effects/"
const BATTLE_SCENE: String = "res://scenes/battle/BattleArena.tscn"
const FRAMES_PER_VIEW: int = 3
const SPELL_GAP_SECONDS: float = 0.12

var _camera: Camera3D


func _ready() -> void:
	_run.call_deferred()


func _run() -> void:
	for argument: String in OS.get_cmdline_user_args():
		if argument.begins_with("--scenes="):
			for path: String in argument.trim_prefix("--scenes=").split(",", false):
				print("REKAM %s" % path)
				if path == "battle":
					await _record_battles()
				else:
					await _record_scene(path)
	print("REKAM SELESAI")


func _record_scene(path: String) -> void:
	var scene: PackedScene = load(path) as PackedScene
	if scene == null:
		return
	var node: Node = scene.instantiate()
	if node is WarBattleArena:
		(node as WarBattleArena).setup(_find_war_battle(path), false)
	_open(node)
	await _view_everything(node)
	await _close(node)


func _find_war_battle(path: String) -> String:
	var battles: Dictionary = DataManager.get_table("war_battles")
	for id: String in battles:
		if battles[id] is Dictionary and DataManager.read_optional_string(battles[id], "scene_path") == path:
			return id
	return "war_ch2_sylvanveil"


## Satu pertarungan untuk tiap latar, lalu semua sihir di latar terakhir.
func _record_battles() -> void:
	var seen: Array[String] = []
	var encounters: Dictionary = DataManager.get_table("encounters")
	for id: String in encounters:
		var backdrop: String = DataManager.read_optional_string(encounters[id], "backdrop")
		if seen.has(backdrop):
			continue
		seen.append(backdrop)
		var request: BattleRequest = BattleRequest.new()
		request.encounter_id = id
		var arena: BattleArena = (load(BATTLE_SCENE) as PackedScene).instantiate()
		arena.setup(request)
		_open(arena)
		await _view_everything(arena)
		if seen.size() == 1:
			await _play_effects(arena)
			_find_sun(arena).shadow_enabled = false
			await _play_effects(arena)
		await _close(arena)


func _play_effects(arena: Node) -> void:
	for file: String in ResourceLoader.list_directory(EFFECT_FOLDER):
		var effect: Node3D = (load(EFFECT_FOLDER + file) as PackedScene).instantiate() as Node3D
		arena.add_child(effect)
		await get_tree().create_timer(SPELL_GAP_SECONDS).timeout
		if is_instance_valid(effect):
			effect.queue_free()
	var runes: Dictionary = DataManager.get_table("runes")
	var points: Array[Vector3] = [Vector3(-1.5, 0.0, 0.0), Vector3(-1.5, 0.0, 1.0)]
	for id: String in runes:
		for spell: Dictionary in DataManager.read_array(runes[id], "spells"):
			var vfx: SpellVfx = SpellVfx.create(arena, spell, Color.ORANGE)
			vfx.play_cast(Vector3.RIGHT, SpellVfx.get_cast_style(spell), 0.2)
			vfx.play_travel(Vector3.RIGHT, points)
			vfx.play_impact(points)
			await get_tree().create_timer(SPELL_GAP_SECONDS).timeout
	await get_tree().create_timer(2.0).timeout


func _open(node: Node) -> void:
	get_tree().root.add_child(node)
	get_tree().current_scene = node


func _close(node: Node) -> void:
	# Adegan yang selesai sendiri bisa sudah berpindah scene.
	if is_instance_valid(node):
		node.queue_free()
	await _draw(2)


## Kamera biasa, lalu kamera tinggi yang melihat seluruh peta: dengan semua benda tersembunyi ditampilkan,
## bangunan memudar, dan matahari tanpa bayangan (tingkat "Ringan").
func _view_everything(node: Node) -> void:
	await _draw(FRAMES_PER_VIEW)
	# Yang sesudah ini belum tentu terlihat saat peta baru dibuka.
	print("REKAM nanti")
	var sun: DirectionalLight3D = _find_sun(node)
	if sun == null:
		return
	_camera = Camera3D.new()
	_camera.far = 600.0
	_camera.fov = 75.0
	node.add_child(_camera)
	_camera.look_at_from_position(Vector3(0.0, 45.0, 30.0), Vector3.ZERO)
	if node is WorldMap and (node.get_node(^"%Player") as Node3D).global_position.length() > 60.0:
		var middle: Vector3 = (node.get_node(^"%Player") as Node3D).global_position
		_camera.look_at_from_position(middle + Vector3(0.0, 110.0, 70.0), middle)
	_camera.make_current()
	await _draw(FRAMES_PER_VIEW)
	_show_all(node)
	await _draw(FRAMES_PER_VIEW)
	_fade_props(node, 0.5)
	await _draw(FRAMES_PER_VIEW)
	sun.shadow_enabled = false
	await _draw(FRAMES_PER_VIEW)
	_fade_props(node, 0.0)
	await _draw(FRAMES_PER_VIEW)


func _find_sun(node: Node) -> DirectionalLight3D:
	var suns: Array[Node] = node.find_children("*", "DirectionalLight3D", true, false)
	return null if suns.is_empty() else suns[0]


func _show_all(node: Node) -> void:
	for child: Node in node.find_children("*", "Node3D", true, false):
		if not (child is Light3D):
			(child as Node3D).show()


func _fade_props(node: Node, transparency: float) -> void:
	var fader: OcclusionFader = node.get_node_or_null(^"OcclusionFader") as OcclusionFader
	if fader == null:
		return
	fader.set_physics_process(false)
	for prop: OcclusionFader.FadingProp in fader._props:
		prop.set_transparency(transparency)


func _draw(frames: int) -> void:
	for index: int in frames:
		await RenderingServer.frame_post_draw
