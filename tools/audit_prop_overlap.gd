extends SceneTree
## Mencari benda yang saling menembus dan pintu yang tertutup benda di semua peta.
##
##   godot --headless --path . -s tools/audit_prop_overlap.gd [-- kata]
##
##   godot --headless --path . -s tools/audit_prop_overlap.gd -- --footprints
##
## Pilihan kedua menulis ukuran tapak semua prop ke `tools/prop_footprints.json`, yang dibaca `tools/prop_spacing.py`;
## jalankan lagi setelah menambah prop atau mengubah ukurannya.
## `kata` membatasi ke scene yang path-nya memuat kata itu (boleh beberapa). Yang dibandingkan adalah tapak benda (bagian mesh di bawah
## `BODY_HEIGHT`) dari semua prop di `scenes/world/props/`. Benda di atas meja tidak dihitung, karena tingginya berbeda.
## Benda yang tampil bergantian menurut flag tetap dilaporkan; tandanya `flag`.

const FOLDERS: Array[String] = ["res://scenes/world", "res://scenes/castle"]
const PROP_FOLDER: String = "res://scenes/world/props/"
const FOOTPRINT_FILE: String = "res://tools/prop_footprints.json"
const DOOR_SCENE: String = "DoorPortal3D.tscn"
const BODY_HEIGHT: float = 1.5
## Benda datar (karpet, retakan) boleh ditindih.
const FLAT_HEIGHT: float = 0.08
const HEIGHT_MARGIN: float = 0.06
const MINIMUM_SHARE: float = 0.06
## Daerah di depan pintu yang harus kosong: setengah lebar, dari belakang sampai depan titik pintunya.
const DOOR_HALF_WIDTH: float = 0.55
const DOOR_BACK: float = 0.3
const DOOR_FRONT: float = 1.0
const DOOR_MINIMUM_AREA: float = 0.05
## Bangunan dan bingkai tempat pintu itu sendiri berada.
const DOOR_FRAME_AREA: float = 4.0

var _total: int = 0


## Tapak satu mesh, supaya benda berbentuk L atau berakar tidak dianggap mengisi seluruh selubungnya.
class Part:
	var hull: PackedVector2Array = PackedVector2Array()
	var low: float = INF
	var high: float = -INF


class Thing:
	var name: String = ""
	var prop: String = ""
	var position: Vector3 = Vector3.ZERO
	var hull: PackedVector2Array = PackedVector2Array()
	var low: float = INF
	var high: float = -INF
	var area: float = 0.0
	var parts: Array[Part] = []
	var is_flagged: bool = false


func _init() -> void:
	var filters: PackedStringArray = OS.get_cmdline_user_args()
	if filters.has("--footprints"):
		_write_footprints()
		quit()
		return
	for folder: String in FOLDERS:
		_scan(folder, filters)
	print("JUMLAH %d" % _total)
	quit()


func _scan(folder: String, filters: PackedStringArray) -> void:
	if folder + "/" == PROP_FOLDER:
		return
	for child: String in DirAccess.get_directories_at(folder):
		_scan(folder.path_join(child), filters)
	for file: String in DirAccess.get_files_at(folder):
		var path: String = folder.path_join(file)
		if file.ends_with(".tscn") and (filters.is_empty() or _matches(path, filters)):
			_check(path)


func _matches(path: String, filters: PackedStringArray) -> bool:
	for word: String in filters:
		if path.contains(word):
			return true
	return false


## Persegi tapak tiap prop di titik nolnya: [x awal, x akhir, z awal, z akhir].
func _write_footprints() -> void:
	var table: Dictionary[String, Array] = {}
	for file: String in DirAccess.get_files_at(PROP_FOLDER):
		var scene: PackedScene = load(PROP_FOLDER + file) as PackedScene if file.ends_with(".tscn") else null
		if scene == null:
			continue
		var node: Node = scene.instantiate()
		var thing: Thing = _measure(node, Transform3D.IDENTITY)
		node.free()
		if thing == null:
			continue
		var box: Rect2 = Rect2(thing.hull[0], Vector2.ZERO)
		for point: Vector2 in thing.hull:
			box = box.expand(point)
		table[file.trim_suffix(".tscn")] = [
			snappedf(box.position.x, 0.01), snappedf(box.end.x, 0.01), snappedf(box.position.y, 0.01), snappedf(box.end.y, 0.01)]
	var output: FileAccess = FileAccess.open(FOOTPRINT_FILE, FileAccess.WRITE)
	output.store_string(JSON.stringify(table, "", true) + "\n")
	print("TULIS %s (%d prop)" % [FOOTPRINT_FILE, table.size()])


func _check(path: String) -> void:
	var scene: PackedScene = load(path) as PackedScene
	var root_node: Node = scene.instantiate() if scene != null else null
	if root_node == null:
		return
	var things: Array[Thing] = []
	var doors: Array[Node3D] = []
	var door_places: Array[Vector3] = []
	_collect(root_node, root_node, Transform3D.IDENTITY, false, things, doors, door_places)
	var label: String = path.trim_prefix("res://scenes/").trim_suffix(".tscn")
	for i: int in things.size():
		for j: int in range(i + 1, things.size()):
			_compare(label, things[i], things[j])
	for i: int in doors.size():
		_check_door(label, doors[i].name, door_places[i], things)
	root_node.free()


func _collect(
		root_node: Node, node: Node, parent: Transform3D, is_flagged: bool, things: Array[Thing],
		doors: Array[Node3D], door_places: Array[Vector3]) -> void:
	var place: Transform3D = parent
	if node is Node3D and node != root_node:
		place = parent * (node as Node3D).transform
	var script: Script = node.get_script() as Script
	var flagged: bool = is_flagged or (script != null and script.resource_path.get_file().begins_with("Flag"))
	if node.scene_file_path.get_file() == DOOR_SCENE:
		doors.append(node as Node3D)
		door_places.append(place.origin)
	elif node.scene_file_path.begins_with(PROP_FOLDER):
		var thing: Thing = _measure(node, place)
		if thing != null:
			thing.is_flagged = flagged
			things.append(thing)
		return
	for child: Node in node.get_children():
		_collect(root_node, child, place, flagged, things, doors, door_places)


func _measure(node: Node, place: Transform3D) -> Thing:
	var thing: Thing = Thing.new()
	var points: PackedVector2Array = PackedVector2Array()
	_add_points(node, place, place.origin.y, thing, points)
	if points.size() < 3 or thing.high - thing.low < FLAT_HEIGHT:
		return null
	thing.name = node.name
	thing.prop = node.scene_file_path.get_file().trim_suffix(".tscn")
	thing.position = place.origin
	thing.hull = Geometry2D.convex_hull(points)
	thing.area = _get_area(thing.hull)
	return thing if thing.area > 0.001 else null


func _add_points(node: Node, place: Transform3D, ground: float, thing: Thing, points: PackedVector2Array) -> void:
	var mesh_node: MeshInstance3D = node as MeshInstance3D
	if mesh_node != null and mesh_node.mesh != null and mesh_node.visible:
		var part: Part = Part.new()
		var own: PackedVector2Array = PackedVector2Array()
		for vertex: Vector3 in mesh_node.mesh.get_faces():
			var point: Vector3 = place * vertex
			if point.y > ground + BODY_HEIGHT:
				continue
			thing.low = minf(thing.low, point.y)
			thing.high = maxf(thing.high, point.y)
			part.low = minf(part.low, point.y)
			part.high = maxf(part.high, point.y)
			own.append(Vector2(point.x, point.z))
		if own.size() >= 3:
			part.hull = Geometry2D.convex_hull(own)
			thing.parts.append(part)
			points.append_array(part.hull)
	for child: Node in node.get_children():
		var child_place: Transform3D = place * (child as Node3D).transform if child is Node3D else place
		_add_points(child, child_place, ground, thing, points)


func _compare(label: String, a: Thing, b: Thing) -> void:
	if a.high < b.low + HEIGHT_MARGIN or b.high < a.low + HEIGHT_MARGIN:
		return
	if Geometry2D.intersect_polygons(a.hull, b.hull).is_empty():
		return
	var shared: float = 0.0
	for first: Part in a.parts:
		for second: Part in b.parts:
			if first.high >= second.low + HEIGHT_MARGIN and second.high >= first.low + HEIGHT_MARGIN:
				shared = maxf(shared, _get_shared_area(first.hull, second.hull))
	var share: float = shared / minf(a.area, b.area)
	if share < MINIMUM_SHARE:
		return
	_total += 1
	print("TEMBUS %s | %s (%s) %s | %s (%s) %s | %d%%%s" % [
		label, a.name, a.prop, _write(a.position), b.name, b.prop, _write(b.position), roundi(share * 100.0),
		" flag" if a.is_flagged or b.is_flagged else ""])


func _check_door(label: String, door: String, place: Vector3, things: Array[Thing]) -> void:
	var front: PackedVector2Array = PackedVector2Array([
		Vector2(place.x - DOOR_HALF_WIDTH, place.z - DOOR_BACK), Vector2(place.x + DOOR_HALF_WIDTH, place.z - DOOR_BACK),
		Vector2(place.x + DOOR_HALF_WIDTH, place.z + DOOR_FRONT), Vector2(place.x - DOOR_HALF_WIDTH, place.z + DOOR_FRONT)])
	for thing: Thing in things:
		if thing.area > DOOR_FRAME_AREA or thing.low > place.y + BODY_HEIGHT or thing.high < place.y + FLAT_HEIGHT:
			continue
		if _get_shared_area(front, thing.hull) < DOOR_MINIMUM_AREA:
			continue
		_total += 1
		print("PINTU %s | %s %s | %s (%s) %s%s" % [
			label, door, _write(place), thing.name, thing.prop, _write(thing.position), " flag" if thing.is_flagged else ""])


func _get_shared_area(a: PackedVector2Array, b: PackedVector2Array) -> float:
	var total: float = 0.0
	for part: PackedVector2Array in Geometry2D.intersect_polygons(a, b):
		total += _get_area(part)
	return total


func _get_area(polygon: PackedVector2Array) -> float:
	var sum: float = 0.0
	for i: int in polygon.size():
		sum += polygon[i].cross(polygon[(i + 1) % polygon.size()])
	return absf(sum) * 0.5


func _write(place: Vector3) -> String:
	return "%.1f,%.1f" % [place.x, place.z]
