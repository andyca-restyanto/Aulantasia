class_name CastleRoamerNPC
extends CastleResidentNPC
## Rekrutan tanpa ruangan yang berdiri di koridor atau taman kastil. Tempatnya diundi CastleRules
## (`assign_spots()`). Ia pergi begitu ruangannya sendiri terbuka.


## Panggil sebelum node masuk scene tree. `spot` = salah satu `roaming.spots` di `castle.json`.
func setup_roamer(character_id: String, spot: Dictionary) -> void:
	npc_id = character_id
	var lines: Dictionary = DataManager.read_dict(
		DataManager.get_entry(CastleRules.TABLE, "roaming"), "lines")
	_npc_dialogues = DataManager.read_array(
		lines, character_id if lines.has(character_id) else "default")
	facing = _read_facing(spot)


func _is_post_open() -> bool:
	return not CastleRules.is_post_open(npc_id)
