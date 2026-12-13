class_name InputBadge
extends Control
## Ikon kecil satu tombol: huruf dalam lingkaran (Xbox), bentuk (PlayStation, arah), atau
## nama tombol dalam kotak (keyboard). Digambar lewat kode, jadi tidak perlu file gambar.

const HEIGHT: float = 38.0
const PADDING: float = 12.0
const FONT_SIZE: int = 22
const LINE_WIDTH: float = 3.0
const FILL_COLOR: Color = Color(0.16, 0.18, 0.27)
const BORDER_COLOR: Color = Color(0.5, 0.52, 0.62)
const DARK_TEXT_COLOR: Color = Color(0.05, 0.06, 0.1)
## Sudut putar segitiga yang aslinya menghadap ke atas.
const ARROW_DEGREES: Dictionary[String, float] = {
	"arrow_up": 0.0,
	"arrow_right": 90.0,
	"arrow_down": 180.0,
	"arrow_left": 270.0,
}

var _text: String = ""
## Kosong = berisi teks.
var _shape: String = ""
var _is_round: bool = false
var _color: Color = Color.WHITE


## `data` = satu entri `badges` di `controls.json`: `text` atau `shape`. Dengan `color`,
## lencananya bulat.
static func create(data: Dictionary) -> InputBadge:
	var badge: InputBadge = InputBadge.new()
	badge._text = DataManager.read_optional_string(data, "text")
	badge._shape = DataManager.read_optional_string(data, "shape")
	badge._is_round = data.has("color")
	if badge._is_round:
		badge._color = DataManager.read_color(data, "color", Color.WHITE)
	badge.mouse_filter = Control.MOUSE_FILTER_IGNORE
	badge.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	return badge


func _get_minimum_size() -> Vector2:
	if not _shape.is_empty() or _is_round:
		return Vector2(HEIGHT, HEIGHT)
	return Vector2(maxf(HEIGHT, _get_text_width() + PADDING * 2.0), HEIGHT)


func _draw() -> void:
	var center: Vector2 = size * 0.5
	if _is_round:
		draw_circle(center, HEIGHT * 0.5, _color if _shape.is_empty() else FILL_COLOR, true, -1.0, true)
	else:
		_draw_box()
	if _shape.is_empty():
		_draw_text(DARK_TEXT_COLOR if _is_round else _color)
	else:
		_draw_shape(center, HEIGHT * 0.22)


func _draw_box() -> void:
	var box: StyleBoxFlat = StyleBoxFlat.new()
	box.bg_color = FILL_COLOR
	box.border_color = BORDER_COLOR
	box.set_border_width_all(2)
	box.set_corner_radius_all(7)
	draw_style_box(box, Rect2(Vector2.ZERO, size))


func _draw_shape(center: Vector2, radius: float) -> void:
	match _shape:
		"cross":
			for direction: Vector2 in [Vector2(radius, radius), Vector2(radius, -radius)]:
				draw_line(center - direction, center + direction, _color, LINE_WIDTH, true)
		"circle":
			draw_arc(center, radius * 1.1, 0.0, TAU, 32, _color, LINE_WIDTH, true)
		"square":
			var half: Vector2 = Vector2(radius, radius)
			draw_rect(Rect2(center - half, half * 2.0), _color, false, LINE_WIDTH)
		"triangle":
			var outline: PackedVector2Array = _get_triangle(center, radius * 1.3, 0.0)
			outline.append(outline[0])
			draw_polyline(outline, _color, LINE_WIDTH, true)
		_:
			draw_colored_polygon(
				_get_triangle(center, radius * 1.3, ARROW_DEGREES.get(_shape, 0.0)), _color)


func _get_triangle(center: Vector2, radius: float, degrees: float) -> PackedVector2Array:
	var points: PackedVector2Array = []
	for corner: int in 3:
		points.append(center + Vector2.UP.rotated(deg_to_rad(degrees + corner * 120.0)) * radius)
	return points


func _draw_text(color: Color) -> void:
	var font: Font = get_theme_default_font()
	var baseline: float = (
		(size.y - font.get_height(FONT_SIZE)) * 0.5 + font.get_ascent(FONT_SIZE))
	draw_string(
		font, Vector2((size.x - _get_text_width()) * 0.5, baseline), _text,
		HORIZONTAL_ALIGNMENT_LEFT, -1.0, FONT_SIZE, color)


func _get_text_width() -> float:
	return get_theme_default_font().get_string_size(
		_text, HORIZONTAL_ALIGNMENT_LEFT, -1.0, FONT_SIZE).x
