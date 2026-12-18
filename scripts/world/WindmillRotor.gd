class_name WindmillRotor
extends Node3D
## Baling-baling kincir angin yang terus berputar di poros depannya.
##
## Sudutnya dihitung dari waktu permainan, bukan ditambah tiap frame, jadi kecepatannya sama di semua
## frame rate dan semua kincir di satu peta berputar seirama.

## Derajat per detik; negatif = berlawanan arah jarum jam dilihat dari depan.
@export_range(-180.0, 180.0, 1.0, "suffix:°/s") var speed_degrees: float = 32.0

var _start_angle: float = 0.0
var _elapsed: float = 0.0


func _ready() -> void:
	_start_angle = rotation.z


func _process(delta: float) -> void:
	_elapsed += delta
	# Baling-balingnya empat dan sama, jadi sudutnya cukup berulang tiap putaran penuh.
	rotation.z = _start_angle - fposmod(deg_to_rad(speed_degrees) * _elapsed, TAU)
