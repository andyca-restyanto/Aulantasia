class_name DialogueActor
extends Node3D
## Pemeran yang hanya tampil selama satu dialog: masuk pada `enter_node_id`,
## pergi pada `exit_node_id` (opsional), dan selalu hilang saat dialog selesai.

## ID di `characters.json`, `monsters.json`, atau `npcs.json`.
@export var npc_id: String = ""
@export var dialogue_id: String = ""
@export var enter_node_id: String = ""
## Kosong = tetap di tempat sampai dialog selesai.
@export var exit_node_id: String = ""
## Titik awal masuk, relatif terhadap posisi node ini. Nol = langsung muncul.
@export var enter_offset: Vector3 = Vector3.ZERO
## Titik tujuan pergi, relatif terhadap posisi node ini. Nol = langsung hilang.
@export var exit_offset: Vector3 = Vector3.ZERO
@export_range(0.1, 20.0, 0.1) var move_speed: float = 3.5
## Arah hadap setelah sampai.
@export var facing: CharacterSprite3D.Facing = CharacterSprite3D.Facing.DOWN

var _destination: Vector3 = Vector3.ZERO
var _is_leaving: bool = false

@onready var _stage_position: Vector3 = position
@onready var _sprite: CharacterSprite3D = %Sprite


func _ready() -> void:
	hide()
	set_process(false)
	_sprite.setup(DataManager.get_actor(npc_id))
	EventBus.dialogue_node_shown.connect(_on_event_bus_dialogue_node_shown)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)


func _process(delta: float) -> void:
	var direction: Vector3 = _destination - position
	position = position.move_toward(_destination, move_speed * delta)
	if position.is_equal_approx(_destination):
		_stop()
		return
	var ground_direction: Vector2 = Vector2(direction.x, direction.z)
	# Gerakan tegak lurus (mis. melompat turun) tidak memakai animasi jalan.
	if ground_direction.is_zero_approx():
		_sprite.show_idle(facing)
	else:
		_sprite.advance_walk(CharacterSprite3D.get_facing(ground_direction), delta)


func _move_to(destination: Vector3) -> void:
	_destination = destination
	set_process(true)


func _stop() -> void:
	set_process(false)
	_sprite.show_idle(facing)
	if _is_leaving:
		hide()


func _on_event_bus_dialogue_node_shown(shown_dialogue_id: String, node_id: String) -> void:
	if shown_dialogue_id != dialogue_id:
		return
	if node_id == enter_node_id:
		_is_leaving = false
		position = _stage_position + enter_offset
		_sprite.show_idle(facing)
		show()
		_move_to(_stage_position)
	elif node_id == exit_node_id:
		_is_leaving = true
		_move_to(_stage_position + exit_offset)


func _on_event_bus_dialogue_finished(finished_dialogue_id: String) -> void:
	if finished_dialogue_id == dialogue_id:
		set_process(false)
		hide()
