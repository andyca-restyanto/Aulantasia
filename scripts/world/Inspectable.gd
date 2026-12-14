class_name Inspectable
extends Interactable
## Benda di ruangan atau peta yang bisa diperiksa pemain: memutar `dialogue_id`, biasanya satu dua
## baris narasi. Letakkan di depan bendanya; benda itu sendiri tetap milik `Props`.

@export var dialogue_id: String = ""


func interact(_player_position: Vector3) -> void:
	EventBus.dialogue_requested.emit(dialogue_id)
