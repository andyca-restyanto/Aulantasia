class_name WaitingActorBody
extends Interactable
## Badan padat dan ucapan DialogueActor yang sedang menunggu adegannya (`starts_on_stage`), supaya ia
## tidak bisa ditembus dan bisa diajak bicara seperti warga lain. Mati selama adegannya berjalan.

var _is_waiting: bool = false

@onready var _actor: DialogueActor = get_parent()
@onready var _bubble: InteractionBubble = %Bubble


func set_waiting(is_waiting: bool) -> void:
	if _is_waiting != is_waiting:
		_is_waiting = is_waiting
		_refresh_presence()


func is_available() -> bool:
	return super() and not _actor.waiting_line.is_empty()


func interact(player_position: Vector3) -> void:
	var direction: Vector3 = player_position - global_position
	_actor.get_sprite().show_idle(CharacterSprite3D.get_facing(Vector2(direction.x, direction.z)))
	EventBus.npc_line_requested.emit(_actor.npc_id, _actor.waiting_line)


func set_highlighted(is_highlighted: bool) -> void:
	_bubble.set_active(is_highlighted)


func _is_present() -> bool:
	return _is_waiting
