class_name OcclusionFader
extends Node
## Membuat bangunan, pohon, dan benda besar lain tembus pandang selama menutupi pemain dari kamera.
##
## Memeriksa isi node `Props` di peta. Tiap bagian benda diuji dengan kotak batasnya sendiri, jadi
## atap miring pun terdeteksi tepat. Bayangan bendanya tetap ada.

const PROPS_NODE: NodePath = ^"Props"
## Titik pada badan pemain (unit dari tanah) yang diperiksa: kaki, dada, dan kepala.
const BODY_HEIGHTS: Array[float] = [0.15, 0.5, 0.85]
## Banyaknya titik yang harus tertutup agar bendanya memudar.
const HIDDEN_POINTS_NEEDED: int = 2
## Benda yang lebih pendek atau lebih ramping dari ini (pagar, tiang lampu) dibiarkan.
const MINIMUM_HEIGHT: float = 1.2
const MINIMUM_WIDTH: float = 1.0

@export var target: Node3D
@export_range(0.0, 1.0, 0.05) var faded_transparency: float = 0.9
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
	var step: float = delta / fade_seconds * faded_transparency
	for prop: FadingProp in _props:
		var goal: float = faded_transparency if _hides_target(prop, eye) else 0.0
		if not is_equal_approx(prop.transparency, goal):
			prop.set_transparency(move_toward(prop.transparency, goal, step))


func _hides_target(prop: FadingProp, eye: Vector3) -> bool:
	var hidden_points: int = 0
	for height: float in BODY_HEIGHTS:
		if prop.blocks(eye, target.global_position + Vector3.UP * height):
			hidden_points += 1
	return hidden_points >= HIDDEN_POINTS_NEEDED


## Satu benda beserta semua mesh di dalamnya.
class FadingProp:
	var bounds: AABB = AABB()
	var transparency: float = 0.0
	var _meshes: Array[MeshInstance3D] = []
	## Mesh yang dihitung sebagai penghalang; hiasan tanpa bayangan (tepi daun, sinar) tidak termasuk.
	var _solids: Array[MeshInstance3D] = []

	func _init(root: Node) -> void:
		_collect(root)
		for mesh: MeshInstance3D in _solids:
			var box: AABB = mesh.global_transform * mesh.get_aabb()
			bounds = box if bounds.size == Vector3.ZERO else bounds.merge(box)

	func blocks(from: Vector3, to: Vector3) -> bool:
		if not bounds.intersects_segment(from, to):
			return false
		for mesh: MeshInstance3D in _solids:
			var to_local: Transform3D = mesh.global_transform.affine_inverse()
			if mesh.get_aabb().intersects_segment(to_local * from, to_local * to):
				return true
		return false

	func set_transparency(value: float) -> void:
		transparency = value
		for mesh: MeshInstance3D in _meshes:
			mesh.transparency = value

	func _collect(node: Node) -> void:
		var mesh: MeshInstance3D = node as MeshInstance3D
		if mesh != null and mesh.mesh != null:
			_meshes.append(mesh)
			if mesh.cast_shadow != GeometryInstance3D.SHADOW_CASTING_SETTING_OFF:
				_solids.append(mesh)
		for child: Node in node.get_children():
			_collect(child)
