class_name BlobShadow
extends Decal
## Bayangan lingkaran halus di bawah telapak kaki karakter.
##
## Mengikuti Sprite3D milik karakter: ikut hilang bersamanya, melebar sesuai ukuran dan skalanya, dan
## mengecil saat karakter melompat.
##
## Decal tidak tampil di renderer Compatibility (Web), jadi di sana gambarnya dipasang di bidang datar.

const COMPATIBILITY_METHOD: String = "gl_compatibility"
## Tinggi bidang datar itu di atas tanah, supaya tidak berkedip dengan lantai.
const PLANE_HEIGHT: float = 0.025

## Lebar bayangan dibanding lebar satu frame sprite (badan karakter tidak memenuhi frame).
const WIDTH_RATIO: float = 0.56
## Perspektif kamera membuat lingkaran di tanah tampak lonjong; kedalamannya dibuat sedikit lebih kecil.
const DEPTH_RATIO: float = 0.75
const PROJECTION_HEIGHT: float = 0.5
## Ketinggian lompatan (unit) saat bayangan tinggal separuhnya.
const HALF_SIZE_HEIGHT: float = 1.2

@export var sprite: Sprite3D
@export_range(0.0, 1.0, 0.05) var opacity: float = 0.95

var _plane: MeshInstance3D
var _plane_material: StandardMaterial3D


func _ready() -> void:
	if RenderingServer.get_current_rendering_method() == COMPATIBILITY_METHOD:
		_create_plane()


func _process(_delta: float) -> void:
	visible = sprite.is_visible_in_tree() and sprite.texture != null
	if not visible:
		return
	var lift: float = maxf(0.0, _get_lift())
	var ratio: float = HALF_SIZE_HEIGHT / (HALF_SIZE_HEIGHT + lift)
	var width: float = (
		sprite.texture.get_width() * sprite.pixel_size / sprite.hframes * sprite.scale.x
		* WIDTH_RATIO * ratio)
	size = Vector3(width, PROJECTION_HEIGHT, width * DEPTH_RATIO)
	modulate.a = opacity * ratio * sprite.modulate.a
	if _plane != null:
		_plane.scale = Vector3(size.x, 1.0, size.z)
		_plane_material.albedo_color.a = modulate.a


func _create_plane() -> void:
	_plane_material = StandardMaterial3D.new()
	_plane_material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	_plane_material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	_plane_material.albedo_texture = texture_albedo
	var mesh: PlaneMesh = PlaneMesh.new()
	mesh.size = Vector2.ONE
	mesh.material = _plane_material
	_plane = MeshInstance3D.new()
	_plane.mesh = mesh
	_plane.position.y = PLANE_HEIGHT
	_plane.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(_plane)


## Tinggi telapak kaki sprite terhadap titik pijak karakter.
func _get_lift() -> float:
	var half_height: float = (
		sprite.texture.get_height() * sprite.pixel_size / sprite.vframes * 0.5 * sprite.scale.y)
	return sprite.global_position.y - global_position.y - half_height
