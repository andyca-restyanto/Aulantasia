class_name WarBattleRequest
extends RefCounted
## Permintaan memulai War Battle, dibaca dari aksi dialog `start_war_battle`.

## ID entri di `war_battles.json`.
var war_battle_id: String = ""
## Dialog yang diputar di field setelah menang; `""` jika tidak ada.
var on_win_dialogue: String = ""
## Titik masuk di `maps.json` tempat pemain berdiri setelah menang; `""` = tempatnya semula.
var return_spawn_id: String = ""


static func from_action(action: Dictionary) -> WarBattleRequest:
	var request: WarBattleRequest = WarBattleRequest.new()
	request.war_battle_id = DataManager.read_string(action, "war_battle_id", "")
	request.on_win_dialogue = DataManager.read_optional_string(action, "on_win_dialogue")
	request.return_spawn_id = DataManager.read_optional_string(action, "return_spawn_id")
	return request
