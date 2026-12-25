class_name TextureFallback
extends RefCounted
## Memuat tekstur dari `assets/`; bila file belum ada, membuat placeholder berwarna
## agar game tetap bisa dijalankan tanpa null error.
##
## `PlaceholderTexture2D` bawaan Godot hanya menyimpan ukuran dan tidak menggambar warna,
## sehingga placeholder di sini berupa `ImageTexture` yang digambar secara prosedural
## dengan layout grid yang sama persis dengan spritesheet asli.

const DEFAULT_EMOTION: String = "neutral"
## Sama dengan akhiran normal map di `assets/textures/` (`tex_{nama}_n.png`).
const NORMAL_MAP_SUFFIX: String = "_n"
const CLOTHES_MASK_SUFFIX: String = "_clothes"
## Sheet recolor -> sheet yang normal map-nya dipinjam, hasil `tools/build_sprite_normals.py`.
const NORMAL_MAP_TABLE: String = "sprite_normals"
const PORTRAIT_SIZE: Vector2i = Vector2i(512, 512)

## Format gambar yang dicari untuk potret, urut prioritas.
const _PORTRAIT_EXTENSIONS: Array[String] = ["png", "webp", "jpg", "jpeg"]
## Hijau melebihi merah dan biru sebanyak ini (0-255) dianggap latar #00FF00; sama dengan titik
## tengah `key_out_green()` di `tools/build_sprite_sheets.py`.
const _CHROMA_EXCESS: int = 70
## Sisa rona hijau yang dibiarkan di tepi badan, dan lebar tepi yang dibersihkan (piksel).
const _SPILL_EXCESS: int = 8
const _SPILL_REACH: int = 2
const _OUTLINE_DARKEN: float = 0.55
const _PORTRAIT_BACKGROUND_DARKEN: float = 0.6
## Warna latar placeholder potret agar pergantian emosi tetap terlihat tanpa gambar asli.
const _EMOTION_COLORS: Dictionary[String, Color] = {
	"neutral": Color(0.55, 0.6, 0.65),
	"angry": Color(0.85, 0.2, 0.15),
	"sad": Color(0.25, 0.4, 0.85),
	"surprised": Color(0.7, 0.35, 0.85),
	"happy": Color(0.95, 0.75, 0.2),
}


## Sheet yang latarnya sudah diperiksa: path -> hasil pembersihannya, atau `null` bila memang bersih.
static var _chroma_checks: Dictionary[String, Texture2D] = {}


## Memuat Texture2D dari path, atau `null` jika path kosong/file belum ada.
static func load_texture(path: String) -> Texture2D:
	if path.is_empty() or not ResourceLoader.exists(path):
		return null
	return ResourceLoader.load(path) as Texture2D


## Memuat spritesheet `columns` x `rows` frame; fallback ke placeholder bila belum ada.
## Baris ke-i placeholder menghadap arah `Vector2.DOWN` diputar `i * TAU / rows`
## (urutan: bawah, bawah-kiri, kiri, atas-kiri, atas, atas-kanan, kanan, bawah-kanan).
## Sheet yang masih berlatar hijau dibersihkan dulu; lihat `_remove_chroma()`.
## `frame_size` hanya untuk placeholder dan sheet berlatar hijau: ukuran frame sheet yang sudah jadi
## dibaca dari gambarnya (`get_frame_size()`), jadi sheet 128 dan 256 px bisa dipakai bersamaan.
static func load_sprite_sheet(
		path: String, frame_size: Vector2i, columns: int, rows: int, color: Color) -> Texture2D:
	var expected_size: Vector2i = Vector2i(frame_size.x * columns, frame_size.y * rows)
	var texture: Texture2D = load_texture(path)
	if texture != null:
		texture = _remove_chroma(path, texture, expected_size)
		if texture.get_width() * rows != texture.get_height() * columns:
			push_warning("TextureFallback: %s berukuran %s, framenya tidak persegi untuk susunan %dx%d." % [
				path, Vector2i(texture.get_size()), columns, rows])
		return texture
	push_warning("TextureFallback: '%s' belum ada, memakai placeholder." % path)
	return create_placeholder_sheet(frame_size, columns, rows, color)


static func get_frame_size(sheet: Texture2D, columns: int) -> int:
	return sheet.get_width() / columns


## Normal map opsional sebuah sheet: file bernama sama dengan akhiran `NORMAL_MAP_SUFFIX`, atau milik
## sheet lain yang siluetnya sama (recolor) menurut `NORMAL_MAP_TABLE`. `null` bila normal map atau
## sheet-nya sendiri belum ada, tanpa peringatan karena keduanya boleh kosong.
static func load_normal_map(sheet_path: String) -> Texture2D:
	if sheet_path.is_empty() or not ResourceLoader.exists(sheet_path):
		return null
	var sheet_name: String = sheet_path.get_file().get_basename()
	if DataManager.has_entry(NORMAL_MAP_TABLE, sheet_name):
		sheet_path = DataManager.read_string(
			DataManager.get_entry(NORMAL_MAP_TABLE, sheet_name), "sheet", sheet_path)
	return load_texture("%s%s.%s" % [
		sheet_path.get_basename(), NORMAL_MAP_SUFFIX, sheet_path.get_extension()])


## Peta kain sebuah sheet (`tools/build_clothes_masks.py`), atau `null` bila bajunya tidak berganti warna.
static func load_clothes_mask(sheet_path: String) -> Texture2D:
	return load_texture("%s%s.%s" % [
		sheet_path.get_basename(), CLOTHES_MASK_SUFFIX, sheet_path.get_extension()])


## Memuat potret dari entri `characters.json`: `{portrait_prefix}_{emotion}` dengan salah satu
## `_PORTRAIT_EXTENSIONS`. Bila belum ada, mencoba `DEFAULT_EMOTION`, lalu placeholder dengan
## warna latar sesuai emosi.
static func load_portrait(character: Dictionary, emotion: String = DEFAULT_EMOTION) -> Texture2D:
	var prefix: String = DataManager.read_string(
		DataManager.read_dict(character, "assets"), "portrait_prefix", "")
	var texture: Texture2D = _find_portrait(prefix, emotion)
	if texture != null:
		return texture
	texture = _find_portrait(prefix, DEFAULT_EMOTION)
	if texture != null:
		push_warning("TextureFallback: potret '%s_%s' belum ada, memakai emosi '%s'." % [
			prefix, emotion, DEFAULT_EMOTION])
		return texture
	push_warning("TextureFallback: potret '%s_%s' belum ada, memakai placeholder." % [prefix, emotion])
	var color: Color = Color.SLATE_GRAY
	if character.has("field_sprite"):
		color = DataManager.read_color(
			DataManager.read_dict(character, "field_sprite"), "placeholder_color", color)
	return create_placeholder_portrait(PORTRAIT_SIZE, color, _EMOTION_COLORS.get(emotion, color))


static func create_placeholder_sheet(
		frame_size: Vector2i, columns: int, rows: int, color: Color) -> ImageTexture:
	var image: Image = Image.create_empty(
		frame_size.x * columns, frame_size.y * rows, false, Image.FORMAT_RGBA8)
	var outline: Color = color.darkened(_OUTLINE_DARKEN)
	var unit: float = maxf(1.0, floorf(frame_size.y / 32.0))
	var radii: Vector2 = Vector2(frame_size.x * 0.28, frame_size.y * 0.36)
	for row: int in rows:
		var facing_direction: Vector2 = Vector2.DOWN.rotated(row * TAU / rows)
		for column: int in columns:
			# Frame ganjil sedikit terangkat agar animasi jalan terlihat "memantul".
			var bob: float = (column % 2) * unit * 2.0
			var cell_origin: Vector2 = Vector2(column * frame_size.x, row * frame_size.y)
			var center: Vector2 = cell_origin + Vector2(frame_size.x * 0.5, frame_size.y * 0.6 - bob)
			_fill_ellipse(image, center, radii + Vector2(unit, unit), outline)
			_fill_ellipse(image, center, radii, color)
			# Penanda arah hadap: "mata" putih dengan pupil di sisi arah gerak.
			var eye_center: Vector2 = center + facing_direction * radii * 0.55
			_fill_ellipse(image, eye_center, Vector2(unit * 3.0, unit * 3.0), Color.WHITE)
			_fill_ellipse(image, eye_center + facing_direction * unit * 1.5,
				Vector2(unit * 1.5, unit * 1.5), outline)
	return ImageTexture.create_from_image(image)


static func create_placeholder_portrait(
		size: Vector2i, color: Color, background: Color) -> ImageTexture:
	var image: Image = Image.create_empty(size.x, size.y, false, Image.FORMAT_RGBA8)
	image.fill(background.darkened(_PORTRAIT_BACKGROUND_DARKEN))
	var center: Vector2 = Vector2(size.x * 0.5, size.y * 0.45)
	_fill_ellipse(image, Vector2(size.x * 0.5, size.y * 1.05), Vector2(size.x * 0.42, size.y * 0.4), color)
	_fill_ellipse(image, center, Vector2(size.x * 0.24, size.y * 0.28), color.lightened(0.25))
	return ImageTexture.create_from_image(image)


## Pengaman untuk sheet yang dipasang tanpa melewati `tools/build_sprite_sheets.py`: latar #00FF00
## dijadikan tembus pandang dan ukurannya disesuaikan ke `expected_size`. Hasil skrip tetap lebih
## rapi karena juga meratakan telapak kaki. Tiap file hanya diperiksa sekali.
static func _remove_chroma(path: String, texture: Texture2D, expected_size: Vector2i) -> Texture2D:
	if not _chroma_checks.has(path):
		_chroma_checks[path] = null
		var image: Image = texture.get_image()
		if image != null and not image.is_empty() and _has_chroma_background(image):
			push_warning(
				"TextureFallback: '%s' masih berlatar hijau. Jalankan tools/build_sprite_sheets.py."
				% path)
			_chroma_checks[path] = _key_out_chroma(image, expected_size)
	var cleaned: Texture2D = _chroma_checks[path]
	return texture if cleaned == null else cleaned


## `true` bila keempat sudut gambarnya hijau padat.
static func _has_chroma_background(image: Image) -> bool:
	if image.is_compressed() and image.decompress() != OK:
		return false
	var last: Vector2i = image.get_size() - Vector2i.ONE
	for corner: Vector2i in [Vector2i.ZERO, Vector2i(last.x, 0), Vector2i(0, last.y), last]:
		var color: Color = image.get_pixelv(corner)
		if color.a < 0.5 or color.g8 - maxi(color.r8, color.b8) < _CHROMA_EXCESS:
			return false
	return true


static func _key_out_chroma(source: Image, size: Vector2i) -> ImageTexture:
	var image: Image = source.duplicate()
	image.clear_mipmaps()
	image.convert(Image.FORMAT_RGBA8)
	if image.get_size() != size:
		image.resize(size.x, size.y, Image.INTERPOLATE_NEAREST)
	var pixels: PackedByteArray = image.get_data()
	var edges: PackedInt32Array = []
	for index: int in range(0, pixels.size(), 4):
		var excess: int = pixels[index + 1] - maxi(pixels[index], pixels[index + 2])
		if excess >= _CHROMA_EXCESS:
			pixels[index + 3] = 0
		elif excess > _SPILL_EXCESS:
			edges.append(index)
	# Hanya tepi yang dekat latar yang dikurangi hijaunya; hijau di dalam badan dibiarkan.
	for index: int in edges:
		if _is_near_transparent(pixels, index / 4, size):
			pixels[index + 1] = maxi(pixels[index], pixels[index + 2]) + _SPILL_EXCESS
	return ImageTexture.create_from_image(
		Image.create_from_data(size.x, size.y, false, Image.FORMAT_RGBA8, pixels))


static func _is_near_transparent(pixels: PackedByteArray, pixel: int, size: Vector2i) -> bool:
	var x: int = pixel % size.x
	var y: int = pixel / size.x
	for near_y: int in range(maxi(0, y - _SPILL_REACH), mini(size.y, y + _SPILL_REACH + 1)):
		for near_x: int in range(maxi(0, x - _SPILL_REACH), mini(size.x, x + _SPILL_REACH + 1)):
			if pixels[(near_y * size.x + near_x) * 4 + 3] == 0:
				return true
	return false


static func _find_portrait(prefix: String, emotion: String) -> Texture2D:
	for extension: String in _PORTRAIT_EXTENSIONS:
		var texture: Texture2D = load_texture("%s_%s.%s" % [prefix, emotion, extension])
		if texture != null:
			return texture
	return null


static func _fill_ellipse(image: Image, center: Vector2, radii: Vector2, color: Color) -> void:
	if radii.x <= 0.0 or radii.y <= 0.0:
		return
	for y: int in range(floori(center.y - radii.y), ceili(center.y + radii.y) + 1):
		var t: float = (y + 0.5 - center.y) / radii.y
		if absf(t) > 1.0:
			continue
		var half_width: float = radii.x * sqrt(1.0 - t * t)
		var left: int = roundi(center.x - half_width)
		var right: int = roundi(center.x + half_width)
		if right > left:
			# fill_rect memotong otomatis ke batas image.
			image.fill_rect(Rect2i(left, y, right - left, 1), color)
