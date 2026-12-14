class_name RiverBanks
extends Node3D
## Tepian sungai yang tidak pernah habis: potongan-potongannya (anak node ini, sama panjang dan
## berjajar di sumbu X) dipindah ke depan begitu tertinggal jauh dari `target`.

@export var target: Node3D
@export_range(1.0, 200.0, 1.0, "suffix:m") var chunk_length: float = 40.0

var _starts: Dictionary[Node3D, float] = {}


func _ready() -> void:
	for child: Node in get_children():
		var chunk: Node3D = child as Node3D
		if chunk != null:
			_starts[chunk] = chunk.position.x


func _process(_delta: float) -> void:
	if target == null:
		return
	var total: float = chunk_length * _starts.size()
	for chunk: Node3D in _starts:
		var start: float = _starts[chunk]
		# Kelipatan `total` membuat tekstur dan sambungan antarpotongan selalu pas.
		chunk.position.x = start + roundf((target.position.x - start) / total) * total
