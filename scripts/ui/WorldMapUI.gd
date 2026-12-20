class_name WorldMapUI
extends Control
## Layar peta dunia di PartyMenu: wilayah yang sudah dijelajahi, jaringan sungai Aethel-Crown, dan
## posisi pemain. Hanya untuk dilihat; tidak memindahkan pemain.
##
## Peta digeser dengan tombol arah, stik, atau seret mouse, dan diperbesar dengan roda mouse, tombol
## `map_zoom_in`/`map_zoom_out`, atau tombol di layar. Isinya dibaca lewat WorldViewRules.

signal closed

## Sel kabut tiap unit dunia; kecil saja karena tepinya memang dihaluskan.
const FOG_CELLS_PER_UNIT: float = 0.5
## Lebar tepi kabut yang memudar (unit dunia).
const FOG_SOFTNESS: float = 7.0
const FALLBACK_COLOR: Color = Color(0.72, 0.65, 0.47)
const ICON_PIXELS: int = 12

## Titik dunia di tengah layar dan perbesarannya; 1 = peta pas memenuhi layar.
var _center: Vector2 = Vector2.ZERO
var _zoom: float = 1.0
var _map_rect: Rect2
var _player_position: Vector2 = Vector2.ZERO
var _is_dragging: bool = false

@onready var _title_label: Label = %TitleLabel
@onready var _zoom_out_button: Button = %ZoomOutButton
@onready var _zoom_in_button: Button = %ZoomInButton
@onready var _center_button: Button = %CenterButton
@onready var _close_button: Button = %CloseButton
@onready var _viewport: Control = %Viewport
@onready var _map_texture: TextureRect = %MapTexture
@onready var _markers: WorldMapMarkers = %Markers
@onready var _hint_label: Label = %HintLabel


func _ready() -> void:
	hide()
	_title_label.text = WorldViewRules.get_text("title")
	_zoom_out_button.text = WorldViewRules.get_text("zoom_out")
	_zoom_in_button.text = WorldViewRules.get_text("zoom_in")
	_center_button.text = WorldViewRules.get_text("center")
	_close_button.text = WorldViewRules.get_text("close")
	_map_rect = WorldViewRules.get_map_rect()
	var map: Dictionary = WorldViewRules.get_section("map")
	_map_texture.texture = _load_texture(
		DataManager.read_string(map, "texture", ""), Vector2i(_map_rect.size))
	_markers.icon_texture = _load_texture(
		DataManager.read_string(map, "icons", ""),
		Vector2i(ICON_PIXELS * DataManager.read_array(map, "icon_order").size(), ICON_PIXELS))
	_zoom_out_button.pressed.connect(_zoom_by.bind(-1))
	_zoom_in_button.pressed.connect(_zoom_by.bind(1))
	_center_button.pressed.connect(_center_on_player)
	_close_button.pressed.connect(close)
	_viewport.gui_input.connect(_on_viewport_gui_input)
	_viewport.resized.connect(_refresh_view)
	if get_tree().current_scene == self:
		open()


func _process(delta: float) -> void:
	if not is_visible_in_tree():
		return
	var direction: Vector2 = Input.get_vector(
		&"move_left", &"move_right", &"move_up", &"move_down")
	if not direction.is_zero_approx():
		_center += direction * WorldViewRules.get_view_value("pan_speed", 900.0) * delta / _get_scale()
		_refresh_view()


func _unhandled_input(event: InputEvent) -> void:
	if not is_visible_in_tree():
		return
	if event.is_action_pressed(&"ui_cancel") or event.is_action_pressed(&"open_menu"):
		close()
	elif event.is_action_pressed(&"interact"):
		_center_on_player()
	elif event.is_action_pressed(&"map_zoom_in", true):
		_zoom_by(1)
	elif event.is_action_pressed(&"map_zoom_out", true):
		_zoom_by(-1)
	else:
		return
	get_viewport().set_input_as_handled()


func open() -> void:
	var map: WorldMap = get_tree().current_scene as WorldMap
	var map_id: String = "" if map == null else map.map_id
	var location_id: String = WorldViewRules.find_location(map_id)
	var regions: Dictionary = WorldViewRules.get_section("regions")
	var has_player: bool = true
	if map != null and regions.has(map_id):
		var position_on_map: Vector3 = map.get_player_position()
		_player_position = (
			Vector2(position_on_map.x, position_on_map.z) + WorldViewRules.get_region_offset(map_id))
		# Di peta wilayah, lokasi terakhir belum tentu tempat ia berdiri sekarang.
		location_id = ""
	elif WorldViewRules.get_place_position(map_id).is_finite():
		_player_position = WorldViewRules.get_place_position(map_id)
	elif not location_id.is_empty():
		_player_position = WorldViewRules.get_location_position(location_id)
	else:
		_player_position = _map_rect.get_center()
		has_player = false
	var discovered: Array[String] = WorldViewRules.get_discovered_locations(location_id)
	_markers.setup(discovered, _player_position, has_player, location_id)
	_center_button.disabled = not has_player
	(_map_texture.material as ShaderMaterial).set_shader_parameter(
		&"reveal_map", _create_reveal_map(discovered, has_player))
	_hint_label.text = WorldViewRules.get_text("hint").format({
		"up": ControlSettings.get_key_name("move_up"),
		"left": ControlSettings.get_key_name("move_left"),
		"down": ControlSettings.get_key_name("move_down"),
		"right": ControlSettings.get_key_name("move_right"),
		"center": ControlSettings.get_key_name("interact"),
		"close": ControlSettings.get_key_name("cancel"),
		"zoom_in": WorldViewRules.get_text("zoom_in"),
		"zoom_out": WorldViewRules.get_text("zoom_out"),
	})
	_is_dragging = false
	_zoom = WorldViewRules.get_view_value("start_zoom", 1.0)
	show()
	# Tombol di layar hanya untuk mouse, jadi tombol arah selalu menggeser peta.
	var focused: Control = get_viewport().gui_get_focus_owner()
	if focused != null:
		focused.release_focus()
	_center_on_player()


func close() -> void:
	hide()
	closed.emit()


# --- Pandangan ---

func _center_on_player() -> void:
	_center = _player_position
	_refresh_view()


## `focus` = titik di layar yang tetap di tempatnya; bawaannya tengah layar.
func _zoom_by(steps: int, focus: Vector2 = _viewport.size * 0.5) -> void:
	var anchor: Vector2 = _to_world(focus)
	_zoom = clampf(
		_zoom * pow(WorldViewRules.get_view_value("zoom_step", 1.25), steps),
		1.0, WorldViewRules.get_view_value("maximum_zoom", 4.0))
	_center += anchor - _to_world(focus)
	_refresh_view()


## Piksel layar tiap unit dunia. Pada zoom 1 peta memenuhi layar tanpa sisi kosong.
func _get_scale() -> float:
	var fitted: Vector2 = _viewport.size / _map_rect.size
	return maxf(maxf(fitted.x, fitted.y), 0.01) * _zoom


func _to_world(point: Vector2) -> Vector2:
	return _center + (point - _viewport.size * 0.5) / _get_scale()


func _refresh_view() -> void:
	var scale_now: float = _get_scale()
	var half: Vector2 = _viewport.size * 0.5 / scale_now
	_center = _center.clamp(_map_rect.position + half, (_map_rect.end - half).max(
		_map_rect.position + half))
	var origin: Vector2 = _viewport.size * 0.5 + (_map_rect.position - _center) * scale_now
	_map_texture.position = origin.round()
	_map_texture.size = _map_rect.size * scale_now
	_markers.show_view(_map_rect.position, _map_texture.position, scale_now, _zoom)
	_zoom_out_button.disabled = _zoom <= 1.0
	_zoom_in_button.disabled = _zoom >= WorldViewRules.get_view_value("maximum_zoom", 4.0)


# --- Wilayah yang sudah dijelajahi ---

## Peta terang gelap kabut: putih = terlihat. Dibuat sekali tiap layar ini dibuka.
func _create_reveal_map(discovered: Array[String], has_player: bool) -> ImageTexture:
	var cells: Vector2i = Vector2i((_map_rect.size * FOG_CELLS_PER_UNIT).ceil())
	var values: PackedByteArray = []
	values.resize(cells.x * cells.y)
	var locations: Dictionary = WorldViewRules.get_section("locations")
	for location_id: String in discovered:
		var spot: Vector2 = WorldViewRules.get_location_position(location_id)
		_reveal(values, cells, spot, spot, DataManager.read_float(
			DataManager.read_dict(locations, location_id), "radius", 12.0))
	var trail_radius: float = WorldViewRules.get_view_value("trail_reveal_radius", 8.0)
	if has_player:
		_reveal(values, cells, _player_position, _player_position, trail_radius)
	for entry: Variant in DataManager.read_array(WorldViewRules.get_section("trails"), "list"):
		var trail: Dictionary = entry if entry is Dictionary else {}
		if WorldViewRules.is_open(trail, "condition"):
			_reveal_line(values, cells, WorldViewRules.read_points(trail, "points"), trail_radius)
	var rivers: Dictionary = WorldViewRules.get_section("rivers")
	if WorldViewRules.is_open(rivers, "reveal"):
		var river_radius: float = WorldViewRules.get_view_value("river_reveal_radius", 7.0)
		for entry: Variant in DataManager.read_array(rivers, "list"):
			var river_id: String = DataManager.read_string(entry as Dictionary, "river", "")
			for line: PackedVector2Array in [
					WorldViewRules.get_river_line(river_id), WorldViewRules.get_sea_line(river_id)]:
				_reveal_line(values, cells, line, river_radius)
	return ImageTexture.create_from_image(
		Image.create_from_data(cells.x, cells.y, false, Image.FORMAT_L8, values))


func _reveal_line(
		values: PackedByteArray, cells: Vector2i, line: PackedVector2Array, radius: float) -> void:
	for index: int in range(1, line.size()):
		_reveal(values, cells, line[index - 1], line[index], radius)


func _reveal(
		values: PackedByteArray, cells: Vector2i, from: Vector2, to: Vector2, radius: float) -> void:
	var reach: Vector2 = Vector2.ONE * (radius + FOG_SOFTNESS)
	var first: Vector2i = Vector2i(
		(from.min(to) - reach - _map_rect.position) * FOG_CELLS_PER_UNIT).clamp(
			Vector2i.ZERO, cells - Vector2i.ONE)
	var last: Vector2i = Vector2i(
		(from.max(to) + reach - _map_rect.position) * FOG_CELLS_PER_UNIT).clamp(
			Vector2i.ZERO, cells - Vector2i.ONE)
	for y: int in range(first.y, last.y + 1):
		for x: int in range(first.x, last.x + 1):
			var spot: Vector2 = (
				_map_rect.position + (Vector2(x, y) + Vector2(0.5, 0.5)) / FOG_CELLS_PER_UNIT)
			var distance: float = spot.distance_to(Geometry2D.get_closest_point_to_segment(spot, from, to))
			var value: int = int(255.0 * (1.0 - smoothstep(radius, radius + FOG_SOFTNESS, distance)))
			var index: int = y * cells.x + x
			values[index] = maxi(values[index], value)


func _load_texture(path: String, fallback_size: Vector2i) -> Texture2D:
	var texture: Texture2D = TextureFallback.load_texture(path)
	if texture != null:
		return texture
	push_warning("WorldMapUI: '%s' belum ada, memakai gambar polos." % path)
	var image: Image = Image.create_empty(
		maxi(fallback_size.x, 1), maxi(fallback_size.y, 1), false, Image.FORMAT_RGBA8)
	image.fill(FALLBACK_COLOR)
	return ImageTexture.create_from_image(image)


func _on_viewport_gui_input(event: InputEvent) -> void:
	var button: InputEventMouseButton = event as InputEventMouseButton
	var motion: InputEventMouseMotion = event as InputEventMouseMotion
	if button != null:
		if button.button_index == MOUSE_BUTTON_LEFT:
			_is_dragging = button.pressed
		elif button.pressed and button.button_index == MOUSE_BUTTON_WHEEL_UP:
			_zoom_by(1, button.position)
		elif button.pressed and button.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			_zoom_by(-1, button.position)
	elif motion != null and _is_dragging:
		_center -= motion.relative / _get_scale()
		_refresh_view()
