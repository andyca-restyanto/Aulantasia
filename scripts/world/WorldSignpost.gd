class_name WorldSignpost
extends Node3D
## Papan penunjuk jalan di World Map. Tulisannya dari `signposts` milik map `world_map` di
## `maps.json` dan selalu terlihat, tidak seperti nama lokasi.

@export var signpost_id: String = ""

@onready var _label: Label3D = %Label


func _ready() -> void:
	var map_data: Dictionary = DataManager.get_entry("maps", LocationPortal3D.MAP_ID)
	_label.text = DataManager.read_string(
		DataManager.read_dict(map_data, "signposts"), signpost_id, signpost_id)
