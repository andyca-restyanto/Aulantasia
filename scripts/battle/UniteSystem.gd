class_name UniteSystem
extends RefCounted
## Aturan Unite Attack, berdasarkan `data/json/unites.json`.


## Unite yang bisa dipakai `actor` sekarang: semua anggota hidup di party, dan rekannya
## belum mendapat giliran di ronde ini (`waiting_units`), karena giliran mereka ikut terpakai.
static func get_available(
		actor: BattleUnit, party: Array[BattleUnit],
		waiting_units: Array[BattleUnit]) -> Array[Dictionary]:
	var available: Array[Dictionary] = []
	for unite_id: String in DataManager.get_ids("unites"):
		var unite: Dictionary = DataManager.get_entry("unites", unite_id)
		var members: Array[BattleUnit] = get_members(unite, party)
		if not members.has(actor):
			continue
		if members.all(func(member: BattleUnit) -> bool:
				return member == actor or waiting_units.has(member)):
			available.append(unite)
	return available


## Unit anggota sebuah unite, atau array kosong jika ada yang tidak hadir atau sudah tumbang.
static func get_members(unite: Dictionary, party: Array[BattleUnit]) -> Array[BattleUnit]:
	var members: Array[BattleUnit] = []
	for member_id: Variant in DataManager.read_array(unite, "members"):
		for unit: BattleUnit in party:
			if unit.unit_id == member_id and unit.is_alive():
				members.append(unit)
	if members.size() != DataManager.read_array(unite, "members").size():
		members.clear()
	return members
