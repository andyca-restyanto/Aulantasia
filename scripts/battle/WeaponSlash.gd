class_name WeaponSlash
extends BattleEffect
## Kilatan senjata jarak dekat (tebasan, tusukan, hantaman, cakar) pada target.

const FRAME_COUNT: int = 4

@onready var _slash: Sprite3D = %Slash


## `direction` = arah serangan di dunia. `is_mirrored` membalik ayunan untuk tebasan berikutnya.
static func strike(
		scene: PackedScene, parent: Node, world_position: Vector3, style: WeaponStyle,
		direction: Vector3, is_mirrored: bool = false) -> void:
	var effect: WeaponSlash = BattleEffect.spawn(scene, parent, world_position, style.color)
	effect._apply_style(style, direction, is_mirrored)


func _apply_style(style: WeaponStyle, direction: Vector3, is_mirrored: bool) -> void:
	if style.texture != null:
		_slash.texture = style.texture
	_slash.pixel_size = style.size * FRAME_COUNT / _slash.texture.get_width()
	var camera: Camera3D = get_viewport().get_camera_3d()
	if camera == null:
		return
	if style.is_aimed:
		_slash.global_basis = WeaponStyle.get_screen_basis(camera, direction)
	else:
		_slash.global_basis = camera.global_basis
		_slash.flip_h = direction.x < 0.0
		_slash.flip_v = is_mirrored
