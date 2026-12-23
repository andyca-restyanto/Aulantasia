class_name WarGrid
extends Node3D
## Papan War Battle: medan tiap petak dari `map` di `war_battles.json`, benda di atasnya, sorotan
## petak, dan pencarian jalan. Petak (0, 0) ada di kiri atas; `y` bertambah ke arah kamera.

const CELL_SIZE: float = 1.6
const DIRECTIONS: Array[Vector2i] = [Vector2i.UP, Vector2i.RIGHT, Vector2i.DOWN, Vector2i.LEFT]
const FIRE_SYMBOL: String = "*"
const BLOCKED: int = 1 << 20
## Pohon di papan lebih kecil daripada di peta supaya tidak menutupi pasukan di belakangnya.
const TREE_SCALE: float = 0.62
const TILE_HEIGHT: float = 0.03
## Baris dari sini ke bawah memakai benda rendah supaya pasukan di belakangnya tidak tertutup.
const LOW_PROP_ROW: int = 5

@export var grid_color: Color = Color(1.0, 0.95, 0.8, 0.06)
@export var tall_props: Array[PackedScene] = []
@export var low_props: Array[PackedScene] = []
@export var bush_scene: PackedScene
@export var house_scene: PackedScene
@export var fire_scene: PackedScene
@export var road_material: Material
@export var tile_material: StandardMaterial3D

var size: Vector2i = Vector2i.ZERO

var _cells: Dictionary[Vector2i, String] = {}
## Semak atau gandum yang berdiri di petak, agar bisa dihapus saat terbakar.
var _bushes: Dictionary[Vector2i, Node3D] = {}
var _highlights: Array[MeshInstance3D] = []
var _tile_mesh: PlaneMesh
var _tile_materials: Dictionary[Color, StandardMaterial3D] = {}


func build(rows: Array) -> void:
	_tile_mesh = PlaneMesh.new()
	_tile_mesh.size = Vector2.ONE * CELL_SIZE * 0.94
	size = Vector2i((rows[0] as String).length(), rows.size())
	for y: int in size.y:
		var row: String = rows[y]
		for x: int in size.x:
			var cell: Vector2i = Vector2i(x, y)
			_cells[cell] = row[x]
			_add_props(cell, row[x])
			# Medan tanpa benda (air, arungan, dermaga) diberi warna lewat `tile_color` di `terrain`.
			var terrain: Dictionary = get_terrain(cell)
			if terrain.has("tile_color"):
				add_child(_create_tile(
					cell, DataManager.read_color(terrain, "tile_color", grid_color), TILE_HEIGHT * 0.4))
			if is_walkable(cell):
				add_child(_create_tile(cell, grid_color, TILE_HEIGHT * 0.6))


func get_world(cell: Vector2i) -> Vector3:
	return Vector3(
		(cell.x - (size.x - 1) * 0.5) * CELL_SIZE, 0.0, (cell.y - (size.y - 1) * 0.5) * CELL_SIZE)


func get_cell(point: Vector3) -> Vector2i:
	return Vector2i(
		roundi(point.x / CELL_SIZE + (size.x - 1) * 0.5),
		roundi(point.z / CELL_SIZE + (size.y - 1) * 0.5))


func is_inside(cell: Vector2i) -> bool:
	return _cells.has(cell)


func get_terrain(cell: Vector2i) -> Dictionary:
	return WarRules.get_terrain(_cells[cell])


## 0 = tidak bisa dilewati.
func get_move_cost(cell: Vector2i) -> int:
	return DataManager.read_int(get_terrain(cell), "move_cost", 0) if is_inside(cell) else 0


func is_walkable(cell: Vector2i) -> bool:
	return get_move_cost(cell) > 0


func get_defense(cell: Vector2i) -> float:
	return DataManager.read_float(get_terrain(cell), "defense", 0.0)


func get_burn(cell: Vector2i) -> int:
	return DataManager.read_int(get_terrain(cell), "burn", 0)


func is_goal(cell: Vector2i) -> bool:
	return is_inside(cell) and get_terrain(cell).has("is_goal")


func get_goals() -> Array[Vector2i]:
	return _cells.keys().filter(is_goal)


func ignite(cell: Vector2i) -> void:
	if not is_walkable(cell) or is_goal(cell) or _cells[cell] == FIRE_SYMBOL:
		return
	_cells[cell] = FIRE_SYMBOL
	if _bushes.has(cell):
		_bushes[cell].queue_free()
		_bushes.erase(cell)
	_add_props(cell, FIRE_SYMBOL)


## Ongkos jalan termurah dari `start` ke setiap petak dalam `limit` langkah. Petak di `blocked`
## tidak bisa dilewati; `came_from` (bila diberikan) diisi petak sebelumnya.
func get_costs(
		start: Array[Vector2i], limit: int, blocked: Array[Vector2i],
		came_from: Dictionary[Vector2i, Vector2i] = {}) -> Dictionary[Vector2i, int]:
	var costs: Dictionary[Vector2i, int] = {}
	var open: Array[Vector2i] = []
	for cell: Vector2i in start:
		costs[cell] = 0
		open.append(cell)
	while not open.is_empty():
		var current: Vector2i = open[0]
		for cell: Vector2i in open:
			if costs[cell] < costs[current]:
				current = cell
		open.erase(current)
		for direction: Vector2i in DIRECTIONS:
			var next: Vector2i = current + direction
			if not is_walkable(next) or blocked.has(next):
				continue
			var cost: int = costs[current] + get_move_cost(next)
			if cost <= limit and cost < costs.get(next, BLOCKED):
				costs[next] = cost
				came_from[next] = current
				if not open.has(next):
					open.append(next)
	return costs


## Titik-titik dunia dari petak asal (tidak termasuk) sampai `target`.
func get_path_points(
		came_from: Dictionary[Vector2i, Vector2i], start: Vector2i,
		target: Vector2i) -> Array[Vector3]:
	var points: Array[Vector3] = []
	var cell: Vector2i = target
	while cell != start and came_from.has(cell):
		points.push_front(get_world(cell))
		cell = came_from[cell]
	return points


# --- Tampilan ---

func show_highlights(cells: Array[Vector2i], color: Color) -> void:
	for cell: Vector2i in cells:
		var tile: MeshInstance3D = _create_tile(cell, color, TILE_HEIGHT)
		add_child(tile)
		_highlights.append(tile)


## Sorotan yang tetap terlihat sepanjang pertempuran.
func add_markers(cells: Array[Vector2i], color: Color) -> void:
	for cell: Vector2i in cells:
		add_child(_create_tile(cell, color, TILE_HEIGHT * 0.8))


func clear_highlights() -> void:
	for tile: MeshInstance3D in _highlights:
		tile.queue_free()
	_highlights.clear()


func _create_tile(cell: Vector2i, color: Color, height: float) -> MeshInstance3D:
	if not _tile_materials.has(color):
		var material: StandardMaterial3D = tile_material.duplicate()
		material.albedo_color = color
		_tile_materials[color] = material
	var tile: MeshInstance3D = MeshInstance3D.new()
	tile.mesh = _tile_mesh
	tile.material_override = _tile_materials[color]
	tile.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	tile.position = get_world(cell) + Vector3.UP * height
	return tile


func _add_props(cell: Vector2i, symbol: String) -> void:
	# Pilihan benda tetap sama tiap kali medan ini dimuat.
	var variant: int = absi(hash(cell))
	match symbol:
		"#":
			var props: Array[PackedScene] = low_props if cell.y >= LOW_PROP_ROW else tall_props
			_add_prop(props[variant % props.size()], cell, TREE_SCALE, float(variant % 360))
		"h":
			_add_prop(house_scene, cell, 0.45, 0.0)
		"f":
			_bushes[cell] = _add_prop(bush_scene, cell, 0.75, float(variant % 360))
		FIRE_SYMBOL:
			_add_prop(fire_scene, cell, 0.55, 0.0)
		"=":
			var road: MeshInstance3D = MeshInstance3D.new()
			var mesh: PlaneMesh = PlaneMesh.new()
			mesh.size = Vector2.ONE * CELL_SIZE
			road.mesh = mesh
			road.material_override = road_material
			road.position = get_world(cell) + Vector3.UP * 0.008
			add_child(road)
		_:
			# Medan dengan benda sendiri (mis. gandum) menyebutnya di `prop_scene` pada `terrain`.
			var terrain: Dictionary = WarRules.get_terrain(symbol)
			if terrain.has("prop_scene"):
				_bushes[cell] = _add_prop(
					load(DataManager.read_string(terrain, "prop_scene", "")) as PackedScene, cell, 1.0, 0.0)


func _add_prop(scene: PackedScene, cell: Vector2i, prop_scale: float, yaw: float) -> Node3D:
	var prop: Node3D = scene.instantiate()
	prop.position = get_world(cell)
	prop.rotation_degrees.y = yaw
	prop.scale = Vector3.ONE * prop_scale
	add_child(prop)
	return prop
