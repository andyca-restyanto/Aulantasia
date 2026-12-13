class_name ActorEntranceCutscene
extends FieldCutscene
## Menunggu satu pemeran masuk ke panggung (dari `enter_offset`-nya) sebelum dialog lanjut.

@export var actor: DialogueActor


func _play() -> void:
	actor.enter()
	if actor.is_moving():
		await actor.arrived
