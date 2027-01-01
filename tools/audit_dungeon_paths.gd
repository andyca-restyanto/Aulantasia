extends Node
## Menjelajahi tiap layar dungeon dengan badan seukuran pemain, seolah semua penghalang teka-teki sudah terbuka.
##   godot --headless --path . res://tools/audit_dungeon_paths.tscn -- chapter5
## Kata sesudah `--` membatasi folder atau nama scene. Dilaporkan bila titik masuk terhalang, bila pintu, peti, atau benda
## periksa tidak bisa dicapai, bila sebuah pintu tidak punya titik tujuan, dan bila pemain tertahan badan padat tanpa
## gambar di atas tanah yang terlihat (`TAK TERLIHAT`). Tidak menulis simpanan.

const CELL: float = 0.4
const RADIUS: float = 0.25
const SCENES: String = ("^(ChainPost|SaltVault|SunkenPool|GreyMine|SevenTowers|DriftwoodDam|SealedGranary|WillowRoots|WaystoneRuins|FirstFurnace|"
	+ "ThousandHammers|CoralShipyard|RavenFortress|GrayGreenhouse|RiderTomb|InnerWorkshop|LowerCanal|ForestBeacon|HillBeacon|CoastBeacon)[AB]?\\d\\.tscn$")
## Ruang yang hanya terhubung Batu Jalan, jadi tidak bisa dijelajahi berjalan kaki dari satu titik.
const SPLIT: Array[String] = ["WaystoneRuins5"]

var _problems: int = 0
var _maps: Dictionary = {}
var _grounds: Array[AABB] = []
var _shape: CapsuleShape3D = CapsuleShape3D.new()


func _ready() -> void:
	_shape.radius = RADIUS
	_shape.height = 0.8
	_maps = JSON.parse_string(FileAccess.get_file_as_string("res://data/json/maps.json"))
	_maps = _maps.get("maps", _maps)
	var pattern: RegEx = RegEx.create_from_string(SCENES)
	var words: PackedStringArray = OS.get_cmdline_user_args()
	var count: int = 0
	for folder: String in ["chapter4", "chapter5", "chapter6"]:
		for file: String in DirAccess.get_files_at("res://scenes/world/%s" % folder):
			var path: String = "res://scenes/world/%s/%s" % [folder, file]
			if pattern.search(file) == null or not (words.is_empty() or Array(words).any(func(word: String) -> bool: return word in path)):
				continue
			await _check(path)
			count += 1
	print("SELESAI, layar: %d, masalah: %d" % [count, _problems])
	get_tree().quit()


func _report(screen: String, text: String) -> void:
	_problems += 1
	print("%s: %s" % [screen, text])


func _check(path: String) -> void:
	var screen: Node3D = (load(path) as PackedScene).instantiate()
	# Menu tidak ikut diperiksa dan memakan sebagian besar waktu muatnya.
	for node: Node in screen.get_children():
		if node is CanvasLayer:
			node.free()
	add_child(screen)
	for i: int in 3:
		await get_tree().physics_frame
	var title: String = path.get_file().get_basename()
	var spawns: Dictionary = _maps[screen.get("map_id")]["spawns"]
	var open: Array[RID] = _find_open_bodies(screen)
	var starts: Array[Vector3] = []
	for spawn_id: String in spawns:
		var at: Vector3 = Vector3(spawns[spawn_id][0], 0, spawns[spawn_id][2])
		starts.append(at)
		var body: Node = _get_blocker(screen, at, open)
		if body != null:
			_report(title, "titik masuk %s terhalang %s" % [spawn_id, screen.get_path_to(body)])
	var blockers: Dictionary = {}
	var from: Array[Vector3] = starts.duplicate()
	if title not in SPLIT:
		from.resize(1)
	var seen: Dictionary = _flood(screen, from, open, blockers)
	for at: Vector3 in starts:
		if not _is_near(seen, at, CELL):
			_report(title, "titik masuk %s tidak tersambung" % at)
	for node: Node in screen.find_children("*", "Area3D", true, false):
		if screen.get_node("Player").is_ancestor_of(node) or node.name == "NearArea":
			continue
		if title in SPLIT or not (node is MapExit or node is Interactable or node is StoryTrigger):
			continue
		if node is StoryTrigger and (node as StoryTrigger).triggers_on_map_entered:
			continue
		var spot: Vector3 = (node as Node3D).global_position
		if not _is_touched(seen, node):
			_report(title, "tidak terjangkau: %s di %s" % [screen.get_path_to(node), spot])
	for node: Node in screen.find_children("*", "Node3D", true, false):
		if node is MapExit or node is DoorPortal3D:
			_check_target(title, node)
	var boxes: Array[AABB] = _get_visible_boxes(screen)
	var hidden: Dictionary = {}
	for cell: Vector2i in blockers:
		var at: Vector3 = Vector3(cell.x * CELL, 0, cell.y * CELL)
		var body: Node = blockers[cell]
		# Tokoh dan bos digambar sprite, bukan mesh.
		if screen.get_node("Boundary").is_ancestor_of(body) or screen.get_node("Actors").is_ancestor_of(body):
			continue
		if not _is_explained(at, boxes, _grounds):
			hidden[body] = at
	for body: Node in hidden:
		_report(title, "TAK TERLIHAT: %s di %s" % [screen.get_path_to(body), hidden[body]])
	# Dibuang sebelum layar berikutnya dimuat, karena semuanya berdiri di titik yang sama.
	screen.free()
	await get_tree().physics_frame


## Badan yang akan terbuka oleh teka-teki, tuas, atau cerita; NPC dan pemain juga tidak menghalangi.
func _find_open_bodies(screen: Node3D) -> Array[RID]:
	var result: Array[RID] = []
	for node: Node in screen.find_children("*", "CollisionObject3D", true, false):
		var holder: Node = node
		while holder != screen:
			var script: Script = holder.get_script()
			var file: String = script.resource_path.get_file() if script != null else ""
			if node is CharacterBody3D or file in ["FlagBarrier.gd", "FlagVisibility.gd", "TideGates.gd", "CounterweightLifts.gd", "WatchBells.gd"]:
				result.append((node as CollisionObject3D).get_rid())
				break
			holder = holder.get_parent()
	return result


func _get_blocker(screen: Node3D, at: Vector3, open: Array[RID]) -> Node:
	var query: PhysicsShapeQueryParameters3D = PhysicsShapeQueryParameters3D.new()
	query.shape = _shape
	query.transform.origin = at + Vector3.UP * 0.55
	query.exclude = open
	for hit: Dictionary in screen.get_world_3d().direct_space_state.intersect_shape(query, 1):
		return hit["collider"]
	return null


func _flood(screen: Node3D, starts: Array[Vector3], open: Array[RID], blockers: Dictionary) -> Dictionary:
	var seen: Dictionary = {}
	var queue: Array[Vector2i] = []
	for at: Vector3 in starts:
		queue.append(Vector2i(roundi(at.x / CELL), roundi(at.z / CELL)))
		seen[queue[-1]] = true
	while not queue.is_empty():
		var cell: Vector2i = queue.pop_back()
		for step: Vector2i in [Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN]:
			var next: Vector2i = cell + step
			if seen.has(next) or blockers.has(next):
				continue
			var body: Node = _get_blocker(screen, Vector3(next.x * CELL, 0, next.y * CELL), open)
			if body != null:
				blockers[next] = body
				continue
			seen[next] = true
			queue.append(next)
			if seen.size() > 30000:
				_report(screen.name, "pemain bisa keluar dari ruang")
				return seen
	return seen


func _is_near(seen: Dictionary, at: Vector3, distance: float) -> bool:
	var reach: int = ceili(distance / CELL)
	var center: Vector2i = Vector2i(roundi(at.x / CELL), roundi(at.z / CELL))
	for x: int in range(-reach, reach + 1):
		for z: int in range(-reach, reach + 1):
			var cell: Vector2i = center + Vector2i(x, z)
			if seen.has(cell) and Vector2(cell.x * CELL - at.x, cell.y * CELL - at.z).length() <= distance:
				return true
	return false


## Ada tempat berdiri yang menyentuh area pintu atau benda periksa itu.
func _is_touched(seen: Dictionary, area: Area3D) -> bool:
	for child: Node in area.get_children():
		var holder: CollisionShape3D = child as CollisionShape3D
		if holder == null or holder.shape == null:
			continue
		for cell: Vector2i in seen:
			var at: Vector3 = holder.global_transform.affine_inverse() * Vector3(cell.x * CELL, holder.global_position.y, cell.y * CELL)
			if holder.shape is BoxShape3D:
				var half: Vector3 = (holder.shape as BoxShape3D).size * 0.5
				if absf(at.x) < half.x + RADIUS and absf(at.z) < half.z + RADIUS:
					return true
			elif Vector2(at.x, at.z).length() < float(holder.shape.get("radius")) + RADIUS:
				return true
	return false


func _check_target(title: String, door: Node) -> void:
	var target: String = door.get("target_scene_path")
	if target.is_empty() or not ResourceLoader.exists(target):
		_report(title, "%s menuju scene yang tidak ada: %s" % [door.name, target])
		return
	var state: SceneState = (load(target) as PackedScene).get_state()
	for i: int in state.get_node_property_count(0):
		if state.get_node_property_name(0, i) == &"map_id":
			var map: Dictionary = _maps[state.get_node_property_value(0, i)]
			if not map["spawns"].has(door.get("spawn_id")):
				_report(title, "%s menuju %s tanpa titik %s" % [door.name, target.get_file(), door.get("spawn_id")])


## Kotak semua gambar yang lebih tinggi dari lutut, dan kotak tanahnya (`_grounds`).
func _get_visible_boxes(screen: Node3D) -> Array[AABB]:
	var result: Array[AABB] = []
	_grounds.clear()
	for node: Node in screen.find_children("*", "MeshInstance3D", true, false):
		var mesh: MeshInstance3D = node
		if mesh.mesh == null or not mesh.is_visible_in_tree():
			continue
		var box: AABB = mesh.global_transform * mesh.mesh.get_aabb()
		if mesh.name.begins_with("LandMain"):
			_grounds.append(box)
		elif box.end.y > 0.15:
			result.append(box)
	return result


func _is_explained(at: Vector3, boxes: Array[AABB], grounds: Array[AABB]) -> bool:
	# Cukup bila di sekitarnya ada benda, atau tanahnya memang berakhir di sana (air, lava, jurang).
	for box: AABB in boxes:
		if box.grow(0.55).has_point(Vector3(at.x, box.get_center().y, at.z)):
			return true
	for offset: Vector2 in [Vector2.ZERO, Vector2(0.5, 0), Vector2(-0.5, 0), Vector2(0, 0.5), Vector2(0, -0.5)]:
		var is_ground: bool = false
		for box: AABB in grounds:
			if at.x + offset.x > box.position.x and at.x + offset.x < box.end.x and at.z + offset.y > box.position.z and at.z + offset.y < box.end.z:
				is_ground = true
		if not is_ground:
			return true
	return false
