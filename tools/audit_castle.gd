extends Node
## Memeriksa peta markas: semua pintu, spawn, tokoh, dan benda yang bisa diperiksa harus terjangkau
## dari titik datang pemain, tidak menempel satu sama lain, dan tidak berada di dalam benda.
##
##   godot --headless --path . res://tools/audit_castle.tscn [-- --level=3]
##
## Tidak pernah menulis simpanan permainan.

const SCENES: Array[String] = [
	"res://scenes/castle/CastleFloor1.tscn", "res://scenes/castle/CastleFloor2.tscn",
	"res://scenes/castle/CastleFloor3.tscn", "res://scenes/castle/CastleFloor4.tscn",
	"res://scenes/castle/CastleBasement.tscn", "res://scenes/castle/CastleRuneShop.tscn",
	"res://scenes/castle/CastleTraining.tscn", "res://scenes/castle/CastleArchery.tscn",
	"res://scenes/castle/CastleBar.tscn", "res://scenes/castle/CastleSmithy.tscn",
	"res://scenes/world/chapter3/AethelCrownGate.tscn"]
const FLAGS: Array[String] = [
	"ch3_council_exposed", "ch4_hollow_cleared", "ch4_brineport_sealed", "ch4_howlfen_siege_won",
	"ch4_mine_sealed", "ch4_completed", "ch5_gate_cleared", "ch5_amberfield_cleared",
	"ch5_willowmere_cleared", "ch5_dustmarch_cleared", "ch5_cinderhold_cleared",
	"ch5_deepanvil_cleared", "ch5_palmreach_cleared", "ch5_completed"]
const STEP: float = 0.2
const REACH: float = 1.3
const NPC_GAP: float = 1.0
const DOOR_GAP: float = 1.5
const PLAYER_RADIUS: float = 0.25
const NPC_RADIUS: float = 0.3

var _problems: int = 0


func _ready() -> void:
	_run.call_deferred()


func _run() -> void:
	var level: int = 5
	for argument: String in OS.get_cmdline_user_args():
		if argument.begins_with("--level="):
			level = argument.trim_prefix("--level=").to_int()
	GameState.set_flag("castle_hq_obtained")
	for number: int in range(2, level + 1):
		GameState.set_flag("castle_level_%d" % number)
	if level >= 3:
		for flag: String in FLAGS:
			GameState.set_flag(flag)
	for path: String in SCENES:
		await _check(path)
	print("MASALAH %d" % _problems)
	get_tree().quit()


func _check(path: String) -> void:
	var map: WorldMap = (load(path) as PackedScene).instantiate()
	# Yang diperiksa posnya; geraknya diperiksa `audit_castle_life.gd`.
	map.get_node(^"CastleLife").process_mode = Node.PROCESS_MODE_DISABLED
	get_tree().root.add_child(map)
	get_tree().current_scene = map
	await get_tree().create_timer(0.5).timeout
	var player: Node3D = map.get_node(^"%Player")
	var start: Vector3 = player.global_position
	var people: Dictionary[String, Vector3] = {}
	var targets: Dictionary[String, Vector3] = {}
	var doors: Dictionary[String, Vector3] = {}
	for node: Node in map.find_children("*", "Area3D", true, false):
		var place: Node3D = node
		if node is NPCInteractable:
			var is_shown: bool = place.is_visible_in_tree()
			# Rekrutan yang belum ada tetap diperiksa tempatnya bila areanya sudah terbuka.
			if node is CastleResidentNPC:
				var facility: Dictionary = CastleRules.get_facility((node as CastleResidentNPC)._facility_id)
				is_shown = CastleRules.is_area_open(DataManager.read_string(facility, "area", ""))
			if is_shown:
				people[str(node.name)] = place.global_position
		elif node is DoorPortal3D or node is MapExit:
			if not node is DoorPortal3D or (node as DoorPortal3D).is_available():
				doors[str(node.name)] = place.global_position
		elif node is Interactable and (node as Interactable).is_available():
			targets[str(node.get_path()).get_file()] = place.global_position
	var spots: Dictionary = DataManager.read_dict(DataManager.get_entry("castle", "roaming"), "spots")
	for spawner: Node in map.find_children("Roamers*", "", true, false):
		for spot_id: String in spots:
			var spot: Dictionary = spots[spot_id]
			var area: String = DataManager.read_string(spot, "area", "")
			if (CastleRules.is_area_open(area) and CastleRules.is_area_in(
					area, spawner.get("floor_number"), spawner.get("area_id"))):
				people["titik@" + spot_id] = DataManager.read_vector3(spot, "position", Vector3.ZERO)

	var bodies: Array[RID] = []
	for node: Node in map.find_children("*", "CollisionObject3D", true, false):
		if node == player or node.get_parent() is NPCInteractable or node is AmbientCitizenNPC:
			bodies.append((node as CollisionObject3D).get_rid())
	bodies.append((player as CollisionObject3D).get_rid())
	var reached: Dictionary[Vector2i, bool] = _flood(map, start, bodies, people)
	print("%s: %d petak, %d tokoh, %d pintu, %d benda" % [
		path.get_file(), reached.size(), people.size(), doors.size(), targets.size()])
	for group: Dictionary[String, Vector3] in [people, targets, doors]:
		for id: String in group:
			if not _is_near(reached, group[id], REACH):
				_report("TIDAK TERJANGKAU", id, group[id])
	var entry: Dictionary = DataManager.get_entry("maps", map.map_id)
	var spawns: Dictionary = DataManager.read_dict(entry, "spawns") if entry.has("spawns") else {}
	for id: String in spawns:
		var place: Vector3 = DataManager.read_vector3(spawns, id, Vector3.ZERO)
		if not _is_near(reached, place, STEP):
			_report("SPAWN TERTUTUP", id, place)
	var ids: Array[String] = people.keys()
	for index: int in ids.size():
		var place: Vector3 = people[ids[index]]
		if _is_solid(map, place, NPC_RADIUS * 0.6, bodies) and place.y < 0.1:
			_report("DI DALAM BENDA", ids[index], place)
		for other: int in range(index + 1, ids.size()):
			if place.distance_to(people[ids[other]]) < NPC_GAP:
				_report("BERIMPIT dengan " + ids[other], ids[index], place)
		for door: String in doors:
			if place.distance_to(doors[door]) < DOOR_GAP:
				_report("DEKAT PINTU " + door, ids[index], place)
		for target: String in targets:
			if place.distance_to(targets[target]) < 1.2:
				_report("DEKAT BENDA " + target, ids[index], place)
	map.queue_free()
	await get_tree().process_frame


func _flood(
		map: WorldMap, start: Vector3, bodies: Array[RID],
		people: Dictionary[String, Vector3]) -> Dictionary[Vector2i, bool]:
	var reached: Dictionary[Vector2i, bool] = {}
	var queue: Array[Vector2i] = [Vector2i(roundi(start.x / STEP), roundi(start.z / STEP))]
	reached[queue[0]] = true
	while not queue.is_empty():
		var cell: Vector2i = queue.pop_back()
		for side: Vector2i in [Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN]:
			var next: Vector2i = cell + side
			if reached.has(next) or absi(next.x) > 220 or absi(next.y) > 70:
				continue
			var place: Vector3 = Vector3(next.x * STEP, 0.0, next.y * STEP)
			if _is_solid(map, place, PLAYER_RADIUS, bodies) or _is_crowded(place, people):
				continue
			reached[next] = true
			queue.append(next)
	return reached


func _is_crowded(place: Vector3, people: Dictionary[String, Vector3]) -> bool:
	for other: Vector3 in people.values():
		if Vector2(place.x - other.x, place.z - other.z).length() < PLAYER_RADIUS + NPC_RADIUS:
			return true
	return false


func _is_solid(map: WorldMap, place: Vector3, radius: float, bodies: Array[RID]) -> bool:
	var shape: CylinderShape3D = CylinderShape3D.new()
	shape.radius = radius
	shape.height = 0.7
	var query: PhysicsShapeQueryParameters3D = PhysicsShapeQueryParameters3D.new()
	query.shape = shape
	query.transform.origin = Vector3(place.x, 0.45, place.z)
	query.exclude = bodies
	return not map.get_world_3d().direct_space_state.intersect_shape(query, 1).is_empty()


func _is_near(reached: Dictionary[Vector2i, bool], place: Vector3, distance: float) -> bool:
	var span: int = ceili(distance / STEP)
	var center: Vector2i = Vector2i(roundi(place.x / STEP), roundi(place.z / STEP))
	for x: int in range(-span, span + 1):
		for y: int in range(-span, span + 1):
			if Vector2(x, y).length() * STEP <= distance and reached.has(center + Vector2i(x, y)):
				return true
	return false


func _report(kind: String, id: String, place: Vector3) -> void:
	_problems += 1
	print("  %s: %s (%.1f, %.1f)" % [kind, id, place.x, place.z])
