class_name BattleUnit
extends Node3D
## Satu petarung di arena. Statistik dan sprite dibaca dari DataManager
## (`characters.json` untuk party, `monsters.json` untuk musuh).

enum Team { PARTY, ENEMY }

const DEFEATED_TINT: Color = Color(0.35, 0.35, 0.4)
const STAGGERED_TINT: Color = Color(0.6, 0.65, 0.9)
const STAT_KEYS: Array[String] = ["hp", "pwr", "skl", "def", "spd", "mgc", "mdf", "lck"]

var unit_id: String = ""
var display_name: String = ""
var team: Team = Team.PARTY
## Indeks formasi: 0-2 baris depan, 3-5 baris belakang (sama dengan slot party GameState).
var slot: int = 0
var level: int = 1
var current_hp: int = 0
var weapon_attack: int = 0
## Peluang menangkis serangan fisik (0-1), dari perlengkapan.
var block_chance: float = 0.0
## Jangkauan senjata: `S`, `M`, atau `L`.
var weapon_range: String = ""

var is_defending: bool = false
## Sisa dan batas spell charge per level; indeks 0 = level 1. Kosong untuk musuh.
var spell_charges: Array[int] = []
var max_spell_charges: Array[int] = []

var _stats: Dictionary[String, int] = {}
## Rune yang terpasang, urut slot, tanpa slot kosong dan tanpa duplikat.
var _rune_ids: Array[String] = []
var _spells: Array[Dictionary] = []
var _locked_spells: Array[Dictionary] = []

@onready var _sprite: CharacterSprite3D = %Sprite
@onready var _stagger_label: Label3D = %StaggerLabel


## Panggil setelah unit masuk scene tree. HP, rune, spell charge, senjata, dan perlengkapan
## diambil dari state karakter di GameState.
func setup_party_member(character_id: String, formation_slot: int) -> void:
	_setup(character_id, DataManager.get_character(character_id), Team.PARTY, formation_slot)
	var state: GameState.CharacterState = GameState.get_character_state(character_id)
	if state != null:
		var data: Dictionary = DataManager.get_character(character_id)
		_stats = GameState.get_total_stats(state)
		level = state.level
		block_chance = GearRules.get_block_chance(state.equipped_gear)
		weapon_attack = WeaponForge.get_attack(data, state.weapon_level)
		current_hp = state.current_hp
		for slot_name: String in RuneRules.SLOTS:
			var rune_id: String = state.equipped_runes[slot_name]
			if not rune_id.is_empty() and not _rune_ids.has(rune_id):
				_rune_ids.append(rune_id)
		_spells = GameState.get_equipped_spells(state)
		_locked_spells = GameState.get_locked_spells(state)
		spell_charges = state.spell_charges.duplicate()
		max_spell_charges = GameState.get_max_spell_charges(state)


## Panggil setelah unit masuk scene tree. Musuh selalu mulai dengan HP penuh.
func setup_enemy(enemy_id: String, formation_slot: int, enemy_level: int) -> void:
	var data: Dictionary = DataManager.get_enemy(enemy_id)
	_setup(enemy_id, data, Team.ENEMY, formation_slot)
	level = enemy_level
	for stat_key: String in STAT_KEYS:
		_stats[stat_key] = MonsterRules.get_stat(data, stat_key, level)
	current_hp = get_max_hp()


func get_stat(stat_key: String) -> int:
	if not _stats.has(stat_key):
		push_warning("BattleUnit: stat '%s' tidak dikenal." % stat_key)
		return 0
	return _stats[stat_key]


func get_max_hp() -> int:
	return get_stat("hp")


func is_front_row() -> bool:
	return GameState.is_front_row(slot)


func is_alive() -> bool:
	return current_hp > 0


func get_rune_ids() -> Array[String]:
	return _rune_ids


func get_spells() -> Array[Dictionary]:
	return _spells


## Spell dari rune yang segelnya belum terbuka; hanya untuk ditampilkan di menu.
func get_locked_spells() -> Array[Dictionary]:
	return _locked_spells


func can_cast(spell: Dictionary) -> bool:
	return _spells.has(spell) and spell_charges[_get_charge_index(spell)] > 0


func spend_charge(spell: Dictionary) -> void:
	spell_charges[_get_charge_index(spell)] -= 1
	EventBus.battle_unit_changed.emit(self)


func apply_result(result: DamageCalculator.HitResult) -> void:
	if result.is_miss or result.is_blocked:
		return
	var change: int = result.amount if result.is_heal else -result.amount
	current_hp = clampi(current_hp + change, 0, get_max_hp())
	if not is_alive():
		is_defending = false
		_show_defeated()
	EventBus.battle_unit_changed.emit(self)


## Menandai unit yang kehilangan giliran karena terkejut.
func set_staggered(is_staggered: bool) -> void:
	_stagger_label.visible = is_staggered
	_sprite.modulate = STAGGERED_TINT if is_staggered else Color.WHITE


## Menyimpan HP dan charge ke GameState. Anggota yang tumbang bangkit dengan 1 HP.
func save_to_game_state() -> void:
	var state: GameState.CharacterState = GameState.get_character_state(unit_id)
	if state != null:
		state.current_hp = maxi(1, current_hp)
		state.spell_charges = spell_charges.duplicate()


func _get_charge_index(spell: Dictionary) -> int:
	return DataManager.read_int(spell, "spell_level", 1) - 1


func _show_defeated() -> void:
	if team == Team.ENEMY:
		hide()
	else:
		_sprite.modulate = DEFEATED_TINT


func _setup(new_id: String, data: Dictionary, new_team: Team, formation_slot: int) -> void:
	unit_id = new_id
	team = new_team
	slot = formation_slot
	display_name = DataManager.read_string(data, "name", new_id)

	var base_stats: Dictionary = DataManager.read_dict(data, "base_stats")
	for stat_key: String in STAT_KEYS:
		_stats[stat_key] = DataManager.read_int(base_stats, stat_key, 1)
	current_hp = get_max_hp()

	var weapon: Dictionary = DataManager.read_dict(data, "weapon")
	weapon_attack = DataManager.read_int(weapon, "base_attack", 0)
	weapon_range = DataManager.read_string(weapon, "range", "S")

	_sprite.setup(data)
	_stagger_label.text = DataManager.read_string(
		DataManager.get_entry("battle_text", "labels"), "staggered", "")
	# Party di kanan bawah dan musuh di kiri atas, jadi keduanya saling berhadapan.
	_sprite.show_idle(
		CharacterSprite3D.Facing.UP_LEFT if team == Team.PARTY
		else CharacterSprite3D.Facing.DOWN_RIGHT)
