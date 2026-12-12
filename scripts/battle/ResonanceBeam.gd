class_name ResonanceBeam
extends Node3D
## Berkas cahaya yang menghubungkan dua unit selama Resonansi Cakrawala dan terus mengikuti
## gerakan keduanya. Dibuat berpasangan (perak dan emas) oleh UniteCinematic.

const GROW_SECONDS: float = 0.3
const FADE_SECONDS: float = 0.2
const BODY_HEIGHT: float = 0.5
## Simpangan naik-turun agar berkas perak dan emas saling melilit.
const SWAY_HEIGHT: float = 0.15
const SWAY_SPEED: float = 9.0
const MINIMUM_LENGTH: float = 0.05

var _from: BattleUnit
var _to: BattleUnit
var _phase: float = 0.0
var _time: float = 0.0
## Seberapa jauh berkas sudah menjulur dari `_from` ke `_to` (0-1).
var _reach: float = 0.0
var _thickness: float = 1.0

@onready var _core: MeshInstance3D = %Core
@onready var _glow: MeshInstance3D = %Glow
@onready var _light: OmniLight3D = %Light


## Panggil setelah masuk scene tree. `phase` = simpangan awal lilitan (radian).
func link(from: BattleUnit, to: BattleUnit, color: Color, phase: float) -> void:
	_from = from
	_to = to
	_phase = phase
	var material: StandardMaterial3D = _glow.material_override.duplicate()
	material.albedo_color = Color(color, material.albedo_color.a)
	_glow.material_override = material
	var core_material: StandardMaterial3D = _core.material_override.duplicate()
	core_material.albedo_color = color.lerp(Color.WHITE, 0.15)
	_core.material_override = core_material
	_light.light_color = color
	create_tween().tween_property(self, "_reach", 1.0, GROW_SECONDS).set_trans(
		Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	_refresh()


## Menipis lalu menghapus dirinya.
func dissolve() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(self, "_thickness", 0.0, FADE_SECONDS)
	tween.tween_callback(queue_free)


func _process(delta: float) -> void:
	_time += delta
	_refresh()


func _refresh() -> void:
	if _from == null or _to == null:
		return
	var sway: Vector3 = Vector3.UP * sin(_time * SWAY_SPEED + _phase) * SWAY_HEIGHT
	var start: Vector3 = _from.global_position + Vector3.UP * BODY_HEIGHT + sway
	var tip: Vector3 = start.lerp(_to.global_position + Vector3.UP * BODY_HEIGHT - sway, _reach)
	var length: float = start.distance_to(tip)
	visible = length > MINIMUM_LENGTH and _thickness > 0.0
	if not visible:
		return
	# Silinder memanjang di sumbu Y, jadi sumbu Y node diarahkan sepanjang berkas.
	var along: Vector3 = (tip - start) / length
	var side: Vector3 = along.cross(Vector3.UP if absf(along.y) < 0.9 else Vector3.RIGHT).normalized()
	global_transform = Transform3D(
		Basis(side, along, side.cross(along)), start.lerp(tip, 0.5))
	var shape: Vector3 = Vector3(_thickness, length, _thickness)
	_core.scale = shape
	_glow.scale = shape
