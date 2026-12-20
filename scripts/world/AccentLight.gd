class_name AccentLight
extends FlickerLight
## Lampu aksen hangat atau dingin (obor, cahaya malam, Rune). Warna, kekuatan, jangkauan, dan
## kedipnya dibaca dari `accent_lights` di `exploration.json`.
##
## Bisa dipasang langsung di scene, atau lewat `lights` sebuah peta di file yang sama.

@export var kind: String = "torch"


func _ready() -> void:
	var data: Dictionary = ExplorationRules.get_accent_light(kind)
	light_color = DataManager.read_color(data, "color", light_color)
	light_energy = DataManager.read_float(data, "energy", light_energy)
	omni_range = DataManager.read_float(data, "range", omni_range)
	light_volumetric_fog_energy = DataManager.read_float(
		data, "fog_energy", light_volumetric_fog_energy)
	flicker_amount = DataManager.read_float(data, "flicker_amount", flicker_amount)
	flicker_speed = DataManager.read_float(data, "flicker_speed", flicker_speed)
	super()
