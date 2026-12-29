extends Node
## Memeriksa adegan yang dipasang lewat `story_stages.json` (lihat `StoryStageSpawner.gd`): tokoh dan
## benda harus terjangkau, tidak di dalam benda lain, dan tidak menempel ke warga, pintu, atau
## satu sama lain; tepi pemicu minimal 1,5 unit dari titik datang pemain.
##
##   godot --headless --path . res://tools/audit_stages.tscn [-- --maps=valenport,ironhollow]
##   ... -- --maps=valenport --draw     menggambar denah tempat kosongnya
##   ... -- --flags=ch6_chair_story     menyalakan flag dulu, untuk memeriksa jalur cerita lain
##
## Di denah: `.` kosong, `#` padat atau tidak terjangkau, `n` dekat warga, `w` jalur warga,
## `d` dekat pintu atau titik datang, `s` dekat adegan yang sudah dipasang. Satu huruf = 1 unit.
## Tidak pernah menulis simpanan permainan.

const STEP: float = 0.25
const REACH: float = 1.3
const NPC_GAP: float = 1.0
const DOOR_GAP: float = 1.5
const PLAYER_RADIUS: float = 0.25
const BODY_RADIUS: float = 0.2
## Daerah yang diperiksa: kotak yang memuat semua titik datang, ditambah pinggiran ini. Gerbang kota
## terbuka ke luar, jadi tanpa batas ini daerah kosong di luar pagar ikut terhitung.
const MARGIN: Vector2 = Vector2(6.0, 7.0)
## Keadaan dunia saat Chapter 6 dimulai.
const FLAGS: Array[String] = [
	"kael_joined", "ch01_completed", "ch2_completed", "ch2_frostgate_called", "ch2_village_rested",
	"ch3_frostgate_arrived", "ch3_started", "ch3_decree_seen", "ch3_council_exposed",
	"castle_hq_obtained", "ch3_completed", "ch4_started", "ch4_ford_arrived", "ch4_edda_joined",
	"ch4_hollow_arrived", "ch4_hollow_cleared", "ch4_river_east_open", "ch4_brineport_sealed",
	"ch4_howlfen_siege_won", "ch4_mine_sealed", "ch4_completed", "ch4_end_shown", "ch5_started",
	"ch5_gate_cleared", "ch5_amberfield_cleared", "ch5_willowmere_cleared", "ch5_dustmarch_cleared",
	"ch5_cinderhold_cleared", "ch5_deepanvil_cleared", "ch5_palmreach_cleared", "ch5_s8_01_smuggled",
	"ch5_s8_war_won", "ch5_completed", "ch5_end_shown", "castle_level_2", "castle_level_3"]

var _problems: int = 0


func _ready() -> void:
	_run.call_deferred()


func _run() -> void:
	var stages: Dictionary = DataManager.get_entry(StoryStageSpawner.TABLE, "stages")
	var wanted: Array = stages.keys()
	var draws: bool = false
	for argument: String in OS.get_cmdline_user_args():
		if argument.begins_with("--maps="):
			wanted = Array(argument.trim_prefix("--maps=").split(",", false))
		draws = draws or argument == "--draw"
	GameState.reset_new_game()
	for flag: String in FLAGS:
		GameState.set_flag(flag)
	for argument: String in OS.get_cmdline_user_args():
		if argument.begins_with("--flags="):
			for flag: String in argument.trim_prefix("--flags=").split(",", false):
				GameState.set_flag(flag)
	GameState.completed_chapter = 5
	for map_id: String in wanted:
		var path: String = _find_scene(map_id)
		if path.is_empty():
			_report("PETA TIDAK ADA", map_id, Vector3.ZERO)
			continue
		var entries: Array = stages.get(map_id, [])
		await _check(path, entries.filter(StoryStageSpawner.is_on_route), draws)
	print("MASALAH %d" % _problems)
	get_tree().quit()


## Scene peta dicari dari isinya, karena `maps.json` tidak mencatat path-nya.
func _find_scene(map_id: String) -> String:
	var folders: Array[String] = ["res://scenes/world", "res://scenes/castle"]
	while not folders.is_empty():
		var folder: String = folders.pop_back()
		for child: String in DirAccess.get_directories_at(folder):
			if child != "props":
				folders.append(folder.path_join(child))
		for file: String in DirAccess.get_files_at(folder):
			var path: String = folder.path_join(file)
			if file.get_extension() == "tscn" and FileAccess.get_file_as_string(path).contains(
					"\nmap_id = \"%s\"" % map_id):
				return path
	return ""


func _check(path: String, entries: Array, draws: bool) -> void:
	var map: WorldMap = (load(path) as PackedScene).instantiate()
	get_tree().root.add_child(map)
	get_tree().current_scene = map
	await get_tree().create_timer(0.4).timeout
	var player: Node3D = map.get_node(^"%Player")
	var staged: Node = map.get_node(^"StoryStageSpawner")
	var people: Dictionary[String, Vector3] = {}
	var doors: Dictionary[String, Vector3] = {}
	var paths: Array[PackedVector3Array] = []
	var bodies: Array[RID] = [(player as CollisionObject3D).get_rid()]
	for node: Node in map.find_children("*", "CollisionObject3D", true, false):
		var place: Node3D = node
		if node.get_parent() is NPCInteractable or node is AmbientCitizenNPC or staged.is_ancestor_of(node):
			bodies.append((node as CollisionObject3D).get_rid())
		if staged.is_ancestor_of(node):
			continue
		if node is NPCInteractable and place.is_visible_in_tree():
			people[str(node.name)] = place.global_position
		elif node is AmbientCitizenNPC and place.is_visible_in_tree():
			people[str(node.name) + "*"] = place.global_position
		elif node is DoorPortal3D or node is MapExit:
			doors[str(node.name)] = place.global_position
		elif node is Interactable and (node as Interactable).is_available():
			people[str(node.name)] = place.global_position
	_read_walkers(map.map_id, people, paths)
	var spawns: Dictionary[String, Vector3] = {}
	var entry: Dictionary = DataManager.get_entry("maps", map.map_id)
	if entry.has("spawns"):
		for id: String in DataManager.read_dict(entry, "spawns"):
			spawns[id] = DataManager.read_vector3(DataManager.read_dict(entry, "spawns"), id, Vector3.ZERO)
	var starts: Array[Vector3] = [player.global_position]
	starts.append_array(spawns.values())
	var reached: Dictionary[Vector2i, bool] = _flood(map, starts, bodies)
	print("%s (%s): %d petak, %d adegan" % [map.map_id, path.get_file(), reached.size(), entries.size()])
	var placed: Array[Dictionary] = []
	for data: Dictionary in entries:
		_check_entry(map, data, reached, bodies, people, doors, spawns, paths, placed)
	if draws:
		_draw(reached, people, doors, spawns, paths, entries)
	map.queue_free()
	await get_tree().process_frame


## Warga yang berjalan boleh ditembus, tetapi tokoh cerita jangan berdiri di jalurnya.
func _read_walkers(
		map_id: String, people: Dictionary[String, Vector3], paths: Array[PackedVector3Array]) -> void:
	var towns: Dictionary = DataManager.get_entry("ambient_npcs", "towns")
	if not towns.has(map_id):
		return
	var citizens: Variant = towns[map_id]
	if citizens is Dictionary:
		citizens = (citizens as Dictionary).get("citizens", [])
	for citizen: Dictionary in citizens:
		if citizen.has("waypoints"):
			var path: PackedVector3Array = []
			for point: Array in citizen["waypoints"]:
				path.append(Vector3(point[0], 0.0, point[-1]))
			paths.append(path)
	for id: String in people.keys():
		if id.ends_with("*"):
			for path: PackedVector3Array in paths:
				if _path_distance(path, people[id]) < 0.6:
					people.erase(id)
					break


func _path_distance(path: PackedVector3Array, place: Vector3) -> float:
	var nearest: float = INF
	for index: int in path.size() - 1:
		var point: Vector3 = Geometry3D.get_closest_point_to_segment(
			Vector3(place.x, 0.0, place.z), path[index], path[index + 1])
		nearest = minf(nearest, _flat_distance(point, place))
	return nearest


func _check_entry(
		map: WorldMap, data: Dictionary, reached: Dictionary[Vector2i, bool], bodies: Array[RID],
		people: Dictionary[String, Vector3], doors: Dictionary[String, Vector3],
		spawns: Dictionary[String, Vector3], paths: Array[PackedVector3Array],
		placed: Array[Dictionary]) -> void:
	var id: String = data["name"]
	var place: Vector3 = DataManager.read_vector3(data, "position", Vector3.ZERO)
	if data["kind"] == "trigger":
		if data.has("triggers_on_map_entered"):
			return
		var half: Vector3 = DataManager.read_vector3(data, "size", Vector3(3.0, 2.0, 3.0)) * 0.5
		for spawn: String in spawns:
			var gap: Vector3 = ((spawns[spawn] - place).abs() - half).max(Vector3.ZERO)
			if Vector2(gap.x, gap.z).length() < DOOR_GAP:
				_report("PEMICU DEKAT TITIK DATANG " + spawn, id, place)
		if not _is_near(reached, place, maxf(half.x, half.z)):
			_report("PEMICU TIDAK TERJANGKAU", id, place)
		return
	if data["kind"] == "prop":
		return
	if not _is_near(reached, place, REACH):
		_report("TIDAK TERJANGKAU", id, place)
	if _is_solid(map, place, BODY_RADIUS, bodies):
		_report("DI DALAM BENDA", id, place)
	for other: String in people:
		if _flat_distance(people[other], place) < NPC_GAP:
			_report("BERIMPIT dengan " + other, id, place)
	for door: String in doors:
		if _flat_distance(doors[door], place) < DOOR_GAP:
			_report("DEKAT PINTU " + door, id, place)
	for spawn: String in spawns:
		if _flat_distance(spawns[spawn], place) < NPC_GAP:
			_report("DEKAT TITIK DATANG " + spawn, id, place)
	if data["kind"] == "npc":
		for path: PackedVector3Array in paths:
			if _path_distance(path, place) < 0.5:
				_report("DI JALUR WARGA", id, place)
	for other: Dictionary in placed:
		if (_flat_distance(other["place"], place) < NPC_GAP - 0.05
				and not _is_exclusive(data, other["data"])):
			_report("BERIMPIT dengan " + str(other["data"]["name"]), id, place)
	placed.append({"data": data, "place": place})


## Dua entri di tempat yang sama tidak masalah bila flagnya bergantian, atau tokohnya sama.
func _is_exclusive(first: Dictionary, second: Dictionary) -> bool:
	if first.has("npc_id") and first.get("npc_id") == second.get("npc_id"):
		return true
	for pair: Array in [[first, second], [second, first]]:
		var flag: String = (pair[0] as Dictionary).get("required_flag", "")
		if not flag.is_empty() and flag == (pair[1] as Dictionary).get("blocked_by_flag", ""):
			return true
	return first.has("group") and first.get("group") != second.get("group")


func _flood(
		map: WorldMap, starts: Array[Vector3], bodies: Array[RID]) -> Dictionary[Vector2i, bool]:
	var reached: Dictionary[Vector2i, bool] = {}
	var queue: Array[Vector2i] = []
	var area: Rect2 = Rect2(starts[0].x, starts[0].z, 0.0, 0.0)
	for start: Vector3 in starts:
		area = area.expand(Vector2(start.x, start.z))
	area = area.grow_individual(MARGIN.x, MARGIN.y, MARGIN.x, MARGIN.y)
	for start: Vector3 in starts:
		if start.y < 0.3:
			queue.append(_to_cell(start))
			reached[queue[-1]] = true
	while not queue.is_empty():
		var cell: Vector2i = queue.pop_back()
		for side: Vector2i in [Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN]:
			var next: Vector2i = cell + side
			if reached.has(next) or not area.has_point(Vector2(next) * STEP):
				continue
			if _is_solid(map, Vector3(next.x * STEP, 0.0, next.y * STEP), PLAYER_RADIUS, bodies):
				continue
			reached[next] = true
			queue.append(next)
	return reached


func _to_cell(place: Vector3) -> Vector2i:
	return Vector2i(roundi(place.x / STEP), roundi(place.z / STEP))


func _is_solid(map: WorldMap, place: Vector3, radius: float, bodies: Array[RID]) -> bool:
	var shape: CylinderShape3D = CylinderShape3D.new()
	shape.radius = radius
	shape.height = 0.7
	var query: PhysicsShapeQueryParameters3D = PhysicsShapeQueryParameters3D.new()
	query.shape = shape
	query.collision_mask = 1
	query.transform.origin = Vector3(place.x, 0.45, place.z)
	query.exclude = bodies
	return not map.get_world_3d().direct_space_state.intersect_shape(query, 1).is_empty()


func _is_near(reached: Dictionary[Vector2i, bool], place: Vector3, distance: float) -> bool:
	var span: int = ceili(distance / STEP)
	for x: int in range(-span, span + 1):
		for y: int in range(-span, span + 1):
			if Vector2(x, y).length() * STEP <= distance and reached.has(_to_cell(place) + Vector2i(x, y)):
				return true
	return false


func _flat_distance(first: Vector3, second: Vector3) -> float:
	return Vector2(first.x - second.x, first.z - second.z).length()


func _report(kind: String, id: String, place: Vector3) -> void:
	_problems += 1
	print("  %s: %s (%.1f, %.1f)" % [kind, id, place.x, place.z])


func _draw(
		reached: Dictionary[Vector2i, bool], people: Dictionary[String, Vector3],
		doors: Dictionary[String, Vector3], spawns: Dictionary[String, Vector3],
		paths: Array[PackedVector3Array], entries: Array) -> void:
	var low: Vector2 = Vector2.INF
	var high: Vector2 = -Vector2.INF
	for cell: Vector2i in reached:
		low = low.min(Vector2(cell) * STEP)
		high = high.max(Vector2(cell) * STEP)
	print("    x %d .. %d" % [floori(low.x), ceili(high.x)])
	for z: int in range(floori(low.y), ceili(high.y) + 1):
		var row: String = ""
		for x: int in range(floori(low.x), ceili(high.x) + 1):
			var place: Vector3 = Vector3(x, 0.0, z)
			var free: bool = reached.has(_to_cell(place)) and not range(8).any(func(index: int) -> bool:
				return not reached.has(_to_cell(
					place + Vector3.RIGHT.rotated(Vector3.UP, index * PI / 4.0) * 0.5)))
			var mark: String = "." if free else "#"
			if free:
				if people.values().any(func(other: Vector3) -> bool: return _flat_distance(other, place) < 1.2):
					mark = "n"
				elif (doors.values() + spawns.values()).any(
						func(other: Vector3) -> bool: return _flat_distance(other, place) < DOOR_GAP):
					mark = "d"
				elif entries.any(func(data: Dictionary) -> bool:
						return data["kind"] != "trigger" and _flat_distance(
							DataManager.read_vector3(data, "position", Vector3.ZERO), place) < 1.2):
					mark = "s"
				elif paths.any(func(path: PackedVector3Array) -> bool:
						return _path_distance(path, place) < 0.6):
					mark = "w"
			row += mark
		print("%4d %s" % [z, row])
