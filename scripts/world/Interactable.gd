class_name Interactable
extends Area3D
## Dasar untuk objek di field yang bisa didekati pemain lalu dipakai dengan aksi `interact`.
##
## Objek muncul atau hilang (termasuk badan padatnya) mengikuti flag cerita.
## PlayerController3D memilih objek terdekat yang `is_available()`.

## Objek hanya ada setelah flag ini menyala; kosong = selalu.
@export var required_flag: String = ""
## Objek hilang setelah flag ini menyala; kosong = tidak pernah.
@export var blocked_by_flag: String = ""
## Kunci teks petunjuk di tabel `prompts` pada `field_text.json`.
@export var prompt_key: String = "talk"


func _ready() -> void:
	EventBus.flag_changed.connect(_on_event_bus_flag_changed)
	_refresh_presence()


func is_available() -> bool:
	return visible


func get_prompt() -> String:
	return DataManager.read_string(
		DataManager.get_entry("field_text", "prompts"), prompt_key, "").format(
			{"button": ControlSettings.get_key_name("interact")})


## Dijalankan saat pemain menekan `interact`; diisi kelas turunan.
func interact(_player_position: Vector3) -> void:
	pass


## Dipanggil saat objek ini menjadi (atau berhenti menjadi) yang dipakai bila pemain menekan
## `interact`; diisi kelas turunan.
func set_highlighted(_is_highlighted: bool) -> void:
	pass


func _is_present() -> bool:
	return (
		(required_flag.is_empty() or GameState.get_flag(required_flag))
		and (blocked_by_flag.is_empty() or not GameState.get_flag(blocked_by_flag)))


func _refresh_presence() -> void:
	visible = _is_present()
	# `owned` = false: benda yang dipasang lewat kode (StoryStageSpawner) tidak punya pemilik.
	for shape: Node in find_children("*", "CollisionShape3D", true, false):
		shape.set_deferred(&"disabled", not visible)


func _on_event_bus_flag_changed(_flag_name: String, _value: bool) -> void:
	_refresh_presence()
