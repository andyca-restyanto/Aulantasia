class_name Inspectable
extends Interactable
## Benda di ruangan atau peta yang bisa diperiksa pemain: memutar `dialogue_id`, biasanya satu dua
## baris narasi. Letakkan di depan bendanya; benda itu sendiri tetap milik `Props`.
##
## Petunjuknya hanya tampil selama `trigger_condition` dialognya terpenuhi, supaya menekan tombolnya selalu
## menghasilkan sesuatu. Benda yang perlu dijelaskan di luar masa itu memakai `Inspectable` kedua.

@export var dialogue_id: String = ""


func is_available() -> bool:
	return super() and GameState.can_trigger_dialogue(dialogue_id)


func interact(_player_position: Vector3) -> void:
	EventBus.dialogue_requested.emit(dialogue_id)
