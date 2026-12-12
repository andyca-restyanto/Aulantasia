class_name FloatingText
extends Label3D
## Angka damage atau pemulihan yang melayang naik lalu menghilang.

const SCENE_PATH: String = "res://scenes/battle/FloatingText.tscn"
const RISE_HEIGHT: float = 0.6
const RISE_SECONDS: float = 0.9
const FADE_SECONDS: float = 0.35
const POP_SECONDS: float = 0.12


## `hold_seconds` = tambahan waktu tampil sebelum memudar.
static func spawn(
		parent: Node, world_position: Vector3, new_text: String, color: Color,
		size_scale: float = 1.0, hold_seconds: float = 0.0) -> void:
	var scene: PackedScene = load(SCENE_PATH)
	var label: FloatingText = scene.instantiate()
	label.text = new_text
	label.modulate = color
	parent.add_child(label)
	label.global_position = world_position
	label._play(size_scale, hold_seconds)


func _play(size_scale: float, hold_seconds: float) -> void:
	scale = Vector3.ONE * size_scale * 0.4
	var tween: Tween = create_tween().set_parallel()
	tween.tween_property(self, "scale", Vector3.ONE * size_scale, POP_SECONDS).set_trans(
		Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "position:y", position.y + RISE_HEIGHT, RISE_SECONDS).set_trans(
		Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	var fade_delay: float = RISE_SECONDS - FADE_SECONDS + hold_seconds
	tween.tween_property(self, "modulate:a", 0.0, FADE_SECONDS).set_delay(fade_delay)
	tween.tween_property(self, "outline_modulate:a", 0.0, FADE_SECONDS).set_delay(fade_delay)
	tween.chain().tween_callback(queue_free)
