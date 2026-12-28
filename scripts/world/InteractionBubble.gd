class_name InteractionBubble
extends Sprite3D
## Balon "..." di atas kepala warga yang bisa diajak bicara, mengambang pelan selama tampil.

const FLOAT_HEIGHT: float = 0.06
const FLOAT_SECONDS: float = 0.45

var _tween: Tween

@onready var _base_y: float = position.y * PixelSpriteRules.get_character_scale(
	WorldMap.find_map_id(self))


func _ready() -> void:
	hide()


func set_active(is_active: bool) -> void:
	if is_active == visible:
		return
	visible = is_active
	if _tween != null:
		_tween.kill()
	position.y = _base_y
	if is_active:
		_tween = create_tween().set_loops().set_trans(Tween.TRANS_SINE)
		_tween.tween_property(self, "position:y", _base_y + FLOAT_HEIGHT, FLOAT_SECONDS)
		_tween.tween_property(self, "position:y", _base_y, FLOAT_SECONDS)
