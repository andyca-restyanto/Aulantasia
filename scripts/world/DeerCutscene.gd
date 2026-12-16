class_name DeerCutscene
extends FieldCutscene
## Adegan singkat Rusa Kabut di dialog Thalion. Selama adegannya semua orang melihat ke rusa.

enum Act {
	## Anggota party `helper_id` mendekat, dan rusa berhenti meronta.
	CALM,
	## Rusa keluar dari jerat ke `target`, lalu menoleh ke pemain.
	FREE,
	## Rusa menghampiri pemain, menempelkan moncongnya, lalu pergi ke `target` dan hilang di kabut.
	FAREWELL,
	## Rusa muncul di `start` dan berjalan ke `target`.
	ARRIVE,
	## Rusa pergi ke `target` dan hilang di kabut.
	LEAVE,
}

## Jarak badan rusa ke pemain saat moncongnya menyentuh tangan.
const TOUCH_DISTANCE: float = 0.62
const HELPER_DISTANCE: float = 0.7
const HELPER_SPEED: float = 2.2
const TOUCH_SECONDS: float = 1.3
const FADE_SECONDS: float = 1.1
## Sisi pemain yang boleh didatangi (lihat `StageHorse.find_spot_beside()`).
const TOUCH_ANGLES: Array[float] = [0.0, -35.0, 180.0, 215.0]

@export var act: Act = Act.CALM
@export var deer: MistDeer
@export var player: PlayerController3D
@export var dialogue_facing: DialogueFacing
@export var start: Marker3D
@export var target: Marker3D
@export var helper_id: String = ""
@export_range(0.2, 4.0, 0.1, "suffix:m/s") var walk_speed: float = 1.2
## Setelah LEAVE atau FAREWELL, rusa kembali sesudah sekian detik. 0 = tidak kembali.
@export_range(0.0, 60.0, 0.5, "suffix:s") var return_seconds: float = 0.0


func _play() -> void:
	dialogue_facing.focus = deer
	match act:
		Act.CALM:
			await _calm()
		Act.FREE:
			deer.take_over()
			await deer.walk_to(target.global_position, walk_speed)
			await _wait(0.35)
			await deer.look_toward(player.global_position)
		Act.FAREWELL:
			await _touch_player()
			await _leave()
		Act.ARRIVE:
			deer.appear_at(start.global_position, target.global_position)
			await deer.walk_to(target.global_position, walk_speed)
			await deer.look_toward(player.global_position)
		Act.LEAVE:
			await _leave()


func _calm() -> void:
	var helper: DialogueActor = _find_helper()
	if helper != null:
		var side: Vector3 = helper.global_position - deer.global_position
		side.y = 0.0
		await helper.run_to(
			deer.global_position + side.normalized() * HELPER_DISTANCE, HELPER_SPEED)
	deer.take_over()
	await deer.look_toward(player.global_position if helper == null else helper.global_position)
	deer.lower_head(true)
	await _wait(0.8)


func _touch_player() -> void:
	deer.take_over()
	await deer.walk_to(
		deer.find_spot_beside(player, TOUCH_DISTANCE, TOUCH_ANGLES), walk_speed)
	await deer.look_toward(player.global_position)
	await _wait(0.25)
	deer.lower_head(true)
	await _wait(TOUCH_SECONDS)
	deer.lower_head(false)
	await _wait(0.3)


## Mulai memudar sebelum sampai, jadi ia berjalan masuk ke kabut.
func _leave() -> void:
	deer.take_over()
	var distance: float = deer.global_position.distance_to(target.global_position)
	_fade_out(maxf(0.0, distance / walk_speed - FADE_SECONDS * 0.6))
	await deer.walk_to(target.global_position, walk_speed)
	await _wait(FADE_SECONDS * 0.5)
	dialogue_facing.focus = null
	if return_seconds > 0.0:
		deer.come_back(return_seconds)


func _fade_out(delay: float) -> void:
	await _wait(delay)
	deer.fade(false, FADE_SECONDS)


## Anggota party yang sedang tampil di dialog ini; `null` bila ia tidak ikut.
func _find_helper() -> DialogueActor:
	for member: Node in get_tree().get_nodes_in_group(PartyStage.CAST_GROUP):
		var actor: DialogueActor = member as DialogueActor
		if actor != null and actor.visible and actor.npc_id == helper_id:
			return actor
	return null
