class_name WaterWheel
extends Node3D
## Roda air yang terus berputar di porosnya (sumbu Z). Hanya hiasan.

## Derajat per detik; negatif = searah jarum jam dilihat dari depan.
@export_range(-180.0, 180.0, 1.0, "suffix:°/s") var speed_degrees: float = -24.0


func _process(delta: float) -> void:
	rotation.z = fposmod(rotation.z + deg_to_rad(speed_degrees) * delta, TAU)
