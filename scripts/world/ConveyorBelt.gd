class_name ConveyorBelt
extends Node3D
## Ban berjalan yang membawa barang di atasnya selama `running_flag` menyala. Anak-anak node ini adalah
## barangnya; tiap barang bergeser di sumbu X dan muncul lagi dari ujung awal. Hanya tampilan.

@export var running_flag: String = ""
## Panjang lintasan barang, berpusat di node ini.
@export_range(1.0, 40.0, 0.1, "suffix:m") var length: float = 6.0
@export_range(-5.0, 5.0, 0.1, "suffix:m/s") var speed: float = 1.2


func _process(delta: float) -> void:
	if not GameState.get_flag(running_flag):
		return
	for child: Node in get_children():
		var item: Node3D = child as Node3D
		if item != null:
			item.position.x = fposmod(
				item.position.x + speed * delta + length * 0.5, length) - length * 0.5
