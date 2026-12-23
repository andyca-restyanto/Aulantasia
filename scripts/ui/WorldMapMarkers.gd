class_name WorldMapMarkers
extends Control
## Lapisan di atas gambar WorldMapUI: jalur perahu, nama sungai, ikon dan nama kota, serta penanda
## pemain. Ukurannya tetap berapa pun perbesaran petanya.

const ICON_PIXELS: int = 12
const NAME_FONT_SIZE: int = 22
const DETAIL_FONT_SIZE: int = 18
const OUTLINE_SIZE: int = 8
const LABEL_GAP: float = 4.0
const NAME_COLOR: Color = Color(1.0, 0.95, 0.82)
const OUTLINE_COLOR: Color = Color(0.13, 0.08, 0.05)
const RIVER_COLOR: Color = Color(0.78, 0.94, 1.0)
const OPEN_ROUTE_COLOR: Color = Color(1.0, 0.93, 0.6)
const CLOSED_ROUTE_COLOR: Color = Color(1.0, 0.42, 0.3)
const DASH_LENGTH: float = 12.0
const ROUTE_WIDTH: float = 3.0
const PLAYER_BOB: float = 5.0
const PLAYER_BOB_SPEED: float = 4.0

var icon_texture: Texture2D

var _discovered: Array[String] = []
var _rivers: Array[Dictionary] = []
var _player_position: Vector2 = Vector2.ZERO
var _player_location: String = ""
var _has_player: bool = false
var _world_origin: Vector2 = Vector2.ZERO
var _screen_origin: Vector2 = Vector2.ZERO
var _scale: float = 1.0
var _zoom: float = 1.0
var _elapsed: float = 0.0
## Kotak nama yang sudah digambar, supaya nama berikutnya tidak menumpuk di atasnya.
var _label_rects: Array[Rect2] = []


func _process(delta: float) -> void:
	if is_visible_in_tree():
		_elapsed += delta
		queue_redraw()


## `player_location` = lokasi tempat pemain berada, kosong bila ia di peta wilayah.
func setup(
		discovered: Array[String], player_position: Vector2, has_player: bool,
		player_location: String) -> void:
	_discovered = discovered
	_player_position = player_position
	_has_player = has_player
	_player_location = player_location
	_rivers.clear()
	var rivers: Dictionary = WorldViewRules.get_section("rivers")
	if not WorldViewRules.is_open(rivers, "reveal"):
		return
	var offset: Vector2 = WorldViewRules.get_region_offset(
		DataManager.read_string(rivers, "region", ""))
	for entry: Variant in DataManager.read_array(rivers, "list"):
		var river: Dictionary = entry if entry is Dictionary else {}
		var river_id: String = DataManager.read_string(river, "river", "")
		_rivers.append({
			"line": WorldViewRules.get_river_line(river_id),
			"sea": WorldViewRules.get_sea_line(river_id),
			"is_open": WorldViewRules.is_open(river, "open"),
			"label": DataManager.read_string(river, "label", ""),
			"detail": DataManager.read_string(river, "detail", ""),
			"position": offset + WorldViewRules.to_point(
				DataManager.read_array(river, "label_position")),
		})


func show_view(world_origin: Vector2, screen_origin: Vector2, scale_now: float, zoom: float) -> void:
	_world_origin = world_origin
	_screen_origin = screen_origin
	_scale = scale_now
	_zoom = zoom
	queue_redraw()


func _draw() -> void:
	if icon_texture == null:
		return
	_label_rects.clear()
	for river: Dictionary in _rivers:
		_draw_route(river["line"] as PackedVector2Array, river["is_open"] as bool)
		_draw_route(river["sea"] as PackedVector2Array, river["is_open"] as bool)
	var locations: Dictionary = WorldViewRules.get_section("locations")
	var is_detailed: bool = _zoom >= WorldViewRules.get_view_value("detail_zoom", 1.8)
	var shown: Array[String] = []
	for location_id: String in _discovered:
		var location: Dictionary = DataManager.read_dict(locations, location_id)
		if (
				is_detailed or location_id == _player_location
				or not DataManager.read_bool(location, "detail", false)):
			shown.append(location_id)
			_draw_icon(
				DataManager.read_string(location, "icon", ""),
				_to_screen(WorldViewRules.get_location_position(location_id)))
	var icon_half: float = _get_icon_size() * 0.5
	# Kota didahulukan; nama tempat kecil (`detail`) mengalah bila tidak ada tempat kosong.
	for wants_detail: bool in [false, true]:
		for location_id: String in shown:
			var location: Dictionary = DataManager.read_dict(locations, location_id)
			if DataManager.read_bool(location, "detail", false) != wants_detail:
				continue
			_draw_label(
				WorldViewRules.get_location_label(location_id),
				_to_screen(WorldViewRules.get_location_position(location_id)), icon_half,
				DETAIL_FONT_SIZE if wants_detail else NAME_FONT_SIZE, NAME_COLOR, not wants_detail)
	for river: Dictionary in _rivers:
		_draw_river_label(river)
	if _has_player:
		_draw_player()


func _to_screen(world: Vector2) -> Vector2:
	return _screen_origin + (world - _world_origin) * _scale


func _get_icon_size() -> float:
	return ICON_PIXELS * WorldViewRules.get_view_value("icon_scale", 3.0)


func _draw_route(line: PackedVector2Array, is_open: bool) -> void:
	var color: Color = OPEN_ROUTE_COLOR if is_open else CLOSED_ROUTE_COLOR
	# Putus-putusnya dihitung di sepanjang alur supaya jaraknya rata di tikungan.
	var walked: float = 0.0
	for index: int in range(1, line.size()):
		var from: Vector2 = _to_screen(line[index - 1])
		var to: Vector2 = _to_screen(line[index])
		var length: float = from.distance_to(to)
		var start: float = 0.0
		while start < length:
			var phase: float = fmod(walked + start, DASH_LENGTH * 2.0)
			var end: float = minf(
				start + (DASH_LENGTH if phase < DASH_LENGTH else DASH_LENGTH * 2.0) - phase + 0.01, length)
			if phase < DASH_LENGTH:
				draw_line(
					from.lerp(to, start / length), from.lerp(to, end / length), color, ROUTE_WIDTH)
			start = end
		walked += length


func _draw_icon(icon_id: String, center: Vector2) -> void:
	var column: int = DataManager.read_array(
		WorldViewRules.get_section("map"), "icon_order").find(icon_id)
	var icon_size: float = _get_icon_size()
	draw_texture_rect_region(
		icon_texture,
		Rect2((center - Vector2.ONE * icon_size * 0.5).round(), Vector2.ONE * icon_size),
		Rect2(maxi(column, 0) * ICON_PIXELS, 0, ICON_PIXELS, ICON_PIXELS))


## Menulis nama di bawah, atas, kanan, atau kiri titiknya, di tempat pertama yang masih kosong.
func _draw_label(
		text: String, center: Vector2, gap: float, font_size: int, color: Color,
		is_required: bool, keeps_inside: bool = false) -> void:
	var font: Font = get_theme_default_font()
	var text_size: Vector2 = font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size)
	if keeps_inside:
		# Sungai berlanjut ke tepi peta, jadi namanya digeser masuk selama titiknya terlihat.
		var half: float = text_size.x * 0.5 + LABEL_GAP
		if Rect2(Vector2.ZERO, size).has_point(center) and size.x > half * 2.0:
			center.x = clampf(center.x, half, size.x - half)
	var offset: float = gap + LABEL_GAP
	var spots: Array[Vector2] = [
		Vector2(-text_size.x * 0.5, offset),
		Vector2(-text_size.x * 0.5, -offset - text_size.y),
		Vector2(offset, -text_size.y * 0.5),
		Vector2(-offset - text_size.x, -text_size.y * 0.5),
	]
	for spot: Vector2 in spots:
		var rect: Rect2 = Rect2(center + spot, text_size)
		if not _label_rects.any(func(other: Rect2) -> bool: return other.intersects(rect)):
			_write(text, rect, font, font_size, color)
			return
	if is_required:
		_write(text, Rect2(center + spots[0], text_size), font, font_size, color)


func _write(text: String, rect: Rect2, font: Font, font_size: int, color: Color) -> void:
	_label_rects.append(rect)
	var baseline: Vector2 = (rect.position + Vector2.DOWN * font.get_ascent(font_size)).round()
	draw_string_outline(
		font, baseline, text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size, OUTLINE_SIZE, OUTLINE_COLOR)
	draw_string(font, baseline, text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size, color)


func _draw_river_label(river: Dictionary) -> void:
	var detail: String = river["detail"]
	if not (river["is_open"] as bool):
		# Saat seluruh peta terlihat tempatnya sempit, jadi cukup disebut belum bisa dilewati.
		var closed: String = WorldViewRules.get_text("river_closed")
		var is_detailed: bool = _zoom >= WorldViewRules.get_view_value("detail_zoom", 1.8)
		detail = "%s, %s" % [detail, closed] if is_detailed else closed
	var center: Vector2 = _to_screen(river["position"] as Vector2)
	_draw_label(river["label"] as String, center, 0.0, NAME_FONT_SIZE, RIVER_COLOR, true, true)
	_draw_label(
		detail, center + Vector2.DOWN * NAME_FONT_SIZE * 1.3, 0.0, DETAIL_FONT_SIZE, RIVER_COLOR,
		true, true)


func _draw_player() -> void:
	var icon_size: float = _get_icon_size()
	var center: Vector2 = _to_screen(_player_position)
	var bob: float = absf(sin(_elapsed * PLAYER_BOB_SPEED)) * PLAYER_BOB
	var lift: float = icon_size if not _player_location.is_empty() else icon_size * 0.5
	draw_arc(
		center, icon_size * (0.55 + 0.12 * sin(_elapsed * PLAYER_BOB_SPEED)), 0.0, TAU, 32,
		OPEN_ROUTE_COLOR, ROUTE_WIDTH)
	_draw_icon("player", center + Vector2.UP * (lift + bob))
	_draw_label(
		WorldViewRules.get_text("here"), center + Vector2.UP * (lift + icon_size * 0.5 + 20.0), 0.0,
		DETAIL_FONT_SIZE, OPEN_ROUTE_COLOR, false)
