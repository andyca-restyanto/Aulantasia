class_name WeaponStyle
extends RefCounted
## Tampilan serangan biasa sebuah senjata: tebasan jarak dekat atau proyektil. Dibaca dari
## `weapon_styles` di `battle_effects.json` lewat `weapon.attack_style` pada `characters.json` dan
## `monsters.json`. Jangkauan (S/M/L) tetap urusan `DamageCalculator`.

var is_projectile: bool = false
## `null` bila gambarnya belum ada; efek lalu memakai tekstur bawaan scene-nya.
var texture: Texture2D
var color: Color = Color.WHITE
## Lebar efek di dunia, dalam unit.
var size: float = 1.4
## Jumlah tebasan atau proyektil dalam satu serangan. Hanya tampilan; damage tetap satu.
var strikes: int = 1

## Tebasan: jarak berhenti di depan target, dan apakah gambarnya diarahkan ke target (tusukan).
var stop_distance: float = 0.75
var is_aimed: bool = false

## Proyektil: kecepatan (unit per detik), tinggi lengkungan, putaran, jejak cahaya, dan pose badan.
var speed: float = 10.0
var arc_height: float = 0.0
var spins_per_second: float = 0.0
var has_trail: bool = false
var pose: StringName = &"leap"


static func load_for(weapon: Dictionary) -> WeaponStyle:
	var style: WeaponStyle = WeaponStyle.new()
	var style_id: String = DataManager.read_string(weapon, "attack_style", "")
	var styles: Dictionary = DataManager.get_entry("battle_effects", "weapon_styles")
	if not styles.has(style_id):
		push_warning("WeaponStyle: gaya serangan '%s' tidak dikenal." % style_id)
		return style
	var data: Dictionary = DataManager.read_dict(styles, style_id)
	style.is_projectile = DataManager.read_string(data, "type", "slash") == "projectile"
	style.texture = TextureFallback.load_texture(DataManager.read_string(data, "texture", ""))
	if style.texture == null:
		push_warning("WeaponStyle: gambar '%s' belum ada, memakai gambar bawaan." % style_id)
	style.color = DataManager.read_color(data, "color", style.color)
	style.size = DataManager.read_float(data, "size", style.size)
	style.strikes = maxi(1, DataManager.read_int(data, "strikes", 1))
	if style.is_projectile:
		style.speed = maxf(0.1, DataManager.read_float(data, "speed", style.speed))
		style.arc_height = DataManager.read_float(data, "arc_height", 0.0)
		style.spins_per_second = DataManager.read_float(data, "spins_per_second", 0.0)
		style.has_trail = DataManager.read_bool(data, "has_trail", false)
		style.pose = StringName(DataManager.read_string(data, "pose", "leap"))
	else:
		style.stop_distance = DataManager.read_float(data, "stop_distance", style.stop_distance)
		style.is_aimed = DataManager.read_bool(data, "is_aimed", false)
	return style


## Basis yang menghadap kamera, dengan sumbu X diputar searah `direction` (arah dunia) di layar.
static func get_screen_basis(camera: Camera3D, direction: Vector3) -> Basis:
	var local: Vector3 = camera.global_basis.inverse() * direction
	return camera.global_basis * Basis(Vector3.BACK, atan2(local.y, local.x))
