class_name ArrivalTrigger
extends StoryTrigger
## Pemicu adegan yang tokohnya datang lebih dulu: saat pemain masuk area, pemain berhenti dan `actor`
## berjalan lewat `path` ke tempatnya, baru kemudian dialognya dimulai.
##
## `arrived_flag` menyala begitu ia sampai. Sejak itu ia tampil sebagai NPC yang dipasang di titik
## akhirnya (`required_flag` yang sama), jadi perjalanannya tidak diulang bila dialognya dimulai lagi,
## misalnya setelah kalah bertarung.

## Kosongkan `dialogue_id` dan `enter_node_id`-nya: yang berbicara adalah NPC di titik akhir.
@export var actor: DialogueActor
## Titik-titik di dunia, dari tempat ia muncul (di luar layar atau di balik gerbang) sampai tempat
## berdirinya. Jalurnya harus kosong karena jalannya tidak memeriksa tabrakan.
@export var path: PackedVector3Array = PackedVector3Array()
@export_range(0.5, 10.0, 0.1) var walk_speed: float = 3.0
@export var arrived_flag: String = ""

var _is_arriving: bool = false


func _trigger() -> void:
	if _is_arriving:
		return
	if GameState.get_flag(arrived_flag) or actor == null or path.size() < 2:
		super()
		return
	if not _can_trigger():
		return
	var player: PlayerController3D = _find_player()
	if player == null:
		return
	_is_arriving = true
	player.is_controllable = false
	actor.appear_at(path[0])
	for index: int in range(1, path.size()):
		_look_at(player, path[index])
		await actor.run_to(path[index], walk_speed)
	GameState.set_flag(arrived_flag, true)
	actor.hide()
	super()
	player.is_controllable = true
	_is_arriving = false


func _look_at(player: PlayerController3D, point: Vector3) -> void:
	var direction: Vector3 = point - player.global_position
	player.look(CharacterSprite3D.get_facing(Vector2(direction.x, direction.z)))


func _find_player() -> PlayerController3D:
	for body: Node3D in get_overlapping_bodies():
		if body is PlayerController3D:
			return body
	return null
