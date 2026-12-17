class_name SlidingPropCutscene
extends FieldCutscene
## Benda berat yang bergeser dan tetap di tempat barunya: rak buku di depan pintu rahasia, jeruji
## pintu air yang terangkat. Kamera bergetar dan debunya beterbangan selama bendanya bergerak.
##
## Tabrakannya ikut bergeser bila `prop` memuat StaticBody3D. Saat peta dimuat lagi setelah
## `moved_flag` menyala, bendanya langsung berada di tempat barunya.

@export var prop: Node3D
## Geseran dari posisi awalnya, dalam ruang induk `prop`.
@export var slide_offset: Vector3 = Vector3.ZERO
@export_range(0.1, 6.0, 0.1, "suffix:s") var slide_seconds: float = 1.6
## Flag yang dinyalakan dialognya setelah adegan ini.
@export var moved_flag: String = ""
@export var sound_id: String = ""

@export_group("Getaran")
@export var camera_rig: FieldCameraRig
@export_range(0.0, 0.5, 0.01, "suffix:m") var shake_strength: float = 0.05
## Debu sekali sembur (`StepDust.tscn`).
@export var dust_scene: PackedScene


func _ready() -> void:
	super()
	if GameState.get_flag(moved_flag):
		prop.position += slide_offset


func _play() -> void:
	if not sound_id.is_empty():
		AudioManager.play_sfx(sound_id)
	if camera_rig != null:
		camera_rig.shake(shake_strength, slide_seconds)
	_spawn_dust()
	var tween: Tween = create_tween()
	tween.tween_property(prop, "position", prop.position + slide_offset, slide_seconds).set_trans(
		Tween.TRANS_SINE)
	await tween.finished


func _spawn_dust() -> void:
	if dust_scene == null:
		return
	var dust: GPUParticles3D = dust_scene.instantiate()
	add_child(dust)
	dust.global_position = prop.global_position + Vector3(0.0, 0.08, 0.35)
	dust.finished.connect(dust.queue_free)
	dust.restart()
