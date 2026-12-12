class_name BattleBackdrop
extends Node3D
## Latar 3D arena pertarungan (hutan, desa, gua, ...) beserta cahaya dan kabutnya.
## Dipilih lewat `backdrop` di `encounters.json` dan dipasang oleh BattleArena.

@export_group("Suasana")
@export var background_color: Color = Color(0.32, 0.4, 0.55)
@export var ambient_color: Color = Color(0.62, 0.68, 0.9)
@export_range(0.0, 4.0, 0.01) var ambient_energy: float = 0.5
@export var fog_color: Color = Color(0.6, 0.68, 0.85)
@export_range(0.0, 0.2, 0.001) var fog_density: float = 0.01
@export var sun_color: Color = Color(1.0, 0.93, 0.8)
@export_range(0.0, 8.0, 0.05) var sun_energy: float = 1.2


func apply_mood(world_environment: HD2DWorldEnvironment, sun: DirectionalLight3D) -> void:
	world_environment.background_color = background_color
	world_environment.ambient_color = ambient_color
	world_environment.ambient_energy = ambient_energy
	world_environment.fog_color = fog_color
	world_environment.fog_density = fog_density
	sun.light_color = sun_color
	sun.light_energy = sun_energy
