class_name WarAI
extends RefCounted
## Keputusan pasukan musuh. Mereka bergerak sebagai satu regu: dari semua yang belum bergerak,
## yang serangannya paling menguntungkan maju dulu (`choose()`). Yang berikutnya lalu mengeroyok
## sasaran yang sudah terkepung atau hampir habis, dan yang tidak punya sasaran maju ke gerbang.

const KILL_SCORE: float = 35.0
const COMMANDER_SCORE: float = 10.0
## Sasaran yang sudah berkurang didahulukan supaya cepat habis.
const WOUNDED_SCORE: float = 14.0
const COUNTER_WEIGHT: float = 0.4
const COVER_WEIGHT: float = 12.0
## Pasukan jarak jauh menghindari petak yang menempel pada lawan.
const EXPOSED_PENALTY: float = 4.0
## Pasukan jarak dekat maju lebih dulu, supaya yang jarak jauh mendapat bonus kepungan.
const MELEE_FIRST_SCORE: float = 12.0


## Satu langkah: berjalan ke `cell`, lalu menyerang `target` atau memakai skill ke `skill_cell`.
class Plan extends RefCounted:
	var unit: WarUnit
	var cell: Vector2i = Vector2i.ZERO
	var target: WarUnit
	var uses_skill: bool = false
	var skill_cell: Vector2i = Vector2i.ZERO
	var came_from: Dictionary[Vector2i, Vector2i] = {}
	var score: float = 0.0


## Langkah terbaik di antara semua pasukan di `waiting`. Bila tidak ada yang bisa menyerang, yang
## paling dekat ke gerbang maju dulu supaya jalannya tidak tertutup temannya sendiri.
static func choose(
		waiting: Array[WarUnit], allies: Array[WarUnit], opponents: Array[WarUnit],
		grid: WarGrid) -> Plan:
	var best: Plan = null
	var best_priority: float = 0.0
	for unit: WarUnit in waiting:
		var attack: Plan = plan(unit, allies, opponents, grid, false)
		if attack.score <= 0.0:
			continue
		var priority: float = attack.score
		if unit.attack_range.y == 1:
			priority += MELEE_FIRST_SCORE
		if best == null or priority > best_priority:
			best = attack
			best_priority = priority
	# Yang mengincar gerbang tidak menunggu giliran temannya.
	for unit: WarUnit in waiting:
		if unit.is_rushing:
			return plan(unit, allies, opponents, grid)
	if best != null:
		var charge: Plan = plan(best.unit, allies, opponents, grid)
		return charge if grid.is_goal(charge.cell) else best
	var costs: Dictionary[Vector2i, int] = grid.get_costs(grid.get_goals(), WarGrid.BLOCKED, [])
	var closest: WarUnit = waiting[0]
	for unit: WarUnit in waiting:
		if costs.get(unit.cell, WarGrid.BLOCKED) < costs.get(closest.cell, WarGrid.BLOCKED):
			closest = unit
	return plan(closest, allies, opponents, grid)


## `can_advance` `false` = hanya menyerang bila ada yang terjangkau, selain itu diam.
static func plan(
		unit: WarUnit, allies: Array[WarUnit], opponents: Array[WarUnit], grid: WarGrid,
		can_advance: bool = true) -> Plan:
	var result: Plan = Plan.new()
	result.unit = unit
	result.cell = unit.cell
	var blocked: Array[Vector2i] = []
	for opponent: WarUnit in opponents:
		blocked.append(opponent.cell)
	var reachable: Array[Vector2i] = []
	for cell: Vector2i in grid.get_costs([unit.cell], unit.move, blocked, result.came_from):
		if not allies.any(func(ally: WarUnit) -> bool: return ally != unit and ally.cell == cell):
			reachable.append(cell)

	if can_advance:
		# Siapa pun yang bisa masuk lorong sekarang akan masuk.
		for cell: Vector2i in reachable:
			if grid.is_goal(cell):
				result.cell = cell
				return result
		if unit.is_rushing:
			reachable = [_get_closest_to_goal(reachable, blocked, grid)]

	var skill: Dictionary = _get_attack_skill(unit)
	for cell: Vector2i in reachable:
		var ground: float = _score_ground(unit, cell, opponents, grid)
		for opponent: WarUnit in opponents:
			var distance: int = WarRules.get_distance(cell, opponent.cell)
			if WarRules.is_in_range(distance, unit.attack_range):
				var score: float = maxf(0.1, ground + _score_attack(
					unit, opponent, cell, distance, allies, grid))
				if score > result.score:
					result.score = score
					result.cell = cell
					result.target = opponent
					result.uses_skill = false
			# Skill dibidikkan ke petak salah satu lawan, dan radiusnya mengenai yang di sekitarnya.
			if not skill.is_empty() and WarRules.is_in_range(distance, WarRules.read_range(skill)):
				var score: float = ground + _score_skill(unit, skill, opponent.cell, opponents, grid)
				if score > result.score:
					result.score = score
					result.cell = cell
					result.target = opponent
					result.uses_skill = true
					result.skill_cell = opponent.cell
	if result.target == null and can_advance:
		result.cell = _get_closest_to_goal(reachable, blocked, grid)
	return result


static func _score_ground(
		unit: WarUnit, cell: Vector2i, opponents: Array[WarUnit], grid: WarGrid) -> float:
	var score: float = grid.get_defense(cell) * COVER_WEIGHT - grid.get_burn(cell)
	if unit.attack_range.y > 1:
		for opponent: WarUnit in opponents:
			if WarRules.get_distance(cell, opponent.cell) == 1:
				score -= EXPOSED_PENALTY
	return score


static func _score_attack(
		unit: WarUnit, opponent: WarUnit, cell: Vector2i, distance: int, allies: Array[WarUnit],
		grid: WarGrid) -> float:
	var damage: int = WarRules.estimate_damage(
		unit, opponent, grid.get_defense(opponent.cell), 1.0, -1,
		WarRules.count_flankers(unit, opponent, allies))
	var score: float = _score_hit(opponent, damage)
	if damage < opponent.troops and WarRules.is_in_range(distance, opponent.attack_range):
		score -= COUNTER_WEIGHT * WarRules.estimate_damage(
			opponent, unit, grid.get_defense(cell), WarRules.get_constant("counter_multiplier"),
			opponent.troops - damage)
	return score


static func _score_skill(
		unit: WarUnit, skill: Dictionary, center: Vector2i, opponents: Array[WarUnit],
		grid: WarGrid) -> float:
	var radius: int = DataManager.read_int(skill, "radius", 0)
	var power: float = DataManager.read_float(skill, "power", 1.0)
	var score: float = 0.0
	for opponent: WarUnit in opponents:
		if WarRules.get_distance(opponent.cell, center) <= radius:
			score += _score_hit(opponent, WarRules.estimate_damage(
				unit, opponent, grid.get_defense(opponent.cell), power))
	return score


static func _score_hit(opponent: WarUnit, damage: int) -> float:
	var score: float = 1.0 + minf(damage, opponent.troops)
	score += WOUNDED_SCORE * (1.0 - opponent.troops / float(opponent.max_troops))
	if damage >= opponent.troops:
		score += KILL_SCORE
	if opponent.is_commander:
		score += COMMANDER_SCORE
	return score


## Skill serangan yang masih bisa dipakai, atau kosong.
static func _get_attack_skill(unit: WarUnit) -> Dictionary:
	if unit.skill_key.is_empty() or unit.skill_uses <= 0:
		return {}
	var skill: Dictionary = WarRules.get_skill(unit.skill_key)
	return skill if DataManager.read_string(skill, "effect", "") == "damage" else {}


## Petak yang sisa jalannya ke mulut lorong paling pendek. Bila lorongnya terkepung, jarak yang
## dipakai mengabaikan lawan supaya mereka tetap mendekat.
static func _get_closest_to_goal(
		cells: Array[Vector2i], blocked: Array[Vector2i], grid: WarGrid) -> Vector2i:
	var open_way: Dictionary[Vector2i, int] = grid.get_costs(
		grid.get_goals().filter(func(cell: Vector2i) -> bool: return not blocked.has(cell)),
		WarGrid.BLOCKED, blocked)
	var any_way: Dictionary[Vector2i, int] = grid.get_costs(grid.get_goals(), WarGrid.BLOCKED, [])
	var best: Vector2i = cells[0]
	var best_cost: int = WarGrid.BLOCKED * 4
	for cell: Vector2i in cells:
		var cost: int = open_way.get(cell, WarGrid.BLOCKED + any_way.get(cell, WarGrid.BLOCKED))
		if grid.get_burn(cell) > 0:
			cost += 2
		if cost < best_cost:
			best_cost = cost
			best = cell
	return best
