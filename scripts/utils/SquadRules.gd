class_name SquadRules
extends RefCounted
## Pembaca `squads.json`: cerita yang membagi petarung menjadi beberapa tim, masing-masing dengan
## pemimpin tetap dan dungeon sendiri. Yang mengubah isi tim dan memberangkatkannya adalah GameState
## (`set_squad()`, `start_squad()`, `end_squad()`); layarnya SquadUI.

const TABLE: String = "squads"
const SETTINGS: String = "settings"
## Urutan jangkauan senjata dari yang paling pantas di baris depan.
const RANGE_ORDER: Array[String] = ["S", "M", "L"]
## Paling sedikit sekian orang berdiri di baris depan, supaya baris belakang terlindung.
const MINIMUM_FRONT: int = 2


static func get_settings() -> Dictionary:
	return DataManager.get_entry(TABLE, SETTINGS)


static func get_squad_ids() -> Array[String]:
	return DataManager.get_ids(TABLE).filter(
		func(squad_id: String) -> bool: return squad_id != SETTINGS)


static func get_leader(squad_id: String) -> String:
	return DataManager.read_string(DataManager.get_entry(TABLE, squad_id), "leader", "")


static func get_text(squad_id: String, key: String) -> String:
	return DataManager.read_string(DataManager.get_entry(TABLE, squad_id), key, "")


static func is_done(squad_id: String) -> bool:
	return GameState.get_flag(get_text(squad_id, "done_flag"))


## `true` selama cerita pembagian tim berjalan dan masih ada tempat yang belum direbut.
static func is_open() -> bool:
	return (
		GameState.get_flag(DataManager.read_string(get_settings(), "open_flag", ""))
		and not get_squad_ids().all(is_done))


static func is_squad_map(squad_id: String, map_id: String) -> bool:
	return map_id.match(get_text(squad_id, "maps"))


## Semua petarung yang bisa dibagi, termasuk yang menunggu di bar markas.
static func get_fighters() -> Array[String]:
	return GameState.get_recruited_ids().filter(
		func(id: String) -> bool:
			return (
				GameState.is_combatant(id) and not GameState.is_guest(id)
				and not GameState.is_absent(id)))


## Besar tiap tim. Cerita utama selalu memberi cukup petarung; ukurannya hanya mengecil sebagai
## pengaman supaya pemain tidak pernah tertahan.
static func get_squad_size() -> int:
	return clampi(
		floori(float(get_fighters().size()) / maxi(1, get_squad_ids().size())),
		1, DataManager.read_int(get_settings(), "squad_size", 1))


static func can_heal(character_id: String) -> bool:
	var state: GameState.CharacterState = GameState.get_character_state(character_id)
	return state != null and GameState.get_equipped_spells(state).any(
		func(spell: Dictionary) -> bool:
			return DataManager.read_string(spell, "effect_type", "") == GameState.EFFECT_HEAL)


static func get_weapon_range(character_id: String) -> String:
	return DataManager.read_string(
		DataManager.read_dict(DataManager.get_character(character_id), "weapon"), "range", "")


## Melengkapi tim yang belum berangkat: satu penyembuh untuk tiap tim lebih dulu, lalu petarung
## terkuat dibagi bergantian supaya kekuatannya seimbang. Yang sudah dipilih pemain tidak dipindah.
static func fill_squads() -> void:
	var open_ids: Array[String] = get_squad_ids().filter(
		func(squad_id: String) -> bool: return not is_done(squad_id))
	var squads: Dictionary[String, Array] = {}
	for squad_id: String in open_ids:
		squads[squad_id] = GameState.get_squad(squad_id)
	var free: Array[String] = get_fighters().filter(
		func(id: String) -> bool: return GameState.get_squad_of(id).is_empty())
	free.sort_custom(
		func(a: String, b: String) -> bool: return _get_strength(a) > _get_strength(b))
	for squad_id: String in open_ids:
		var healers: Array[String] = free.filter(can_heal)
		if (
				not healers.is_empty() and squads[squad_id].size() < get_squad_size()
				and not squads[squad_id].any(can_heal)):
			squads[squad_id].append(healers[0])
			free.erase(healers[0])
	var is_reversed: bool = false
	while not free.is_empty() and open_ids.any(
			func(squad_id: String) -> bool: return squads[squad_id].size() < get_squad_size()):
		var order: Array[String] = open_ids.duplicate()
		if is_reversed:
			order.reverse()
		is_reversed = not is_reversed
		for squad_id: String in order:
			if free.is_empty() or squads[squad_id].size() >= get_squad_size():
				continue
			squads[squad_id].append(free.pop_front())
	for squad_id: String in open_ids:
		GameState.set_squad(squad_id, squads[squad_id])


## Isi enam slot party untuk tim ini: senjata pendek di depan, senjata jauh di belakang.
static func arrange(members: Array[String]) -> Array[String]:
	var ordered: Array[String] = members.duplicate()
	ordered.sort_custom(func(a: String, b: String) -> bool:
		return RANGE_ORDER.find(get_weapon_range(a)) < RANGE_ORDER.find(get_weapon_range(b)))
	var short_count: int = ordered.filter(
		func(id: String) -> bool: return get_weapon_range(id) == RANGE_ORDER[0]).size()
	# Baris belakang juga hanya punya tiga tempat, jadi sisanya wajib di depan.
	var minimum_front: int = maxi(MINIMUM_FRONT, ordered.size() - GameState.FRONT_ROW_SIZE)
	var front_count: int = mini(
		clampi(short_count, minimum_front, GameState.FRONT_ROW_SIZE), ordered.size())
	var slots: Array[String] = []
	slots.resize(GameState.PARTY_SIZE)
	slots.fill(GameState.EMPTY_SLOT)
	for index: int in ordered.size():
		slots[index if index < front_count else GameState.FRONT_ROW_SIZE + index - front_count] = (
			ordered[index])
	return slots


static func _get_strength(character_id: String) -> int:
	var state: GameState.CharacterState = GameState.get_character_state(character_id)
	var worn: int = state.equipped_gear.values().filter(
		func(item_id: String) -> bool: return not item_id.is_empty()).size()
	return state.level + state.weapon_level + worn * 2
