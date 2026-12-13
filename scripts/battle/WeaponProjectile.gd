class_name WeaponProjectile
extends Node3D
## Proyektil senjata (anak panah, pisau lempar, bola sihir) yang melesat dari penyerang ke target,
## lalu menghapus dirinya sendiri.

const MINIMUM_SECONDS: float = 0.05
## Jarak titik contoh di lintasan untuk menghitung arah hadapnya.
const AIM_STEP: float = 0.02

var _style: WeaponStyle
var _start: Vector3 = Vector3.ZERO
var _destination: Vector3 = Vector3.ZERO
var _seconds: float = 0.0
var _elapsed: float = 0.0

@onready var _sprite: Sprite3D = %Sprite
@onready var _light: OmniLight3D = %Light
@onready var _trail: CPUParticles3D = %Trail


## Mengembalikan lama terbangnya dalam detik.
static func launch(
		scene: PackedScene, parent: Node, from: Vector3, to: Vector3, style: WeaponStyle) -> float:
	var projectile: WeaponProjectile = scene.instantiate()
	parent.add_child(projectile)
	projectile._launch(from, to, style)
	return projectile._seconds


func _ready() -> void:
	set_process(false)


func _process(delta: float) -> void:
	_elapsed += delta
	if _elapsed < _seconds:
		_place(_elapsed / _seconds)
	else:
		_finish()


func _launch(from: Vector3, to: Vector3, style: WeaponStyle) -> void:
	_style = style
	_start = from
	_destination = to
	_seconds = maxf(MINIMUM_SECONDS, from.distance_to(to) / style.speed)
	if style.texture != null:
		_sprite.texture = style.texture
	_sprite.pixel_size = style.size / _sprite.texture.get_width()
	_sprite.modulate = style.color
	_light.light_color = style.color
	_light.visible = style.has_trail
	_trail.color = style.color
	_place(0.0)
	_trail.emitting = style.has_trail
	set_process(true)


func _place(progress: float) -> void:
	global_position = _get_point(progress)
	var camera: Camera3D = get_viewport().get_camera_3d()
	if camera == null:
		return
	var direction: Vector3 = _get_point(progress + AIM_STEP) - _get_point(progress - AIM_STEP)
	var spin: float = -_elapsed * _style.spins_per_second * TAU
	_sprite.global_basis = (
		WeaponStyle.get_screen_basis(camera, direction) * Basis(Vector3.BACK, spin))


func _get_point(progress: float) -> Vector3:
	var height: float = 4.0 * progress * (1.0 - progress) * _style.arc_height
	return _start.lerp(_destination, progress) + Vector3.UP * height


## Jejaknya dibiarkan habis dulu.
func _finish() -> void:
	set_process(false)
	_sprite.hide()
	_light.hide()
	_trail.emitting = false
	await get_tree().create_timer(_trail.lifetime).timeout
	queue_free()
