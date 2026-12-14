class_name RiverCrossing
extends VoyageCutscene
## Penyeberangan singkat lewat sungai antara dermaga Brindle dan Misstown di World Map, dua arah.
##
## Dermaga tujuannya adalah titik masuk yang diminta LocationPortal3D (`spawn_id` di `destinations`
## milik dermaga asal, lihat `maps.json`). Kapal melaju ke kiri bila menuju `downstream_spawn_id`,
## selain itu ke kanan.

@export var downstream_spawn_id: String = "river_dock_misstown"


func _ready() -> void:
	var requested: String = SceneFlow.get_spawn_id()
	if not requested.is_empty():
		spawn_id = requested
	if spawn_id != downstream_spawn_id:
		_face_upstream()
	super()


## Susunan di geladak dibuat untuk haluan ke kiri; dibalik supaya awak tetap di depan layar kapal.
func _face_upstream() -> void:
	_heading = Vector3.RIGHT
	crew_facing = CharacterSprite3D.Facing.RIGHT
	var deck: Array[Node] = _crew.get_children()
	deck.append_array(_ship.find_children("Foam*", "CPUParticles3D", false, false))
	deck.append(_helm)
	for node: Node3D in deck:
		node.position.z *= -1.0
