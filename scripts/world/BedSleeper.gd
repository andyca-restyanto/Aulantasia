class_name BedSleeper
extends Node3D
## Karakter pemain yang masih tidur di kasur sampai aksi dialog `wake_up_from_bed`. Ia bangun dalam
## tiga langkah: duduk sambil menyingkap selimut, bergeser ke tepi kasur, lalu melompat turun ke
## posisi pemain. Selesainya diumumkan lewat `EventBus.cutscene_action_completed`.
##
## Letakkan node ini di titik telapak kaki di atas kasur. `%Pivot` dimiringkan sekitar -45 derajat
## (bukan rata dengan kasur) supaya badannya tidak tampak pipih dari kamera HD-2D.
## Pemain disembunyikan dan dikunci selama tidur; posisinya dari `player_spawn` map. Ia tetap di sana
## selama animasi agar kamera tidak ikut bergerak.

## `type` aksi dialog yang dijalankan node ini.
const ACTION_TYPE: String = "wake_up_from_bed"

## Selimut yang titik asalnya di ujung kaki kasur, supaya terlipat ke arah sana saat dipendekkan.
@export var blanket: Node3D
@export var player: PlayerController3D
## Setelah flag ini menyala, kasurnya kosong dan selimutnya terlipat.
@export var blocked_by_flag: String = ""

@export_group("Langkah 1: duduk")
@export_range(0.1, 5.0, 0.05, "suffix:s") var sit_seconds: float = 0.4
## Skala selimut setelah terlipat di ujung bawah kasur.
@export var folded_scale: Vector3 = Vector3(1.0, 0.75, 0.35)
## Telapak kaki saat duduk, relatif terhadap node ini. Di bawah permukaan kasur, jadi kakinya
## tertutup dan badannya tampak duduk.
@export var sit_position: Vector3 = Vector3(0.0, -0.28, -0.35)

@export_group("Langkah 2: ke tepi kasur")
@export_range(0.1, 5.0, 0.05, "suffix:s") var slide_seconds: float = 0.45
@export var edge_position: Vector3 = Vector3(0.5, -0.24, -0.2)

@export_group("Langkah 3: turun")
@export_range(0.1, 5.0, 0.05, "suffix:s") var hop_seconds: float = 0.4
@export_range(0.0, 1.0, 0.05) var hop_height: float = 0.3

@onready var _pivot: Node3D = %Pivot
@onready var _sprite: CharacterSprite3D = %Sprite
@onready var _shadow: BlobShadow = %BlobShadow


func _ready() -> void:
	hide()
	_set_shadow_active(false)
	EventBus.map_entered.connect(_on_event_bus_map_entered, CONNECT_ONE_SHOT)


func _lie_down() -> void:
	_sprite.faces_camera = false
	_sprite.setup(DataManager.get_character(player.character_id))
	_sprite.show_idle(CharacterSprite3D.Facing.DOWN)
	player.is_controllable = false
	player.hide()
	show()
	EventBus.wake_up_requested.connect(_wake_up, CONNECT_ONE_SHOT)


func _wake_up() -> void:
	var tween: Tween = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(blanket, "scale", folded_scale, sit_seconds)
	tween.parallel().tween_property(_pivot, "rotation:x", 0.0, sit_seconds)
	tween.parallel().tween_property(_pivot, "position", sit_position, sit_seconds)

	tween.tween_callback(_sprite.show_idle.bind(CharacterSprite3D.Facing.RIGHT))
	tween.tween_property(_pivot, "position", edge_position, slide_seconds)

	tween.tween_callback(_start_hop)
	tween.tween_method(
		_hop.bind(edge_position, to_local(player.global_position)), 0.0, 1.0, hop_seconds
		).set_trans(Tween.TRANS_LINEAR)
	tween.tween_callback(_finish)


## Bayangannya menunggu di titik mendarat dan membesar saat karakternya mendekat.
func _start_hop() -> void:
	_shadow.global_position = player.global_position
	_set_shadow_active(true)


func _hop(progress: float, from: Vector3, to: Vector3) -> void:
	_pivot.position = from.lerp(to, progress) + Vector3.UP * sin(progress * PI) * hop_height


## Mulai dari sini yang tampil adalah pemain yang sebenarnya, dalam pose berdiri.
func _finish() -> void:
	hide()
	_set_shadow_active(false)
	player.look(CharacterSprite3D.Facing.RIGHT)
	player.show()
	player.is_controllable = true
	EventBus.cutscene_action_completed.emit(ACTION_TYPE)


## BlobShadow mengatur `visible`-nya sendiri selama diproses.
func _set_shadow_active(is_active: bool) -> void:
	_shadow.set_process(is_active)
	_shadow.visible = is_active


## Dipancarkan setelah pemain ditempatkan dan disiapkan map.
func _on_event_bus_map_entered(_map_id: String, _display_name: String) -> void:
	if GameState.get_flag(blocked_by_flag):
		blanket.scale = folded_scale
	else:
		_lie_down()
