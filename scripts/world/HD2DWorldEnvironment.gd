@tool
class_name HD2DWorldEnvironment
extends WorldEnvironment
## Lingkungan HD-2D sebuah peta: salinan dari `HD2DEnvironment.tres` (tone mapping ACES, bloom, SSAO,
## dan kabut volumetrik) dengan warna suasana peta itu sendiri.
##
## Disalin agar perubahan cahaya di satu peta (LightTransition, UniteCinematic) tidak terbawa ke
## peta lain. Salinannya tidak ikut tersimpan di scene; ubah nilai di bawah atau file dasarnya.

@export var base_environment: Environment = preload("res://assets/environment/HD2DEnvironment.tres"):
	set(value):
		base_environment = value
		_rebuild()

@export_group("Suasana")
@export var background_color: Color = Color(0.56, 0.71, 0.85):
	set(value):
		background_color = value
		_rebuild()
@export var ambient_color: Color = Color(0.75, 0.8, 0.94):
	set(value):
		ambient_color = value
		_rebuild()
@export_range(0.0, 4.0, 0.01) var ambient_energy: float = 0.5:
	set(value):
		ambient_energy = value
		_rebuild()
@export var fog_color: Color = Color(0.7, 0.78, 0.9):
	set(value):
		fog_color = value
		_rebuild()
@export_range(0.0, 0.2, 0.001) var fog_density: float = 0.01:
	set(value):
		fog_density = value
		_rebuild()
@export_range(0.0, 2.0, 0.05) var glow_intensity: float = 0.6:
	set(value):
		glow_intensity = value
		_rebuild()


func _enter_tree() -> void:
	_rebuild()


func _validate_property(property: Dictionary) -> void:
	if property["name"] == "environment":
		property["usage"] = PROPERTY_USAGE_NONE


func _rebuild() -> void:
	if not is_inside_tree() or base_environment == null:
		return
	var built: Environment = base_environment.duplicate()
	built.background_color = background_color
	built.ambient_light_color = ambient_color
	built.ambient_light_energy = ambient_energy
	built.volumetric_fog_albedo = fog_color
	built.volumetric_fog_density = fog_density
	built.glow_intensity = glow_intensity
	environment = built
