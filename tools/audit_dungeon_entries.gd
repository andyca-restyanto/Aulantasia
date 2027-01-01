extends Node
## Memeriksa pintu masuk dungeon di World Map dan layar pertamanya.
##   godot --headless --path . res://tools/audit_dungeon_entries.tscn
## Untuk tiap lokasi dungeon: portalnya ada, titik kembalinya di luar portal dan bebas tabrakan, jalan ke kotanya
## bisa dilalui, lalu titik masuk layar satu bebas, berjarak dari pintunya, dan pintu itu kembali ke lokasi yang sama.
## Tidak menulis simpanan.

const WORLDS: Dictionary = {
	"southern_map": "res://scenes/world/chapter5/SouthernMap.tscn",
	"world_map": "res://scenes/world/WorldMap.tscn",
}
const RADIUS: float = 0.25

var _problems: int = 0


func _ready() -> void:
	GameState.set_flag("ch6_started", true)
	var maps: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://data/json/maps.json"))
	maps = maps.get("maps", maps)
	for map_id: String in WORLDS:
		var world: Node3D = (load(WORLDS[map_id]) as PackedScene).instantiate()
		add_child(world)
		await _settle()
		for location_id: String in maps[map_id]["locations"]:
			var scene_path: String = maps[map_id]["locations"][location_id]["destinations"][0]["scene_path"]
			if not (scene_path.ends_with("1.tscn")):
				continue
			_check_portal(world, location_id, maps[map_id])
			await _check_first_screen(scene_path, location_id, maps)
		world.queue_free()
		await _settle()
	print("SELESAI, masalah: %d" % _problems)
	get_tree().quit()


func _settle() -> void:
	for i: int in 4:
		await get_tree().physics_frame


func _report(text: String) -> void:
	_problems += 1
	print("MASALAH ", text)


func _point(list: Array) -> Vector3:
	return Vector3(list[0], list[1], list[2])


func _blocked(world: Node3D, at: Vector3) -> String:
	var shape: CapsuleShape3D = CapsuleShape3D.new()
	shape.radius = RADIUS
	shape.height = 0.8
	var query: PhysicsShapeQueryParameters3D = PhysicsShapeQueryParameters3D.new()
	query.shape = shape
	query.transform.origin = at + Vector3.UP * 0.55
	for hit: Dictionary in world.get_world_3d().direct_space_state.intersect_shape(query):
		if not hit["collider"] is CharacterBody3D:
			return str(hit["collider"].get_path())
	return ""


func _check_portal(world: Node3D, location_id: String, data: Dictionary) -> void:
	var portal: LocationPortal3D = null
	for node: Node in world.find_children("*", "LocationPortal3D", true, false):
		if (node as LocationPortal3D).location_id == location_id:
			portal = node
	if portal == null:
		_report("%s tidak punya portal" % location_id)
		return
	var spawn: Vector3 = _point(data["spawns"][location_id])
	var gap: float = spawn.distance_to(portal.global_position)
	if gap < 1.2 or not spawn.is_equal_approx(portal.global_position + portal.return_offset):
		_report("%s: titik kembali %s, portal %s, offset %s" % [location_id, spawn, portal.global_position, portal.return_offset])
	for path: Dictionary in data["random_encounters"]["safe_paths"]:
		var points: Array = path["points"]
		var end: Vector2 = Vector2(points[-1][0], points[-1][1])
		if end.distance_to(Vector2(portal.global_position.x, portal.global_position.z)) > 0.1:
			continue
		for i: int in points.size() - 1:
			var from: Vector3 = Vector3(points[i][0], 0, points[i][1])
			var to: Vector3 = Vector3(points[i + 1][0], 0, points[i + 1][1])
			for step: int in 20:
				var at: Vector3 = from.lerp(to, step / 20.0)
				if at.distance_to(portal.global_position) < 0.7:
					break
				var body: String = _blocked(world, at)
				if not body.is_empty():
					_report("%s: jalan di %s terhalang %s" % [location_id, at, body])
	print("PORTAL %s jarak kembali %.2f" % [location_id, gap])


func _check_first_screen(scene_path: String, location_id: String, maps: Dictionary) -> void:
	var screen: Node3D = (load(scene_path) as PackedScene).instantiate()
	screen.position = Vector3(0, 500, 0)
	add_child(screen)
	await _settle()
	var back: MapExit = null
	for node: Node in screen.find_children("*", "MapExit", true, false):
		if (node as MapExit).spawn_id == location_id:
			back = node
	if back == null:
		_report("%s: %s tidak punya pintu kembali" % [location_id, scene_path])
	else:
		var map_id: String = screen.get("map_id")
		var spawn: Vector3 = _point(maps[map_id]["spawns"]["from_south"]) + screen.position
		if back.global_position.z <= spawn.z + 1.5:
			_report("%s: pintu tidak di bawah titik masuk" % location_id)
		for step: int in 12:
			var at: Vector3 = spawn.lerp(back.global_position, step / 12.0)
			at.y = spawn.y
			var body: String = _blocked(screen, at)
			if not body.is_empty():
				_report("%s: lorong masuk di %s terhalang %s" % [location_id, at, body])
		print("LAYAR %s masuk %s, pintu %s" % [map_id, spawn, back.global_position])
	screen.queue_free()
	await _settle()
