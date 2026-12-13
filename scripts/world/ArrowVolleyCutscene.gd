class_name ArrowVolleyCutscene
extends FieldCutscene
## Panah dari luar layar yang menjatuhkan `targets` satu per satu. Gambar dan kecepatan panahnya
## mengikuti senjata `archer_id` (lihat WeaponStyle).

signal _last_target_fell

const PROJECTILE_SCENE: PackedScene = preload("res://scenes/battle/effects/WeaponProjectile.tscn")

@export var archer_id: String = ""
@export var targets: Array[DialogueActor] = []
## Titik lepas panah, relatif terhadap sasarannya. Harus di luar layar.
@export var launch_offset: Vector3 = Vector3(11.0, 1.6, 0.0)
@export_range(0.0, 2.0, 0.05, "suffix:s") var interval_seconds: float = 0.3
@export_range(0.0, 2.0, 0.05) var hit_height: float = 0.55
## Jeda setelah sasaran terakhir jatuh.
@export_range(0.0, 3.0, 0.05, "suffix:s") var rest_seconds: float = 0.7


func _play() -> void:
	var style: WeaponStyle = WeaponStyle.load_for(
		DataManager.read_dict(DataManager.get_character(archer_id), "weapon"))
	for index: int in targets.size():
		if index > 0:
			await _wait(interval_seconds)
		_shoot(targets[index], style, index == targets.size() - 1)
	await _last_target_fell
	await _wait(rest_seconds)


func _shoot(target: DialogueActor, style: WeaponStyle, is_last: bool) -> void:
	var hit_point: Vector3 = target.global_position + Vector3.UP * hit_height
	var flight_seconds: float = WeaponProjectile.launch(
		PROJECTILE_SCENE, get_parent(), hit_point + launch_offset, hit_point, style)
	await _wait(flight_seconds)
	await target.collapse(-signf(launch_offset.x))
	if is_last:
		_last_target_fell.emit()
