class_name WorldSignpost
extends Node3D
## Papan penunjuk jalan. Tulisannya dari `signposts` milik World Map yang memuatnya di
## `maps.json` dan selalu terlihat, tidak seperti nama lokasi.

@export var signpost_id: String = ""

@onready var _label: Label3D = %Label


func _ready() -> void:
	var map_data: Dictionary = DataManager.get_entry("maps", WorldMap.find_map_id(self))
	_label.text = DataManager.read_string(
		DataManager.read_dict(map_data, "signposts"), signpost_id, signpost_id)
