class_name TitleDiorama
extends Node3D
## Latar 2.5D layar judul: para tokoh memandangi desa di malam hari dari atas bukit, dengan 108
## titik cahaya Gema Cakrawala yang melayang naik. Kameranya bergeser pelan bolak-balik.

## ID karakter untuk tiap sprite di `%Heroes`, sesuai urutan anaknya.
@export var character_ids: Array[String] = []
@export var camera_drift: Vector3 = Vector3(0.7, 0.12, 0.0)
@export_range(1.0, 60.0, 0.5, "suffix:s") var drift_seconds: float = 14.0

@onready var _heroes: Node3D = %Heroes
@onready var _camera: Camera3D = %Camera


func _ready() -> void:
	for index: int in mini(character_ids.size(), _heroes.get_child_count()):
		var sprite: CharacterSprite3D = _heroes.get_child(index).get_node("Sprite")
		sprite.setup(DataManager.get_actor(character_ids[index]))
		sprite.show_idle(CharacterSprite3D.Facing.UP)
	var center: Vector3 = _camera.position
	_camera.position = center - camera_drift
	var tween: Tween = create_tween().set_loops().set_trans(Tween.TRANS_SINE)
	tween.tween_property(_camera, "position", center + camera_drift, drift_seconds)
	tween.tween_property(_camera, "position", center - camera_drift, drift_seconds)
