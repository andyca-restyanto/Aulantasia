class_name LightTransition
extends Node
## Mengubah cahaya map (mis. siang ke senja, malam ke pagi) saat sebuah flag cerita menyala.
## Bila flag itu sudah menyala saat map dimuat, cahaya barunya langsung berlaku.

@export var trigger_flag: String = ""
@export var sun: DirectionalLight3D
@export var world_environment: WorldEnvironment
@export_range(0.0, 20.0, 0.1) var duration_seconds: float = 4.0

@export_group("Cahaya Baru")
@export var sun_color: Color = Color(1.0, 0.5, 0.25)
@export var sun_energy: float = 1.0
@export var background_color: Color = Color(0.85, 0.45, 0.35)
@export var ambient_color: Color = Color(0.75, 0.5, 0.6)
@export var ambient_energy: float = 0.5
@export var fog_color: Color = Color(0.7, 0.78, 0.9)
@export var fog_density: float = 0.008


func _ready() -> void:
	EventBus.flag_changed.connect(_on_event_bus_flag_changed)
	if GameState.get_flag(trigger_flag):
		_change_light(0.0)


func _change_light(seconds: float) -> void:
	var environment: Environment = world_environment.environment
	var tween: Tween = create_tween().set_parallel()
	tween.tween_property(sun, "light_color", sun_color, seconds)
	tween.tween_property(sun, "light_energy", sun_energy, seconds)
	tween.tween_property(environment, "background_color", background_color, seconds)
	tween.tween_property(environment, "ambient_light_color", ambient_color, seconds)
	tween.tween_property(environment, "ambient_light_energy", ambient_energy, seconds)
	tween.tween_property(environment, "volumetric_fog_albedo", fog_color, seconds)
	tween.tween_property(environment, "volumetric_fog_density", fog_density, seconds)


func _on_event_bus_flag_changed(flag_name: String, value: bool) -> void:
	if flag_name == trigger_flag and value:
		_change_light(duration_seconds)
