class_name DuskTransition
extends Node
## Mengubah cahaya map dari siang ke senja saat sebuah dialog dimulai.

@export var trigger_dialogue_id: String = ""
@export var sun: DirectionalLight3D
@export var world_environment: WorldEnvironment
@export_range(0.0, 20.0, 0.1) var duration_seconds: float = 4.0

@export_group("Senja")
@export var sun_color: Color = Color(1.0, 0.5, 0.25)
@export var sun_energy: float = 1.0
@export var background_color: Color = Color(0.85, 0.45, 0.35)
@export var ambient_color: Color = Color(0.75, 0.5, 0.6)


func _ready() -> void:
	EventBus.dialogue_started.connect(_on_event_bus_dialogue_started)


func _on_event_bus_dialogue_started(dialogue_id: String) -> void:
	if dialogue_id != trigger_dialogue_id:
		return
	var environment: Environment = world_environment.environment
	var tween: Tween = create_tween().set_parallel()
	tween.tween_property(sun, "light_color", sun_color, duration_seconds)
	tween.tween_property(sun, "light_energy", sun_energy, duration_seconds)
	tween.tween_property(environment, "background_color", background_color, duration_seconds)
	tween.tween_property(environment, "ambient_light_color", ambient_color, duration_seconds)
