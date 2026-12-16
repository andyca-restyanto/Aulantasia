class_name BattleRequest
extends RefCounted
## Permintaan memulai pertarungan beserta aturan khususnya, dibaca dari aksi dialog `start_battle`.

## ID entri di `encounters.json`.
var encounter_id: String = ""
## ID monster per slot musuh (`null` = kosong) untuk pertarungan acak; kosong = memakai
## `enemy_slots` di `encounters.json`.
var enemy_slots: Array = []
## Level terendah dan tertinggi monster di pertarungan acak; nol = `level_range` tiap monster.
var enemy_level_range: Vector2i = Vector2i.ZERO
## Dialog yang diputar di field setelah menang; `""` jika tidak ada.
var on_win_dialogue: String = ""
## Flag yang menyala setelah menang, selain `victory_flag` milik encounter; `""` jika tidak ada.
var victory_flag: String = ""
## Batas ronde untuk mendapat `on_win_in_limit_item`; 0 = hadiah selalu didapat.
var turn_limit: int = 0
## Item hadiah bila menang dalam `turn_limit` ronde; `""` jika tidak ada.
var on_win_in_limit_item: String = ""
## Kunci di tabel `debuffs` pada `battle_rules.json`; `""` jika tidak ada.
var initial_enemy_debuff: String = ""
## Party hanya boleh kabur dari pertarungan acak (EncounterManager). Pertarungan cerita, patroli, dan
## boss memakai nilai bawaan ini.
var can_escape: bool = false


static func from_action(action: Dictionary) -> BattleRequest:
	var request: BattleRequest = BattleRequest.new()
	request.encounter_id = DataManager.read_string(action, "encounter_id", "")
	request.on_win_dialogue = DataManager.read_optional_string(action, "on_win_dialogue")
	request.on_win_in_limit_item = DataManager.read_optional_string(action, "on_win_in_limit_item")
	request.initial_enemy_debuff = DataManager.read_optional_string(action, "initial_enemy_debuff")
	if action.has("turn_limit"):
		request.turn_limit = DataManager.read_int(action, "turn_limit", 0)
	return request
