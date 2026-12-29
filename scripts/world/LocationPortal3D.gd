class_name LocationPortal3D
extends Area3D
## Titik masuk kota atau wilayah di World Map. Namanya muncul saat pemain mendekat, dan pemain masuk
## begitu menginjaknya.
##
## Nama, tujuan, dan pesan terkuncinya dari `locations` milik World Map yang memuatnya di `maps.json`.
## Tujuan pertama yang `condition`-nya terpenuhi yang dipakai.

const LABEL_FADE_SECONDS: float = 0.25
## Jarak aman dari titik masuk saat pemain kembali, agar tidak langsung masuk lagi.
const RETURN_DISTANCE: float = 1.5

@export var location_id: String = ""
## Titik kembali tetap dari titik masuk ini, mis. tepat di depan gerbang. Panjangnya minimal
## `RETURN_DISTANCE`. Nol = di arah datangnya pemain.
@export var return_offset: Vector3 = Vector3.ZERO
## Titik masuk ini tidak ada sama sekali (nama dan pemicunya mati) sebelum flag ini menyala;
## kosong = selalu ada. Untuk kota yang terlihat tetapi terkunci, pakai `destinations` saja.
@export var required_flag: String = ""

var _label_tween: Tween

@onready var _label: Label3D = %NameLabel
@onready var _near_area: Area3D = %NearArea


func _ready() -> void:
	_label.text = DataManager.read_string(_get_location(), "display_name", location_id)
	_label.modulate.a = 0.0
	_label.outline_modulate.a = 0.0
	body_entered.connect(_on_body_entered)
	_near_area.body_entered.connect(_on_near_area_body_entered)
	_near_area.body_exited.connect(_on_near_area_body_exited)
	if not required_flag.is_empty():
		EventBus.flag_changed.connect(_on_event_bus_flag_changed)
		_refresh_presence()


func _refresh_presence() -> void:
	var is_present: bool = GameState.get_flag(required_flag)
	visible = is_present
	set_deferred(&"monitoring", is_present)
	_near_area.set_deferred(&"monitoring", is_present)


func _get_location() -> Dictionary:
	return DataManager.read_dict(DataManager.read_dict(
		DataManager.get_entry("maps", WorldMap.find_map_id(self)), "locations"), location_id)


## Tujuan yang terbuka sekarang; `{}` bila lokasi ini masih terkunci.
func _get_destination() -> Dictionary:
	for entry: Variant in DataManager.read_array(_get_location(), "destinations"):
		var destination: Dictionary = entry if entry is Dictionary else {}
		if (
				not destination.has("condition")
				or GameState.is_condition_met(DataManager.read_dict(destination, "condition"))):
			return destination
	return {}


## Dermaga perahu bebas (`ferry_dock`) menyebut syarat perahu yang belum terpenuhi (lihat
## FerryRules); lokasi lain memakai `locked_notice`.
func _get_locked_notice() -> String:
	var location: Dictionary = _get_location()
	if (
			location.has("ferry_dock") and DataManager.read_bool(location, "ferry_dock", false)
			and FerryRules.should_explain() and not FerryRules.is_open()):
		return FerryRules.get_blocked_notice()
	# Alasan yang berganti menurut cerita (`locked_notices`: `condition` dan `key`); yang pertama terpenuhi dipakai.
	for entry: Variant in location.get("locked_notices", []):
		var notice: Dictionary = entry if entry is Dictionary else {}
		if WorldViewRules.is_open(notice, "condition"):
			return DataManager.read_string(notice, "key", "")
	return DataManager.read_optional_string(location, "locked_notice")


## Titik kembali: `return_offset`, atau di arah datangnya pemain, sedikit di luar titik masuk.
func _get_return_position(player_position: Vector3) -> Vector3:
	if not return_offset.is_zero_approx():
		return global_position + return_offset
	var direction: Vector3 = player_position - global_position
	direction.y = 0.0
	if direction.is_zero_approx():
		direction = Vector3.BACK
	return global_position + direction.normalized() * RETURN_DISTANCE


func _fade_label(alpha: float) -> void:
	if _label_tween != null:
		_label_tween.kill()
	_label_tween = create_tween().set_parallel()
	_label_tween.tween_property(_label, "modulate:a", alpha, LABEL_FADE_SECONDS)
	_label_tween.tween_property(_label, "outline_modulate:a", alpha, LABEL_FADE_SECONDS)


func _on_body_entered(body: Node3D) -> void:
	if not body is PlayerController3D:
		return
	var destination: Dictionary = _get_destination()
	if destination.is_empty():
		EventBus.field_notice_requested.emit(_get_locked_notice(), {})
		return
	GameState.remember_world_position(location_id, _get_return_position(body.global_position))
	EventBus.scene_change_requested.emit(
		DataManager.read_string(destination, "scene_path", ""),
		DataManager.read_optional_string(destination, "spawn_id"))


func _on_event_bus_flag_changed(flag_name: String, _value: bool) -> void:
	if flag_name == required_flag:
		_refresh_presence()


func _on_near_area_body_entered(body: Node3D) -> void:
	if body is PlayerController3D:
		_fade_label(1.0)


func _on_near_area_body_exited(body: Node3D) -> void:
	if body is PlayerController3D:
		_fade_label(0.0)
