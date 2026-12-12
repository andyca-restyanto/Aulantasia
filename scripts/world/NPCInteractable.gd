class_name NPCInteractable
extends Interactable
## Karakter atau benda di field yang membuka dialog saat didekati.
##
## Tanpa `npc_id`, node ini berperan sebagai benda (peti, api unggun) dengan mesh anaknya sendiri.
## Tanpa `dialogue_ids`, ia hanya hiasan adegan.

## ID di `characters.json`, `enemies.json`, atau `npcs.json`.
@export var npc_id: String = ""
## Dialog pertama yang kondisinya terpenuhi akan diputar.
@export var dialogue_ids: Array[String] = []
@export var facing: CharacterSprite3D.Facing = CharacterSprite3D.Facing.DOWN

@onready var _sprite: CharacterSprite3D = %Sprite


func _ready() -> void:
	super()
	if npc_id.is_empty():
		_sprite.hide()
	else:
		_sprite.setup(DataManager.get_actor(npc_id))
		_sprite.show_idle(facing)


func is_available() -> bool:
	return super() and not _get_next_dialogue().is_empty()


func interact(player_position: Vector3) -> void:
	if not npc_id.is_empty():
		var direction: Vector3 = player_position - global_position
		_sprite.show_idle(CharacterSprite3D.get_facing(Vector2(direction.x, direction.z)))
	EventBus.dialogue_requested.emit(_get_next_dialogue())


func _get_next_dialogue() -> String:
	for dialogue_id: String in dialogue_ids:
		if GameState.can_trigger_dialogue(dialogue_id):
			return dialogue_id
	return ""
