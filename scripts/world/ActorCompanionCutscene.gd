class_name ActorCompanionCutscene
extends FieldCutscene
## Satu pemeran menemani tokoh lain yang diam di tempat (mis. Fenn dan Lyra di perkemahan).

enum Act {
	## Pemeran masuk dari `enter_offset`-nya, lalu berhenti di sisi `companion` yang paling lapang.
	APPROACH,
	## Pemeran duduk di tanah di tempatnya sekarang sampai dialog selesai.
	SIT,
}

@export var act: Act = Act.APPROACH
@export var actor: DialogueActor
@export var companion: Node3D
@export var player: PlayerController3D
@export_range(0.2, 4.0, 0.1, "suffix:m/s") var walk_speed: float = 1.6
## Tempat berdiri di sekitar `companion`, dari yang diutamakan.
@export var spots: Array[Vector3] = [
	Vector3(0.7, 0.0, 0.12), Vector3(-0.7, 0.0, 0.12), Vector3(0.45, 0.0, 0.6), Vector3(-0.45, 0.0, 0.6),
]
## Jarak minimal ke orang lain supaya sebuah tempat dianggap lapang.
@export_range(0.1, 2.0, 0.05, "suffix:m") var clearance: float = 0.6
## Tinggi pinggul dari tanah saat duduk.
@export_range(0.0, 0.5, 0.01, "suffix:m") var seat_height: float = 0.06


func _play() -> void:
	match act:
		Act.APPROACH:
			actor.appear_at(actor.get_stage_position() + actor.enter_offset)
			await _wait(0.4)
			await actor.run_to(_find_spot(), walk_speed)
			await _wait(0.2)
		Act.SIT:
			await _wait(0.3)
			actor.sit(seat_height)
			await _wait(0.8)


## Tempat pertama yang lapang; bila semuanya sesak, yang paling jauh dari orang lain.
func _find_spot() -> Vector3:
	var best: Vector3 = companion.global_position + spots[0]
	var best_distance: float = -1.0
	for spot: Vector3 in spots:
		var place: Vector3 = companion.global_position + spot
		var distance: float = _get_nearest_distance(place)
		if distance >= clearance:
			return place
		if distance > best_distance:
			best_distance = distance
			best = place
	return best


func _get_nearest_distance(place: Vector3) -> float:
	var nearest: float = player.global_position.distance_to(place)
	for other: Node in get_tree().get_nodes_in_group(PartyStage.CAST_GROUP):
		var body: Node3D = other as Node3D
		if body != null and body.visible and body != actor and body != companion:
			nearest = minf(nearest, body.global_position.distance_to(place))
	return nearest
