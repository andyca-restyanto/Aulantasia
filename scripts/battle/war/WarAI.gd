class_name WarAI
extends RefCounted
## Keputusan pasukan musuh: menyerang sasaran terbaik yang terjangkau, atau maju ke mulut lorong.

const KILL_SCORE: float = 35.0
const COMMANDER_SCORE: float = 8.0
const COUNTER_WEIGHT: float = 0.4
const COVER_WEIGHT: float = 12.0


## Satu langkah: berjalan ke `cell`, lalu menyerang `target` (boleh `null`).
class Plan extends RefCounted:
	var cell: Vector2i = Vector2i.ZERO
	var target: WarUnit
	var came_from: Dictionary[Vector2i, Vector2i] = {}


## `can_advance` `false` = hanya menyerang bila ada yang terjangkau, selain itu diam.
static func plan(
		unit: WarUnit, allies: Array[WarUnit], opponents: Array[WarUnit], grid: WarGrid,
		can_advance: bool = true) -> Plan:
	var result: Plan = Plan.new()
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

	var best_score: float = 0.0
	for cell: Vector2i in reachable:
		for opponent: WarUnit in opponents:
			var distance: int = WarRules.get_distance(cell, opponent.cell)
			if not WarRules.is_in_range(distance, unit.attack_range):
				continue
			var score: float = _score_attack(unit, opponent, cell, distance, grid)
			if score > best_score:
				best_score = score
				result.cell = cell
				result.target = opponent
	if result.target == null and can_advance:
		result.cell = _get_closest_to_goal(reachable, blocked, grid)
	return result


static func _score_attack(
		unit: WarUnit, opponent: WarUnit, cell: Vector2i, distance: int, grid: WarGrid) -> float:
	var damage: int = WarRules.estimate_damage(unit, opponent, grid.get_defense(opponent.cell))
	var score: float = 1.0 + minf(damage, opponent.troops)
	if damage >= opponent.troops:
		score += KILL_SCORE
	elif WarRules.is_in_range(distance, opponent.attack_range):
		score -= COUNTER_WEIGHT * WarRules.get_constant("counter_multiplier") * (
			WarRules.estimate_damage(
				opponent, unit, grid.get_defense(cell), 1.0, opponent.troops - damage))
	if opponent.is_commander:
		score += COMMANDER_SCORE
	return maxf(0.1, score + grid.get_defense(cell) * COVER_WEIGHT - grid.get_burn(cell))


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
