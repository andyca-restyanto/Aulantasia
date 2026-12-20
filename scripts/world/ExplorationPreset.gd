class_name ExplorationPreset
extends Resource
## Gaya sinematik satu jenis area (kamera, cahaya, warna, dan sprite) untuk ExplorationDirector.
##
## Semua nilainya relatif terhadap setelan scene peta, jadi warna khas tiap kota tetap terjaga dan
## preset kosong (semua nilai awal di bawah) tidak mengubah apa pun. Satu peta bisa mengganti
## sebagian nilainya lewat `overrides` di `exploration.json`.

@export_group("Kamera")
## Pengali jarak kamera; di atas 1 = lebih jauh.
@export_range(0.5, 2.0, 0.01) var zoom: float = 1.0
## Ditambahkan ke kemiringan kamera; negatif = lebih rendah, lebih banyak latar yang terlihat.
@export_range(-12.0, 12.0, 0.5, "suffix:°") var tilt_offset: float = 0.0
@export_range(0.0, 30.0, 0.1) var follow_smoothing: float = 6.0
## Kamera mendahului pemain sejauh ini saat ia berlari penuh.
@export_range(0.0, 5.0, 0.05) var look_ahead_distance: float = 0.0
@export_range(0.1, 10.0, 0.1) var look_ahead_smoothing: float = 2.5
## Kamera maju bila titiknya masuk ke dalam dinding atau bangunan.
@export var avoids_geometry: bool = false

@export_group("Depth of Field")
@export_range(0.0, 3.0, 0.05) var blur_scale: float = 1.0
## Tambahan jarak tajam di belakang pemain.
@export_range(-2.0, 20.0, 0.1) var extra_focus: float = 0.0

@export_group("Matahari dan Ambient")
@export_range(0.0, 3.0, 0.01) var sun_energy_scale: float = 1.0
@export var sun_tint: Color = Color.WHITE
@export_range(0.0, 1.0, 0.01) var sun_tint_weight: float = 0.0
@export_range(0.0, 3.0, 0.01) var ambient_energy_scale: float = 1.0
@export var ambient_tint: Color = Color.WHITE
@export_range(0.0, 1.0, 0.01) var ambient_tint_weight: float = 0.0

@export_group("Lampu")
## Pengali lampu berwarna hangat (obor, perapian, lentera) dan dingin (kristal, Rune).
@export_range(0.0, 3.0, 0.01) var warm_light_scale: float = 1.0
@export_range(0.0, 3.0, 0.01) var cool_light_scale: float = 1.0

@export_group("Kabut")
@export_range(0.0, 5.0, 0.05) var fog_density_scale: float = 1.0
@export var fog_tint: Color = Color.WHITE
@export_range(0.0, 1.0, 0.01) var fog_tint_weight: float = 0.0
## Kabut murah pengganti kabut volumetrik di kualitas rendah dan di Web.
@export_range(0.0, 0.1, 0.001) var simple_fog_density: float = 0.0

@export_group("Warna Akhir")
@export_range(0.5, 2.0, 0.01) var exposure_scale: float = 1.0
@export_range(0.0, 3.0, 0.05) var glow_scale: float = 1.0
@export_range(0.5, 1.5, 0.01) var contrast_scale: float = 1.0
@export_range(0.0, 2.0, 0.01) var saturation_scale: float = 1.0

@export_group("Keterbacaan Sprite")
## Pengali cahaya tepi semua sprite karakter (`character_rim_scale` di shadernya).
@export_range(0.0, 3.0, 0.05) var rim_scale: float = 1.0
## Cahaya lembut di sekitar pemain yang hanya mengenai sprite karakter; 0 = tidak ada.
@export_range(0.0, 3.0, 0.05) var fill_energy: float = 0.0
@export var fill_color: Color = Color.WHITE


## Salinan dengan sebagian nilai diganti. Kunci = nama properti di atas; warna ditulis "#rrggbb".
func with_overrides(overrides: Dictionary) -> ExplorationPreset:
	if overrides.is_empty():
		return self
	var result: ExplorationPreset = duplicate()
	for key: String in overrides:
		var current: Variant = result.get(key)
		if current is Color:
			result.set(key, DataManager.read_color(overrides, key, current))
		elif current is bool:
			result.set(key, DataManager.read_bool(overrides, key, current))
		elif current is float:
			result.set(key, DataManager.read_float(overrides, key, current))
		else:
			push_warning("ExplorationPreset: properti '%s' tidak dikenal." % key)
	return result
