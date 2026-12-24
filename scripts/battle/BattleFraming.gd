class_name BattleFraming
extends RefCounted
## Mencari kamera arena yang sedekat mungkin tanpa memotong petarung atau menaruhnya di balik HUD.
##
## Hitungannya memakai perspektif yang sama dengan FieldCameraRig: titik rig selalu tepat di tengah
## layar, dan kameranya mundur sejauh `distance` pada kemiringan `tilt`.

## Batas jarak kamera; yang terdekat membuat petarung sekitar 1,5 kali ukuran pada jarak 10,5.
const CLOSEST: float = 7.0
const FARTHEST: float = 14.0
const STEP: float = 0.1
## Lebar dan tinggi badan dibanding ukuran framenya.
const BODY_WIDTH: float = 0.8
const BODY_HEIGHT: float = 0.95
## Tinggi titik rig di atas lantai.
const RIG_HEIGHT: float = 0.5
## Bagian layar 1920x1080 yang bebas dari pesan di atas dan status party di bawah.
const LEFT_MARGIN: float = 24.0
const RIGHT_MARGIN: float = 24.0
const TOP_MARGIN: float = 92.0
const BOTTOM_MARGIN: float = 172.0
## Menu perintah beserta daftar pilihannya di kiri bawah: lebar, dan tinggi dari tepi bawah layar.
const MENU_SIZE: Vector2 = Vector2(492.0, 510.0)
## Jarak tajam tambahan di depan petarung terdekat dan di belakang yang terjauh.
const FOCUS_PADDING: float = 0.8

var position: Vector3 = Vector3.ZERO
var distance: float = FARTHEST
## Jarak petarung terdekat dan terjauh dari bidang fokus.
var near_margin: float = 0.0
var far_margin: float = 0.0

var _screen: Vector2
var _tilt: float
## Tinggi layar dibagi dua kali tangen setengah sudut pandang.
var _focal: float


## `bodies` = titik pijak -> skala sprite tiap petarung.
static func fit(
		bodies: Dictionary[Vector3, Vector2], screen: Vector2, tilt_degrees: float,
		fov_degrees: float) -> BattleFraming:
	var framing: BattleFraming = BattleFraming.new()
	framing._screen = screen
	framing._tilt = deg_to_rad(tilt_degrees)
	framing._focal = screen.y * 0.5 / tan(deg_to_rad(fov_degrees) * 0.5)
	framing._search(bodies)
	return framing


func _search(bodies: Dictionary[Vector3, Vector2]) -> void:
	var safe: Rect2 = Rect2(
		LEFT_MARGIN, TOP_MARGIN, _screen.x - LEFT_MARGIN - RIGHT_MARGIN,
		_screen.y - TOP_MARGIN - BOTTOM_MARGIN)
	distance = CLOSEST
	while distance < FARTHEST:
		# Di tengah lebih dulu, lalu menjauh dari menu di kiri bawah.
		for anchor: Vector2 in [Vector2(0.5, 0.5), Vector2(0.75, 0.5), Vector2(1.0, 0.5), Vector2(1.0, 0.0)]:
			_place(bodies, safe, anchor)
			if _is_clear(bodies, safe):
				_measure_focus(bodies)
				return
		distance += STEP
	_place(bodies, safe, Vector2(0.5, 0.5))
	_measure_focus(bodies)


## Menggeser rig sampai kotak semua petarung berada di `anchor` (0-1) dari ruang sisa `safe`.
func _place(bodies: Dictionary[Vector3, Vector2], safe: Rect2, anchor: Vector2) -> void:
	position = Vector3(0.0, RIG_HEIGHT, 0.0)
	for attempt: int in 6:
		var bounds: Rect2 = _get_bounds(bodies)
		var shift: Vector2 = safe.position + (safe.size - bounds.size) * anchor - bounds.position
		position.x -= shift.x * distance / _focal
		position.z -= shift.y * distance / (_focal * sin(_tilt))


func _is_clear(bodies: Dictionary[Vector3, Vector2], safe: Rect2) -> bool:
	var menu: Rect2 = Rect2(0.0, _screen.y - MENU_SIZE.y, MENU_SIZE.x, MENU_SIZE.y)
	for spot: Vector3 in bodies:
		var body: Rect2 = _project(spot, bodies[spot])
		if not safe.grow(0.5).encloses(body) or menu.intersects(body):
			return false
	return true


func _get_bounds(bodies: Dictionary[Vector3, Vector2]) -> Rect2:
	var bounds: Rect2 = Rect2()
	for spot: Vector3 in bodies:
		var body: Rect2 = _project(spot, bodies[spot])
		bounds = body if not bounds.has_area() else bounds.merge(body)
	return bounds


func _project(spot: Vector3, body_scale: Vector2) -> Rect2:
	var half_width: Vector3 = Vector3(BODY_WIDTH * body_scale.x * 0.5, 0.0, 0.0)
	var top: Vector3 = spot + Vector3.UP * BODY_HEIGHT * body_scale.y
	var body: Rect2 = Rect2(_to_screen(spot - half_width), Vector2.ZERO)
	for corner: Vector3 in [spot + half_width, top - half_width, top + half_width]:
		body = body.expand(_to_screen(corner))
	return body


func _to_screen(point: Vector3) -> Vector2:
	var offset: Vector3 = point - position
	var up: float = offset.y * cos(_tilt) - offset.z * sin(_tilt)
	return _screen * 0.5 + Vector2(offset.x, -up) * _focal / _get_depth(offset)


func _get_depth(offset: Vector3) -> float:
	return distance - offset.y * sin(_tilt) - offset.z * cos(_tilt)


func _measure_focus(bodies: Dictionary[Vector3, Vector2]) -> void:
	near_margin = FOCUS_PADDING
	far_margin = FOCUS_PADDING
	for spot: Vector3 in bodies:
		var depth: float = _get_depth(spot + Vector3.UP * BODY_HEIGHT * 0.5 - position)
		near_margin = maxf(near_margin, distance - depth + FOCUS_PADDING)
		far_margin = maxf(far_margin, depth - distance + FOCUS_PADDING)
