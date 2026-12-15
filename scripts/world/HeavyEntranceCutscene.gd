class_name HeavyEntranceCutscene
extends FieldCutscene
## Pemeran besar yang mendobrak keluar: tanah bergetar, debu menyembur di titik awalnya
## (`enter_offset`), lalu ia melangkah berat satu per satu sampai posisi berdirinya. Tiap tapak
## menggetarkan kamera dan menerbangkan debu.
##
## Semua langkah berakhir dengan kaki tepat di tanah, jadi pose diam setelahnya menyambung tanpa
## loncatan.

@export var actor: DialogueActor
@export var camera_rig: FieldCameraRig
## Debu sekali sembur (`StepDust.tscn`).
@export var dust_scene: PackedScene
## Geseran kamera selama adegan sampai dialognya selesai, supaya pemeran terlihat utuh.
@export var camera_shift: Vector3 = Vector3.ZERO
@export_range(0.1, 3.0, 0.1, "suffix:s") var camera_seconds: float = 0.9

@export_group("Dobrakan")
@export_range(0, 6) var tremor_count: int = 2
@export_range(0.1, 2.0, 0.05, "suffix:s") var tremor_seconds: float = 0.4
@export_range(0.0, 0.5, 0.01, "suffix:m") var burst_shake: float = 0.16
## Jeda di dalam debu sebelum melangkah.
@export_range(0.0, 2.0, 0.05, "suffix:s") var burst_seconds: float = 0.55

@export_group("Langkah")
@export_range(0.2, 3.0, 0.05, "suffix:m") var step_length: float = 0.95
@export_range(0.1, 2.0, 0.02, "suffix:s") var step_seconds: float = 0.5
## Diam sejenak setelah tiap tapak; makin lama makin berat kesannya.
@export_range(0.0, 1.0, 0.01, "suffix:s") var rest_seconds: float = 0.2
@export_range(0.0, 0.5, 0.01, "suffix:m") var lift: float = 0.07
@export_range(0.0, 0.3, 0.005) var squash: float = 0.05
@export_range(0.0, 0.5, 0.01, "suffix:m") var step_shake: float = 0.06

var _base_offset: Vector3 = Vector3.ZERO
var _camera_tween: Tween


func _play() -> void:
	var stage: Vector3 = actor.get_stage_position()
	var start: Vector3 = stage + actor.enter_offset
	_shift_camera()
	for index: int in tremor_count:
		camera_rig.shake(step_shake, tremor_seconds)
		_spawn_dust(start, 0.6)
		await _wait(tremor_seconds)

	camera_rig.shake(burst_shake, burst_seconds)
	_spawn_dust(start, 1.6)
	# Debunya mengembang dulu, sehingga ia tidak muncul begitu saja.
	await _wait(0.12)
	actor.appear_at(start)
	await _wait(burst_seconds)

	var count: int = maxi(1, roundi(start.distance_to(stage) / step_length))
	for index: int in count:
		await _take_step(
			start.lerp(stage, float(index) / count), start.lerp(stage, float(index + 1) / count))
	actor.get_sprite().reset_stride()


## Mengangkat badan, maju, lalu jatuh menapak. Badannya memendek sebentar menahan beratnya.
func _take_step(from: Vector3, to: Vector3) -> void:
	var sprite: CharacterSprite3D = actor.get_sprite()
	var move: Tween = create_tween()
	move.tween_method(func(progress: float) -> void:
		# Kaki terangkat dulu baru badannya ikut maju, dan turunnya lebih cepat daripada naiknya.
		actor.global_position = from.lerp(to, smoothstep(0.15, 1.0, progress))
		var height: float = sin(pow(progress, 1.5) * PI)
		sprite.apply_weight(lift * height, -squash * 0.5 * height),
		0.0, 1.0, step_seconds)
	await move.finished

	camera_rig.shake(step_shake, rest_seconds + 0.15)
	_spawn_dust(to, 1.0)
	var settle: Tween = create_tween()
	settle.tween_method(func(amount: float) -> void:
		sprite.apply_weight(0.0, amount),
		squash, 0.0, maxf(rest_seconds, 0.05)).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	await settle.finished


func _spawn_dust(place: Vector3, size: float) -> void:
	if dust_scene == null:
		return
	var dust: GPUParticles3D = dust_scene.instantiate()
	add_child(dust)
	# Sedikit di depan kakinya supaya tidak tertutup badannya.
	dust.global_position = place + Vector3(0.0, 0.08, 0.15)
	dust.scale = Vector3.ONE * size
	dust.finished.connect(dust.queue_free)
	dust.restart()


func _shift_camera() -> void:
	if camera_shift.is_zero_approx():
		return
	_base_offset = camera_rig.target_offset
	_blend_camera(_base_offset + camera_shift)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished, CONNECT_ONE_SHOT)


func _blend_camera(offset: Vector3) -> void:
	if _camera_tween != null:
		_camera_tween.kill()
	_camera_tween = create_tween().set_trans(Tween.TRANS_SINE)
	_camera_tween.tween_property(camera_rig, "target_offset", offset, camera_seconds)


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	_blend_camera(_base_offset)
