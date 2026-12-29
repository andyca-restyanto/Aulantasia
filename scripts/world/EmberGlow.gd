class_name EmberGlow
extends Node
## Memadamkan bara di reruntuhan: setelah `cooled_flag` menyala, semua mesh di bawah `root` yang memakai
## salah satu `hot_materials` diganti `cooled_material`. Dipakai kota yang terbakar di Chapter 2 dan dikunjungi
## lagi di Chapter 6.

@export var root: Node3D
@export var cooled_flag: String = ""
@export var hot_materials: Array[Material] = []
@export var cooled_material: Material


func _ready() -> void:
	EventBus.flag_changed.connect(_on_event_bus_flag_changed)
	if GameState.get_flag(cooled_flag):
		# Ditunda supaya benda dari scene instance sudah lengkap.
		_cool_down.call_deferred()


func _cool_down() -> void:
	for node: Node in root.find_children("*", "MeshInstance3D", true, false):
		var mesh: MeshInstance3D = node
		for surface: int in mesh.get_surface_override_material_count():
			if mesh.get_active_material(surface) in hot_materials:
				mesh.set_surface_override_material(surface, cooled_material)


func _on_event_bus_flag_changed(flag_name: String, value: bool) -> void:
	if flag_name == cooled_flag and value:
		_cool_down()
