class_name BlobShadow
extends Decal
## Bayangan lingkaran halus di bawah telapak kaki karakter.
##
## Mengikuti Sprite3D milik karakter: ikut hilang bersamanya, melebar sesuai ukuran dan skalanya, dan
## mengecil saat karakter melompat.

## Lebar bayangan dibanding lebar satu frame sprite (badan karakter tidak memenuhi frame).
const WIDTH_RATIO: float = 0.56
## Perspektif kamera membuat lingkaran di tanah tampak lonjong; kedalamannya dibuat sedikit lebih kecil.
const DEPTH_RATIO: float = 0.75
const PROJECTION_HEIGHT: float = 0.5
## Ketinggian lompatan (unit) saat bayangan tinggal separuhnya.
const HALF_SIZE_HEIGHT: float = 1.2

@export var sprite: Sprite3D
@export_range(0.0, 1.0, 0.05) var opacity: float = 0.95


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


## Tinggi telapak kaki sprite terhadap titik pijak karakter.
func _get_lift() -> float:
	var half_height: float = (
		sprite.texture.get_height() * sprite.pixel_size / sprite.vframes * 0.5 * sprite.scale.y)
	return sprite.global_position.y - global_position.y - half_height
