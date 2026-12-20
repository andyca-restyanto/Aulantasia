extends "res://tools/build_sea_cavern.gd"
## Membentuk lereng bersalju, jurang, jembatan, dan pinus Pegunungan Northwatch ke
## `assets/meshes/northwatch_pass_{n}.scn`, dipakai NorthwatchPass{n}.tscn.
##
##     godot --headless --path . -s tools/build_northwatch_pass.gd
##
## Bentuknya dari `northwatch_pass_layout.json`, dengan kunci yang sama seperti Gua Pesisir. `beyond`
## adalah lanjutan jalan yang hanya terlihat di balik pintu keluar dan tidak bisa diinjak.

const PASS_LAYOUT: String = "res://tools/northwatch_pass_layout.json"
const PINE: PackedScene = preload("res://scenes/world/props/Pine.tscn")
const PEAK_HEIGHT: float = 5.6
const BEYOND_RADIUS: float = 2.4
## Lereng yang naik kurang dari ini tiap unit tertutup salju, sisanya batu.
const SNOW_SLOPE: float = 1.0
## Kemiringannya diukur selebar ini, supaya batas salju tidak berupa serpihan.
const SLOPE_REACH: float = CELL * 2.0
const FOOT_REACH: float = 1.6
const PINE_TRIES: int = 900
const PINE_SPACING: float = 1.9
## Pinus setinggi ini tidak boleh berdiri di depan jalan.
const PINE_CLEAR_BEHIND: float = 6.5

var _beyond: Array[Array] = []
## Tinggi per titik grid, karena menghitungnya lambat.
var _grid_heights: Dictionary[Vector2i, float] = {}


func _initialize() -> void:
	_output = "res://assets/meshes/northwatch_pass_%s.scn"
	_root_name = "NorthwatchPass%s"
	_from = Vector2(-34.0, -35.0)
	_to = Vector2(34.0, 30.0)
	_rock_reach = INF
	for material_name: String in ["wood", "planks"]:
		_materials[material_name] = load("res://assets/textures/mat_%s.tres" % material_name)
	for material_name: String in ["snow", "rock"]:
		var material: StandardMaterial3D = (
			load("res://assets/textures/mat_%s.tres" % material_name) as StandardMaterial3D).duplicate()
		material.vertex_color_use_as_albedo = true
		_materials[material_name] = material
	var layout: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(PASS_LAYOUT))
	for area_id: String in layout:
		_build(area_id, layout[area_id])
	quit()


func _read_layout() -> void:
	super()
	_beyond.clear()
	_grid_heights.clear()
	for line: Array in _area.get("beyond", []):
		var points: PackedVector2Array = _to_points(line)
		for index: int in points.size() - 1:
			_beyond.append([points[index], points[index + 1], BEYOND_RADIUS])


## Tanah yang tampak rata, termasuk lanjutan jalan di balik pintu keluar.
func _get_flat_distance(point: Vector2) -> float:
	return minf(_get_land_distance(point), _get_distance(point, _beyond))


func _get_height(point: Vector2) -> float:
	var land: float = _get_flat_distance(point)
	if _is_in_chasm(point) or land <= 0.0 or _get_distance(point, _bridges) < CELL:
		return super(point) if _get_distance(point, _beyond) > 0.0 else 0.0
	var rough: float = _noise.get_noise_2d(point.x * 3.0, point.y * 3.0)
	var height: float = (
		PEAK_HEIGHT + _noise.get_noise_2d(point.x * 0.4, point.y * 0.4) * 4.0 + rough * 0.35
		+ clampf(land - 4.0, 0.0, 8.0) * 0.3)
	var behind: float = 0.0
	while behind < 12.0:
		var view_point: Vector2 = point - Vector2(0.0, behind)
		if (
				_get_flat_distance(view_point) < 0.0 or _get_walk_distance(view_point) < 0.0
				or _is_in_chasm(view_point)):
			height = minf(height, behind * FRONT_SLOPE * 0.85 + 0.25 + absf(rough) * 0.3)
			break
		behind += CELL * 0.5
	return maxf(0.1, minf(height, land * (ROCK_STEEPNESS * 0.8 + rough * 1.5) + 0.12))


func _get_rock_color(point: Vector3) -> Color:
	var ground: Vector2 = Vector2(point.x, point.z)
	var distance: float = _get_flat_distance(ground)
	var shade: float = 0.95 + _noise.get_noise_2d(point.x * 2.0, point.z * 2.0) * 0.16
	if point.y < -0.1:
		return Color(0.72, 0.82, 1.0) * lerpf(shade, 0.35, clampf(-point.y / 8.0, 0.0, 1.0))
	if distance < 0.05:
		# Salju terinjak di tengah jalan, gelap di kaki lereng.
		var trail: float = smoothstep(-0.7, -1.7, distance + shade - 0.95)
		var trodden: Color = Color(0.99, 1.0, 1.04).lerp(Color(0.66, 0.58, 0.52), trail * 0.8)
		return trodden * shade * lerpf(1.0, 0.8, smoothstep(-0.7, 0.0, distance))
	return Color(0.95, 0.98, 1.05) * shade


func _get_rock_material(center: Vector3) -> String:
	var ground: Vector2 = Vector2(center.x, center.z)
	var distance: float = _get_flat_distance(ground)
	if distance < FOOT_REACH and center.y > -0.1:
		# Di kaki tebing kemiringan rata-rata tercampur tanah datar, jadi dipakai tingginya.
		return "rock" if center.y > maxf(0.2, distance * SNOW_SLOPE) else "snow"
	return "snow" if _get_slope(ground) < SNOW_SLOPE else "rock"


func _get_slope(point: Vector2) -> float:
	var cell: Vector2i = Vector2i((point / CELL).round())
	var reach: int = roundi(SLOPE_REACH / CELL)
	return Vector2(
		_get_grid_height(cell + Vector2i(reach, 0)) - _get_grid_height(cell - Vector2i(reach, 0)),
		_get_grid_height(cell + Vector2i(0, reach)) - _get_grid_height(cell - Vector2i(0, reach))
	).length() / (SLOPE_REACH * 2.0)


func _get_grid_height(cell: Vector2i) -> float:
	if not _grid_heights.has(cell):
		_grid_heights[cell] = _get_height(Vector2(cell) * CELL)
	return _grid_heights[cell]


func _build_mouths() -> void:
	pass


func _save(area_id: String) -> void:
	super(area_id)
	var path: String = _output % area_id
	var root: Node = (ResourceLoader.load(
		path, "", ResourceLoader.CACHE_MODE_IGNORE) as PackedScene).instantiate()
	_add_pines(root)
	var scene: PackedScene = PackedScene.new()
	scene.pack(root)
	ResourceSaver.save(scene, path, ResourceSaver.FLAG_COMPRESS)
	root.free()


func _add_pines(root: Node) -> void:
	var random: RandomNumberGenerator = RandomNumberGenerator.new()
	random.seed = int(_area["seed"])
	var places: Array[Transform3D] = []
	for attempt: int in PINE_TRIES:
		var spot: Vector2 = Vector2(
			random.randf_range(_from.x + 1.0, _to.x - 1.0), random.randf_range(_from.y + 1.0, _to.y - 1.0))
		if not _can_hold_pine(spot, places):
			continue
		places.append(Transform3D(
			Basis(Vector3.UP, random.randf_range(0.0, TAU)).scaled(
				Vector3.ONE * random.randf_range(0.75, 1.15)),
			Vector3(spot.x, _get_height(spot) - 0.2, spot.y)))
	var source: Node = PINE.instantiate()
	for part: Node in source.find_children("*", "MeshInstance3D", true, false):
		var model: MeshInstance3D = part as MeshInstance3D
		var multimesh: MultiMesh = MultiMesh.new()
		multimesh.transform_format = MultiMesh.TRANSFORM_3D
		multimesh.mesh = model.mesh
		multimesh.instance_count = places.size()
		for index: int in places.size():
			multimesh.set_instance_transform(index, places[index] * model.transform)
		var instance: MultiMeshInstance3D = MultiMeshInstance3D.new()
		instance.name = "Pines%s" % model.name
		instance.multimesh = multimesh
		instance.material_override = model.material_override
		instance.cast_shadow = model.cast_shadow
		root.add_child(instance, true)
		instance.owner = root
	source.free()


func _can_hold_pine(spot: Vector2, places: Array[Transform3D]) -> bool:
	if _get_flat_distance(spot) < 1.3 or _get_walk_distance(spot) < 1.3 or _is_in_chasm(spot):
		return false
	if _get_slope(spot) > SNOW_SLOPE:
		return false
	var behind: float = 0.0
	while behind < PINE_CLEAR_BEHIND:
		if _get_walk_distance(spot - Vector2(0.0, behind)) < 0.3:
			return false
		behind += CELL
	for place: Transform3D in places:
		if Vector2(place.origin.x, place.origin.z).distance_to(spot) < PINE_SPACING:
			return false
	return true
