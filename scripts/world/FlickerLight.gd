class_name FlickerLight
extends OmniLight3D
## Cahaya api yang berkedip halus di sekitar energi awalnya.

@export_range(0.0, 1.0, 0.05) var flicker_amount: float = 0.25
@export_range(0.1, 30.0, 0.1) var flicker_speed: float = 7.0

var _base_energy: float = 0.0
## Agar api yang berdekatan tidak berkedip serempak.
var _phase: float = randf() * 100.0


func _ready() -> void:
	_base_energy = light_energy


func _process(delta: float) -> void:
	_phase += delta * flicker_speed
	var wave: float = sin(_phase) * 0.6 + sin(_phase * 2.3) * 0.4
	light_energy = _base_energy * (1.0 + wave * flicker_amount)
