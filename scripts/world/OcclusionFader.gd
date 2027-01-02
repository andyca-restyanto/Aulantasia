class_name OcclusionFader
extends Node
## Membuat bangunan, pohon, dan benda besar lain tembus pandang selama menutupi pemain dari kamera.
##
## Memeriksa isi node `Props` di peta. Tiap bagian benda diuji dengan kotak batasnya sendiri, jadi
## atap miring pun terdeteksi tepat. Bayangan bendanya tetap ada.
##
## Bagian atas bangunan hilang seluruhnya, karena sisa yang tipis tampak seperti kabut atau hantu. Pondasinya
## tetap padat, supaya terlihat di mana badan bangunan yang masih menghalangi jalan. Benda tanpa pondasi
## (tenda, batu besar) tetap terlihat separuh di bagian yang menapak tanah.
##
## Bangunan tidak pernah memudar selama pemain berdiri di depan dindingnya, walau ia menempel di pintu atau tiangnya.
##
## `GeometryInstance3D.transparency` hanya berlaku di Forward+. Di renderer Compatibility (Web)
## materialnya diganti sementara dengan salinan yang tembus pandang (`AlphaMesh`).

const PROPS_NODE: NodePath = ^"Props"
const COMPATIBILITY_METHOD: String = "gl_compatibility"
## Titik pada badan pemain (unit dari tanah) yang diperiksa: kaki, dada, dan kepala.
const BODY_HEIGHTS: Array[float] = [0.15, 0.5, 0.85]
## Banyaknya titik yang harus tertutup agar bendanya memudar.
const HIDDEN_POINTS_NEEDED: int = 2
## Benda yang lebih pendek atau lebih ramping dari ini (pagar, tiang lampu) dibiarkan.
const MINIMUM_HEIGHT: float = 1.2
const MINIMUM_WIDTH: float = 1.0
## Metadata pada mesh yang terlalu ramping untuk menutupi pemain (batang palem, karang). Bendanya memudar
## paling banyak `SLIM_TRANSPARENCY`, supaya pohonnya tidak tampak hilang.
const SLIM_META: StringName = &"is_slim"
const SLIM_TRANSPARENCY: float = 0.45
## Bagian yang menyala (jendela, jamur, kristal) hilang sepenuhnya di titik ini, karena cahayanya masih tampak
## melayang sendirian saat bangunannya sudah hampir tidak terlihat.
const GLOW_HIDE_POINT: float = 0.6
## Bagian yang puncaknya serendah ini dianggap pondasi bila menutupi cukup banyak tapak bendanya.
const BASE_HEIGHT: float = 0.7
const BASE_COVERAGE: float = 0.4
## Bangunan tanpa pondasi dibuatkan alas setinggi ini dari bagian dindingnya.
const WALLS_NODE: NodePath = ^"Walls"
const PLINTH_HEIGHT: float = 0.35
## Nama mesh badan bangunan; sisi depannya menentukan apakah pemain berdiri di depan bangunan itu.
const FACADE_NAMES: Array[StringName] = [&"Walls", &"Body"]
## Benda tanpa dinding (pohon, menara kayu) menyisakan batang dan kaki yang menapak tanah dan seramping ini.
const POST_WIDTH: float = 0.85
## Batas pudar bagian yang menapak tanah pada benda yang tidak punya sisa padat.
const GROUND_TRANSPARENCY: float = 0.65

@export var target: Node3D
## Benda di antara kamera dan pemain yang lebih dekat dari ini ke kamera ikut memudar, walau tidak
## menutupi pemainnya. Untuk kamera rendah yang lewat di samping bangunan; 0 = tidak dipakai.
@export_range(0.0, 6.0, 0.1, "suffix:m") var near_clearance: float = 0.0
@export_range(0.05, 2.0, 0.05, "suffix:s") var fade_seconds: float = 0.25

var _props: Array[FadingProp] = []


func _ready() -> void:
	var container: Node = get_parent().get_node_or_null(PROPS_NODE)
	if container == null:
		return
	for child: Node in container.get_children():
		var prop: FadingProp = FadingProp.new(child)
		var size: Vector3 = prop.bounds.size
		if size.y >= MINIMUM_HEIGHT and minf(size.x, size.z) >= MINIMUM_WIDTH:
			_props.append(prop)


func _physics_process(delta: float) -> void:
	var camera: Camera3D = get_viewport().get_camera_3d()
	if camera == null or target == null:
		return
	var eye: Vector3 = camera.global_position
	var step: float = delta / fade_seconds
	for prop: FadingProp in _props:
		var goal: float = 0.0
		if _crowds_camera(prop, eye):
			# Sisa tipisnya tampak seperti kabut atau hantu bila sedekat ini, jadi dihilangkan seluruhnya.
			goal = prop.fade_limit
			prop.set_ground_limit(1.0)
		elif _hides_target(prop, eye):
			goal = prop.fade_limit
			prop.set_ground_limit(GROUND_TRANSPARENCY)
		if not is_equal_approx(prop.transparency, goal):
			prop.set_transparency(move_toward(prop.transparency, goal, step))


func _hides_target(prop: FadingProp, eye: Vector3) -> bool:
	if target.global_position.z >= prop.front_z:
		return false
	var hidden_points: int = 0
	for height: float in BODY_HEIGHTS:
		if prop.blocks(eye, target.global_position + Vector3.UP * height):
			hidden_points += 1
	return hidden_points >= HIDDEN_POINTS_NEEDED


func _crowds_camera(prop: FadingProp, eye: Vector3) -> bool:
	if near_clearance <= 0.0 or prop.bounds.position.z <= target.global_position.z:
		return false
	var nearest: Vector3 = eye.clamp(prop.bounds.position, prop.bounds.end)
	return eye.distance_to(nearest) < near_clearance


## Satu benda beserta semua mesh di dalamnya.
class FadingProp:
	var bounds: AABB = AABB()
	var transparency: float = 0.0
	var fade_limit: float = 1.0
	## Sisi depan (arah kamera) dinding bangunan; tak terhingga bila benda ini bukan bangunan.
	var front_z: float = INF
	## `true` bila ada bagian yang tetap padat saat sisanya hilang.
	var has_footing: bool = false
	## Batas pudar bagian di `_grounded`.
	var _ground_limit: float = GROUND_TRANSPARENCY
	## Sejajar dengan `_meshes`; kosong bila `has_footing`.
	var _grounded: Array[bool] = []
	var _meshes: Array[MeshInstance3D] = []
	## Sejajar dengan `_meshes`: apakah bagian itu menyala sendiri.
	var _glows: Array[bool] = []
	## Hanya terisi di renderer Compatibility, dibuat saat bendanya pertama kali memudar.
	var _alpha_meshes: Array[AlphaMesh] = []
	## Mesh yang dihitung sebagai penghalang; hiasan tanpa bayangan (tepi daun, sinar) tidak termasuk.
	var _solids: Array[MeshInstance3D] = []
	## Alas buatan, hanya tampil selama bangunannya memudar.
	var _plinth: MeshInstance3D = null

	func _init(root: Node) -> void:
		_collect(root)
		for mesh: MeshInstance3D in _solids:
			var box: AABB = mesh.global_transform * mesh.get_aabb()
			bounds = box if bounds.size == Vector3.ZERO else bounds.merge(box)
			if mesh.name in FACADE_NAMES:
				front_z = box.end.z if front_z == INF else maxf(front_z, box.end.z)
		if fade_limit >= 1.0 and not _solids.is_empty():
			_keep_footing(root)

	func blocks(from: Vector3, to: Vector3) -> bool:
		if not bounds.intersects_segment(from, to):
			return false
		for mesh: MeshInstance3D in _solids:
			var to_local: Transform3D = mesh.global_transform.affine_inverse()
			if mesh.get_aabb().intersects_segment(to_local * from, to_local * to):
				return true
		return false

	func set_ground_limit(value: float) -> void:
		if _grounded.is_empty() or is_equal_approx(_ground_limit, value):
			return
		_ground_limit = value
		if transparency > 0.0:
			set_transparency(transparency)

	func set_transparency(value: float) -> void:
		transparency = value
		if _plinth != null:
			_plinth.visible = value > 0.0
		if RenderingServer.get_current_rendering_method() != COMPATIBILITY_METHOD:
			for index: int in _meshes.size():
				_meshes[index].transparency = _get_part_transparency(index, value)
			return
		if _alpha_meshes.is_empty():
			for mesh: MeshInstance3D in _meshes:
				_alpha_meshes.append(AlphaMesh.new(mesh))
		for index: int in _alpha_meshes.size():
			_alpha_meshes[index].set_transparency(_get_part_transparency(index, value))

	## Mengeluarkan pondasi, atau batang yang menapak tanah, dari daftar yang memudar.
	func _keep_footing(root: Node) -> void:
		var ground: float = (root as Node3D).global_position.y if root is Node3D else bounds.position.y
		var low: Array[MeshInstance3D] = []
		var posts: Array[MeshInstance3D] = []
		var base: AABB = AABB()
		for mesh: MeshInstance3D in _solids:
			var box: AABB = mesh.global_transform * mesh.get_aabb()
			if box.end.y - ground <= BASE_HEIGHT:
				low.append(mesh)
				base = box if base.size == Vector3.ZERO else base.merge(box)
			if box.position.y - ground < 0.1 and maxf(box.size.x, box.size.z) <= POST_WIDTH:
				posts.append(mesh)
		var walls: MeshInstance3D = root.get_node_or_null(WALLS_NODE) as MeshInstance3D
		if base.size.x * base.size.z >= bounds.size.x * bounds.size.z * BASE_COVERAGE:
			_keep(low)
		elif walls != null and walls.mesh != null:
			_add_plinth(walls)
		else:
			_keep(posts)
		if not has_footing:
			for mesh: MeshInstance3D in _meshes:
				_grounded.append((mesh.global_transform * mesh.get_aabb()).position.y - ground < 0.3)

	func _keep(parts: Array[MeshInstance3D]) -> void:
		for mesh: MeshInstance3D in parts:
			var index: int = _meshes.find(mesh)
			_meshes.remove_at(index)
			_glows.remove_at(index)
			has_footing = true

	func _add_plinth(walls: MeshInstance3D) -> void:
		var box: AABB = walls.get_aabb()
		var mesh: BoxMesh = BoxMesh.new()
		# Sedikit lebih kecil dari dindingnya supaya mukanya tidak sebidang.
		mesh.size = Vector3(box.size.x - 0.06, PLINTH_HEIGHT, box.size.z - 0.06)
		_plinth = MeshInstance3D.new()
		_plinth.mesh = mesh
		_plinth.material_override = walls.get_active_material(0)
		_plinth.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		_plinth.position = Vector3(
			box.get_center().x, box.position.y + PLINTH_HEIGHT * 0.5, box.get_center().z)
		_plinth.hide()
		walls.add_child(_plinth)
		has_footing = true

	func _get_part_transparency(index: int, value: float) -> float:
		if not _grounded.is_empty() and _grounded[index]:
			return minf(value, _ground_limit)
		return minf(value / GLOW_HIDE_POINT, 1.0) if _glows[index] else value

	func _is_glowing(mesh: MeshInstance3D) -> bool:
		for surface: int in mesh.mesh.get_surface_count():
			var material: BaseMaterial3D = mesh.get_active_material(surface) as BaseMaterial3D
			if material != null and material.emission_enabled:
				return true
		return false

	func _collect(node: Node) -> void:
		var mesh: MeshInstance3D = node as MeshInstance3D
		if mesh != null and mesh.mesh != null:
			_meshes.append(mesh)
			_glows.append(_is_glowing(mesh))
			if mesh.has_meta(SLIM_META):
				fade_limit = SLIM_TRANSPARENCY
			elif mesh.cast_shadow != GeometryInstance3D.SHADOW_CASTING_SETTING_OFF:
				_solids.append(mesh)
		for child: Node in node.get_children():
			_collect(child)


## Memudarkan satu mesh lewat salinan materialnya. Material asli dipasang lagi begitu bendanya
## kembali padat, jadi material bersama tidak pernah berubah.
class AlphaMesh:
	## Material dengan shader sendiri tidak bisa dipudarkan, jadi mesh-nya hilang di titik ini.
	const HIDE_POINT: float = 0.5

	var _mesh: MeshInstance3D
	## Benda tembus pandang tidak berbayangan di Compatibility; kembaran ini yang menjatuhkannya.
	var _shadow: MeshInstance3D
	var _is_faded: bool = false
	var _can_fade: bool = true
	var _base_layers: int = 0
	var _base_override: Material
	var _base_surfaces: Array[Material] = []
	var _faded_surfaces: Array[BaseMaterial3D] = []
	var _base_alphas: Array[float] = []

	func _init(mesh: MeshInstance3D) -> void:
		_mesh = mesh
		_base_layers = mesh.layers
		for surface: int in mesh.mesh.get_surface_count():
			var base: BaseMaterial3D = mesh.get_active_material(surface) as BaseMaterial3D
			if base == null:
				_can_fade = false
				return
			var faded: BaseMaterial3D = base.duplicate()
			faded.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			_faded_surfaces.append(faded)
			_base_alphas.append(base.albedo_color.a)

	func set_transparency(value: float) -> void:
		if not is_instance_valid(_mesh):
			return
		if not _can_fade:
			_mesh.layers = _base_layers if value < HIDE_POINT else 0
			return
		var is_faded: bool = value > 0.0
		if is_faded != _is_faded:
			_is_faded = is_faded
			if is_faded:
				_swap_in()
			else:
				_restore()
		for surface: int in _faded_surfaces.size():
			_faded_surfaces[surface].albedo_color.a = _base_alphas[surface] * (1.0 - value)

	func _swap_in() -> void:
		_add_shadow()
		_base_override = _mesh.material_override
		_mesh.material_override = null
		_base_surfaces.clear()
		for surface: int in _faded_surfaces.size():
			_base_surfaces.append(_mesh.get_surface_override_material(surface))
			_mesh.set_surface_override_material(surface, _faded_surfaces[surface])

	func _restore() -> void:
		_mesh.material_override = _base_override
		for surface: int in _base_surfaces.size():
			_mesh.set_surface_override_material(surface, _base_surfaces[surface])
		if _shadow != null:
			_shadow.hide()

	func _add_shadow() -> void:
		if _mesh.cast_shadow == GeometryInstance3D.SHADOW_CASTING_SETTING_OFF:
			return
		if _shadow == null:
			_shadow = MeshInstance3D.new()
			_shadow.mesh = _mesh.mesh
			_shadow.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_SHADOWS_ONLY
			_mesh.add_child(_shadow)
		_shadow.show()
