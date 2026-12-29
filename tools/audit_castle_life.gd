extends Node
## Menjalankan keseharian penghuni markas (CastleLife) dan memeriksa bahwa tidak ada yang masuk ke
## benda, menutup pintu, berimpit, atau hanya diam menghadap kamera.
##
##   godot --headless --path . res://tools/audit_castle_life.tscn -- --scenes=CastleFloor1,CastleFloor2
##
## Tidak pernah menulis simpanan permainan.

const FLAGS: Array[String] = [
	"castle_hq_obtained", "castle_level_2", "castle_level_3", "castle_level_4", "castle_level_5",
	"ch3_council_exposed", "ch4_hollow_cleared", "ch4_brineport_sealed", "ch4_howlfen_siege_won",
	"ch4_mine_sealed", "ch4_completed", "ch5_gate_cleared", "ch5_amberfield_cleared",
	"ch5_willowmere_cleared", "ch5_dustmarch_cleared", "ch5_cinderhold_cleared",
	"ch5_deepanvil_cleared", "ch5_palmreach_cleared", "ch5_completed"]
const SPEED: float = 6.0
const GAME_SECONDS: float = 60.0
const SOLID_RADIUS: float = 0.15
const CROWD_GAP: float = 0.45

var _problems: int = 0


func _ready() -> void:
	_run.call_deferred()


func _run() -> void:
	var names: PackedStringArray = []
	for argument: String in OS.get_cmdline_user_args():
		if argument.begins_with("--scenes="):
			names = argument.trim_prefix("--scenes=").split(",")
	for flag: String in FLAGS:
		GameState.set_flag(flag)
	for id: String in DataManager.get_ids("characters"):
		if not CastleRules.get_post(id).is_empty():
			GameState.recruit_character(id)
	# Semua kembali ke posnya, supaya yang diperiksa sebanyak mungkin.
	for slot: int in GameState.PARTY_SIZE:
		GameState.send_to_hq_bar(slot)
	for id: String in GameState.reserve_party.duplicate():
		GameState.send_reserve_to_hq_bar(id)
	for scene_name: String in names:
		var folder: String = "castle" if scene_name.begins_with("Castle") else "world/chapter3"
		await _check("res://scenes/%s/%s.tscn" % [folder, scene_name])
	print("MASALAH %d" % _problems)
	get_tree().quit()


func _check(path: String) -> void:
	var map: WorldMap = (load(path) as PackedScene).instantiate()
	# Layar party penuh menghentikan permainan sampai pemain memilih.
	map.get_node(^"PartyRosterUI").free()
	get_tree().root.add_child(map)
	get_tree().current_scene = map
	var life: CastleLife = map.get_node(^"CastleLife")
	life.active_distance = 1000.0
	for _index: int in 6:
		await get_tree().physics_frame
	Engine.time_scale = SPEED
	var walked: Dictionary[String, float] = {}
	var last: Dictionary[String, Vector3] = {}
	var turns: Dictionary[String, Dictionary] = {}
	var acts: Dictionary[String, int] = {}
	var reported: Dictionary[String, bool] = {}
	var started: int = Time.get_ticks_msec()
	while Time.get_ticks_msec() - started < GAME_SECONDS / SPEED * 1000.0:
		await get_tree().process_frame
		var people: Array[CastleLife.Routine] = life.get_routines()
		for routine: CastleLife.Routine in people:
			if not routine.npc.is_visible_in_tree():
				continue
			var id: String = str(routine.npc.name)
			var place: Vector3 = routine.npc.global_position
			walked[id] = walked.get(id, 0.0) + place.distance_to(last.get(id, place))
			last[id] = place
			if not turns.has(id):
				turns[id] = {}
			turns[id][routine.npc.facing] = true
			var act: String = "chat" if routine.partner != null else routine.act
			acts[act] = acts.get(act, 0) + 1
			if routine.is_keeper or place.is_equal_approx(routine.home) or reported.has(id):
				continue
			if _is_solid(map, life, place):
				reported[id] = true
				_report("DI DALAM BENDA", id, place)
			for other: CastleLife.Routine in people:
				if (
						other != routine and other.npc.is_visible_in_tree()
						and routine.mode == CastleLife.Mode.REST
						and other.mode == CastleLife.Mode.REST
						and place.distance_to(other.npc.global_position) < CROWD_GAP):
					reported[id] = true
					_report("BERIMPIT dengan " + str(other.npc.name), id, place)
	Engine.time_scale = 1.0
	var still: Array[String] = []
	var keepers: Array[String] = []
	var spots: Array[String] = []
	for routine: CastleLife.Routine in life.get_routines():
		var id: String = str(routine.npc.name)
		if not walked.has(id):
			continue
		if routine.is_keeper:
			keepers.append(id)
			if walked[id] > 0.01 or (turns[id] as Dictionary).size() > 1:
				_report("PENJAGA BERGERAK", id, routine.home)
			continue
		if walked[id] < 0.5:
			still.append("%s(%d titik, %d arah)" % [id, routine.spots.size(), turns[id].size()])
		if (turns[id] as Dictionary).size() < 2:
			_report("HANYA SATU ARAH", id, routine.home)
		var works: int = routine.spots.filter(
			func(spot: Dictionary) -> bool: return not (spot["act"] as String).is_empty()).size()
		spots.append("%s %d/%d" % [id, works, routine.spots.size()])
	print("%s: %d orang; kegiatan %s\n  tidak berjalan: %s\n  penjaga: %s\n  titik: %s" % [
		path.get_file(), walked.size(), acts, ", ".join(still), ", ".join(keepers), ", ".join(spots)])
	map.queue_free()
	await get_tree().process_frame


func _is_solid(map: WorldMap, life: CastleLife, place: Vector3) -> bool:
	var shape: SphereShape3D = SphereShape3D.new()
	shape.radius = SOLID_RADIUS
	var query: PhysicsShapeQueryParameters3D = PhysicsShapeQueryParameters3D.new()
	query.shape = shape
	query.transform.origin = place + Vector3.UP * 0.4
	query.collision_mask = PartyStage.SOLID_MASK
	query.exclude = life.get(&"_bodies")
	return not map.get_world_3d().direct_space_state.intersect_shape(query, 1).is_empty()


func _report(kind: String, id: String, place: Vector3) -> void:
	_problems += 1
	print("  %s: %s (%.1f, %.1f)" % [kind, id, place.x, place.z])
