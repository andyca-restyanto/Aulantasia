class_name BattleAction
extends RefCounted
## Perintah satu unit untuk satu giliran, dibuat oleh BattleHUD (pemain) atau TurnManager (musuh).

## SKILL = serangan khusus musuh dari `skills` di `monsters.json`.
## FLEE = mencoba kabur bersama seluruh party.
enum Type { ATTACK, RUNE, ITEM, DEFEND, UNITE, SKILL, FLEE }

var type: Type = Type.DEFEND
var actor: BattleUnit
## Target terpilih. `null` untuk efek yang mengenai semua unit atau diri sendiri.
var target: BattleUnit
## Entri spell, item, unite, atau skill dari DataManager; kosong untuk ATTACK dan DEFEND.
var data: Dictionary = {}


static func create(
		new_type: Type, new_actor: BattleUnit, new_data: Dictionary = {}) -> BattleAction:
	var action: BattleAction = BattleAction.new()
	action.type = new_type
	action.actor = new_actor
	action.data = new_data
	return action


## Jenis target sesuai kolom `target` di JSON (mis. `single_enemy`, `all_allies`).
func get_target_type() -> String:
	match type:
		Type.ATTACK:
			return "single_enemy"
		Type.DEFEND, Type.FLEE:
			return "self"
		_:
			return DataManager.read_string(data, "target", "")
