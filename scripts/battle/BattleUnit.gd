class_name BattleUnit
extends Node3D
## Satu petarung di arena. Statistik dan sprite dibaca dari DataManager
## (`characters.json` untuk party, `monsters.json` untuk musuh).
##
## Juga memainkan animasi aksinya. Gerakan menuju target memakai Tween, sedangkan pose badan
## (node Pose) memakai AnimationPlayer. Warna efek ada di `battle_effects.json`.

enum Team { PARTY, ENEMY }

const STAGGERED_TINT: Color = Color(0.6, 0.65, 0.9)
const STAT_KEYS: Array[String] = ["hp", "pwr", "skl", "def", "spd", "mgc", "mdf", "lck"]

const SLASH_SCENE: PackedScene = preload("res://scenes/battle/effects/SlashEffect.tscn")
const WEAPON_SLASH_SCENE: PackedScene = preload("res://scenes/battle/effects/WeaponSlash.tscn")
const WEAPON_PROJECTILE_SCENE: PackedScene = preload(
	"res://scenes/battle/effects/WeaponProjectile.tscn")
const AURA_SCENE: PackedScene = preload("res://scenes/battle/effects/AuraEffect.tscn")
const BURST_SCENE: PackedScene = preload("res://scenes/battle/effects/BurstEffect.tscn")
const HEAL_SCENE: PackedScene = preload("res://scenes/battle/effects/HealEffect.tscn")
const ITEM_SCENE: PackedScene = preload("res://scenes/battle/effects/ItemEffect.tscn")

## Lama melesat maju atau bersiap menembak, lalu lama tebasan sampai mengenai target.
const APPROACH_SECONDS: float = 0.28
const STRIKE_SECONDS: float = 0.12
const RETREAT_SECONDS: float = 0.32
## Ancang-ancang mundur sebelum mengayun atau menembak, lalu hentakan maju.
const WINDUP_SECONDS: float = 0.12
const WINDUP_DISTANCE: float = 0.22
const SWING_SECONDS: float = 0.07
const FOLLOW_THROUGH_DISTANCE: float = 0.14
## Proyektil beruntun: jeda, sebaran tinggi, dan jarak munculnya dari badan.
const VOLLEY_SECONDS: float = 0.08
const VOLLEY_SPREAD: float = 0.16
const MUZZLE_DISTANCE: float = 0.35
const FLEE_SECONDS: float = 0.9
const FLEE_DISTANCE: float = 5.0
const FAILED_FLEE_SECONDS: float = 0.3
const FAILED_FLEE_DISTANCE: float = 0.7
## Lama aura skill musuh, dan lama merapal bila `cast_style`-nya tidak menyebutnya.
const CAST_SECONDS: float = 0.6
const ITEM_SECONDS: float = 0.5
const DEFEND_SECONDS: float = 0.3
const HURT_SECONDS: float = 0.32
const FADE_SECONDS: float = 0.45
const POSE_BLEND_SECONDS: float = 0.08
## Jarak berhenti di depan target.
const STRIKE_DISTANCE: float = 0.75
const BODY_HEIGHT: float = 0.5
const TEXT_HEIGHT: float = 1.0
const SHIELD_OFFSET: float = 0.34
const HURT_TINT: Color = Color(1.0, 0.25, 0.2)
const CAMERA_SHAKE: float = 0.04
const CRITICAL_CAMERA_SHAKE: float = 0.1
const CRITICAL_TEXT_SCALE: float = 1.35
## Pukulan beruntun Resonansi: angkanya kecil dan menyebar, totalnya ditampilkan UniteCinematic.
const COMBO_TEXT_SCALE: float = 0.8
const COMBO_TEXT_SPREAD: float = 0.35
## Bayangan yang tertinggal di belakang karakter saat melesat.
const NOTE_TEXT_SCALE: float = 0.75
const AFTERIMAGE_COUNT: int = 4
const AFTERIMAGE_SECONDS: float = 0.28
const AFTERIMAGE_ALPHA: float = 0.45

var unit_id: String = ""
var display_name: String = ""
var team: Team = Team.PARTY
## Indeks formasi: 0-2 baris depan, 3-5 baris belakang (sama dengan slot party GameState).
var slot: int = 0
var level: int = 1
var current_hp: int = 0
var weapon_attack: int = 0
## `base_magic_damage` senjata: menambah MGC saat menghitung sihir serangan dan penyembuhan.
var weapon_magic: int = 0
## Pengali kekuatan sihir; di bawah 1 untuk musuh yang diatur lewat `spell_power_factor`.
var spell_power_factor: float = 1.0
## Jumlah giliran yang sudah dijalani, untuk jadwal aksi khusus musuh.
var turns_taken: int = 0
## Giliran yang sudah dijalani di ronde ini; bos mendapat lebih dari satu.
var turns_this_round: int = 0
## Peluang menangkis serangan fisik (0-1), dari perlengkapan.
var block_chance: float = 0.0
## Pengali damage fisik selama masuk cangkang (skill `harden`); 1 = tidak bercangkang.
var shell_multiplier: float = 1.0
## Pengali damage fisik selama baju uapnya utuh (sifat `steam_armor`); 1 = tidak berbaju uap atau sudah pecah.
var steam_multiplier: float = 1.0
## Berapa kali tabung uapnya sudah retak karena elemen `cracked_by`.
var steam_cracks: int = 0
## Fase kedua (sifat `last_order`) sudah dimulai: jadwal aksinya berganti.
var is_enraged: bool = false
## Sihir yang mengenainya menjadi HP sebesar rasio ini; 0 = sihir melukainya seperti biasa.
var magic_absorb_ratio: float = 0.0
## Terkena elemen penghenti sifat `regrow` sejak giliran terakhirnya, jadi giliran ini ia tidak pulih.
var is_regrowth_stopped: bool = false
## Kehilangan giliran berikutnya karena terjerat.
var is_bound: bool = false:
	set(value):
		if is_bound != value:
			is_bound = value
			_refresh_bound_look()
## Musuh ini kabur dari arena: tidak hidup lagi, tetapi juga tidak memberi hadiah.
var has_escaped: bool = false
## Jangkauan senjata: `S`, `M`, atau `L`.
var weapon_range: String = ""

## Damage yang diterima berkurang (`defend_multiplier`) sampai giliran unit ini berikutnya.
var is_defending: bool = false:
	set(value):
		is_defending = value
		_refresh_defend_pose()
## Sisa dan batas spell charge per level; indeks 0 = level 1. Kosong untuk musuh.
var spell_charges: Array[int] = []
var max_spell_charges: Array[int] = []

## Sisa pelindung (sihir ber-`barrier`): menahan damage sebelum HP berkurang.
var barrier: int = 0
## Bangkit dari pukulan mematikan (`last_stand`) hanya sekali tiap pertarungan.
var has_made_last_stand: bool = false

## Perubahan statistik sementara dari sihir ber-`status`: nama statistik -> `amount` (bagian dari
## nilainya, boleh negatif) dan `rounds` yang tersisa.
var _stat_changes: Dictionary[String, Dictionary] = {}
var _barrier_rounds: int = 0
var _stats: Dictionary[String, int] = {}
## Rune yang terpasang, urut slot, tanpa slot kosong dan tanpa duplikat.
var _rune_ids: Array[String] = []
## Perlengkapan anggota party, untuk efek pasif bonus set. Kosong untuk musuh.
var _gear: Dictionary[String, String] = {}
var _weapon_style: WeaponStyle
var _spells: Array[Dictionary] = []
## Arah menghadap formasi lawan.
var _idle_facing: CharacterSprite3D.Facing = CharacterSprite3D.Facing.DOWN
## Warna sprite di luar kedipan.
var _base_tint: Color = Color.WHITE
## HP saat bangkit dibanding HP penuhnya; 0 = tidak bisa bangkit (lagi).
var _revive_ratio: float = 0.0
var _tint_tween: Tween

@onready var _sprite: BattleSprite3D = %Sprite
@onready var _shield: Sprite3D = %Shield
@onready var _animation_player: AnimationPlayer = %AnimationPlayer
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
		_gear = state.equipped_gear.duplicate()
		block_chance = GearRules.get_block_chance(state.equipped_gear)
		weapon_attack = WeaponForge.get_attack(data, state.weapon_level)
		current_hp = state.current_hp
		for slot_name: String in RuneRules.SLOTS:
			var rune_id: String = state.equipped_runes[slot_name]
			if not rune_id.is_empty() and not _rune_ids.has(rune_id):
				_rune_ids.append(rune_id)
		_spells = GameState.get_equipped_spells(state)
		spell_charges = state.spell_charges.duplicate()
		max_spell_charges = GameState.get_max_spell_charges(state)


## Panggil setelah unit masuk scene tree. Musuh selalu mulai dengan HP penuh.
func setup_enemy(enemy_id: String, formation_slot: int, enemy_level: int) -> void:
	var data: Dictionary = DataManager.get_enemy(enemy_id)
	_setup(enemy_id, data, Team.ENEMY, formation_slot)
	level = enemy_level
	for stat_key: String in STAT_KEYS:
		_stats[stat_key] = MonsterRules.get_stat(data, stat_key, level)
	weapon_attack = MonsterRules.get_weapon_attack(data, level)
	spell_power_factor = MonsterRules.get_spell_power_factor(data)
	if data.has("rune_ids"):
		_rune_ids.assign(DataManager.read_array(data, "rune_ids"))
	var absorb: Dictionary = MonsterRules.get_trait(data, "magic_absorb")
	if not absorb.is_empty():
		magic_absorb_ratio = DataManager.read_float(absorb, "ratio", 0.0)
	var steam: Dictionary = MonsterRules.get_trait(data, "steam_armor")
	if not steam.is_empty():
		steam_multiplier = DataManager.read_float(steam, "physical_damage_multiplier", 1.0)
	var revival: Dictionary = MonsterRules.get_trait(data, "revive")
	if not revival.is_empty():
		_revive_ratio = DataManager.read_float(revival, "hp_ratio", 0.0)
	current_hp = get_max_hp()


func get_stat(stat_key: String) -> int:
	if not _stats.has(stat_key):
		push_warning("BattleUnit: stat '%s' tidak dikenal." % stat_key)
		return 0
	return roundi(_stats[stat_key] * get_stat_factor(stat_key))


## Pengali statistik dari sihir ber-`status` (1 = tidak berubah). `pwr` dan `mgc` juga berlaku untuk
## kekuatan senjatanya (lihat DamageCalculator), karena serangan musuh hampir seluruhnya dari sana.
func get_stat_factor(stat_key: String) -> float:
	if not _stat_changes.has(stat_key):
		return 1.0
	return 1.0 + DataManager.read_float(_stat_changes[stat_key], "amount", 0.0)


func get_max_hp() -> int:
	return get_stat("hp")


func is_front_row() -> bool:
	return GameState.is_front_row(slot)


func is_alive() -> bool:
	return current_hp > 0


## Lebar dan tinggi badannya dibanding petarung biasa, mis. 1,8 untuk boss raksasa.
func get_body_scale() -> Vector2:
	return _sprite.get_proportion()


func get_rune_ids() -> Array[String]:
	return _rune_ids


## Bos bergerak lebih dari sekali tiap ronde; anggota party selalu sekali.
func get_turns_per_round() -> int:
	return 1 if team == Team.PARTY else MonsterRules.get_turns_per_round(
		DataManager.get_enemy(unit_id))


## Tambahan peluang kritikal serangan senjata dari efek pasif Rune dan bonus set, atau
## `critical_bonus` milik monster.
func get_critical_bonus() -> float:
	if team == Team.ENEMY:
		return MonsterRules.get_critical_bonus(DataManager.get_enemy(unit_id))
	return get_passive("critical_chance_bonus")


## Jumlah efek pasif bertipe `type` dari Rune yang terpasang dan bonus set perlengkapannya.
func get_passive(type: String) -> float:
	return (
		RuneRules.get_passive_total(_rune_ids, type) + GearRules.get_set_passive_total(_gear, type))


## Berapa kali satu perintah Serang memukul, menurut efek pasif Rune.
func get_attack_count() -> int:
	return int(RuneRules.get_passive_maximum(_rune_ids, "attack_count", 1.0))


## Bagian damage senjata yang ditahan efek pasif Rune dan bonus set (0-1).
func get_damage_reduction() -> float:
	return clampf(get_passive("damage_reduction"), 0.0, 0.8)


## Bagian damage sihir yang ditahan efek pasif Rune (0-1).
func get_magic_damage_reduction() -> float:
	return clampf(get_passive("magic_damage_reduction"), 0.0, 0.8)


## Pengali damage dan pemulihan sihirnya dari efek pasif Rune (1 = biasa).
func get_magic_power_factor() -> float:
	return 1.0 + get_passive("magic_power_bonus")


## Bagian damage serangan senjata yang kembali menjadi HP-nya, menurut efek pasif Rune (0-1).
func get_life_steal() -> float:
	return get_passive("life_steal")


## Pengali damage senjata dari `low_hp_power`: naik sedikit demi sedikit sampai `amount` penuh
## saat HP-nya hampir habis.
func get_desperation_factor() -> float:
	return 1.0 + get_passive("low_hp_power") * (1.0 - float(current_hp) / maxi(1, get_max_hp()))


## HP yang pulih di awal gilirannya dari efek pasif Rune; 0 bila tidak ada.
func get_turn_regeneration() -> int:
	return roundi(get_max_hp() * get_passive("turn_regeneration"))


func get_spells() -> Array[Dictionary]:
	return _spells


func can_cast(spell: Dictionary) -> bool:
	return _spells.has(spell) and spell_charges[_get_charge_index(spell)] > 0


## Musuh tidak punya spell charge; sihirnya dibatasi jadwal `ai` di `monsters.json`.
func spend_charge(spell: Dictionary) -> void:
	if team == Team.ENEMY:
		return
	spell_charges[_get_charge_index(spell)] -= 1
	EventBus.battle_unit_changed.emit(self)


## Mengurangi satu charge dari level spell tertinggi yang masih punya sisa. `false` bila sudah habis.
func lose_charge() -> bool:
	for index: int in range(spell_charges.size() - 1, -1, -1):
		if spell_charges[index] > 0:
			spell_charges[index] -= 1
			EventBus.battle_unit_changed.emit(self)
			return true
	return false


## Mengembalikan satu charge ke level spell terendah yang belum penuh. `false` bila semuanya penuh.
func restore_charge() -> bool:
	for index: int in mini(spell_charges.size(), max_spell_charges.size()):
		if spell_charges[index] < max_spell_charges[index]:
			spell_charges[index] += 1
			EventBus.battle_unit_changed.emit(self)
			return true
	return false


## Memasang perubahan statistik selama `rounds` ronde. Statistik yang sama diganti, bukan ditumpuk.
func change_stat(stat_key: String, amount: float, rounds: int) -> void:
	_stat_changes[stat_key] = {"amount": amount, "rounds": rounds}


## Memasang pelindung sebesar `amount` selama `rounds` ronde; yang lebih besar dipertahankan.
func set_barrier(amount: int, rounds: int) -> void:
	barrier = maxi(barrier, amount)
	_barrier_rounds = rounds


## Dipanggil tiap awal ronde: efek sihir yang masanya habis dilepas.
func pass_round() -> void:
	for stat_key: String in _stat_changes.keys():
		var rounds: int = DataManager.read_int(_stat_changes[stat_key], "rounds", 0) - 1
		if rounds <= 0:
			_stat_changes.erase(stat_key)
		else:
			_stat_changes[stat_key]["rounds"] = rounds
	if barrier > 0:
		_barrier_rounds -= 1
		if _barrier_rounds <= 0:
			barrier = 0


## Efek sihir yang masih berlaku, mis. "PWR +30% (2)   Pelindung 120 (1)"; kosong bila tidak ada.
func describe_status() -> String:
	var parts: PackedStringArray = []
	var labels: Dictionary = DataManager.get_entry("battle_text", "labels")
	for stat_key: String in _stat_changes:
		parts.append(DataManager.read_string(labels, "status", "").format({
			"change": describe_stat_change(
				stat_key, DataManager.read_float(_stat_changes[stat_key], "amount", 0.0)),
			"rounds": DataManager.read_int(_stat_changes[stat_key], "rounds", 0)}))
	if barrier > 0:
		parts.append(DataManager.read_string(labels, "barrier", "").format(
			{"amount": barrier, "rounds": _barrier_rounds}))
	return "   ".join(parts)


## Mis. "PWR +30%" atau "DEF -20%".
static func describe_stat_change(stat_key: String, amount: float) -> String:
	return "%s %+d%%" % [GearText.get_stat_name(stat_key), roundi(amount * 100.0)]


## Tulisan melayang di atas kepala untuk efek yang bukan damage atau pemulihan.
func show_note(text: String, color_key: String) -> void:
	FloatingText.spawn(
		get_parent(), global_position + Vector3.UP * TEXT_HEIGHT, text,
		BattleEffect.get_color("text_colors", color_key), NOTE_TEXT_SCALE)


## HP yang tumbuh lagi di awal giliran musuh bersifat `regrow` (`hp_ratio` dari HP penuhnya, atau
## `weak_hp_ratio` bila `weakened_by_flag` menyala); 0 bila ia tidak punya sifat itu.
func get_regrowth() -> int:
	if team != Team.ENEMY:
		return 0
	var regrow: Dictionary = MonsterRules.get_trait(DataManager.get_enemy(unit_id), "regrow")
	if regrow.is_empty():
		return 0
	var is_weak: bool = regrow.has("weakened_by_flag") and GameState.get_flag(
		DataManager.read_string(regrow, "weakened_by_flag", ""))
	return roundi(get_max_hp() * DataManager.read_float(
		regrow, "weak_hp_ratio" if is_weak else "hp_ratio", 0.0))


## Benar bila tabung uapnya masih utuh padahal HP-nya sudah di bawah `break_ratio` atau retaknya sudah cukup.
func should_burst_steam() -> bool:
	if steam_multiplier >= 1.0 or not is_alive():
		return false
	var steam: Dictionary = MonsterRules.get_trait(DataManager.get_enemy(unit_id), "steam_armor")
	return (
		current_hp <= get_max_hp() * DataManager.read_float(steam, "break_ratio", 0.0)
		or steam_cracks >= DataManager.read_int(steam, "cracks_needed", 1))


## Tabung uap pecah untuk selamanya: damage fisik kembali penuh dan DEF turun sebesar `def_loss`.
func burst_steam() -> void:
	steam_multiplier = 1.0
	_stats["def"] = maxi(0, _stats["def"] - DataManager.read_int(
		MonsterRules.get_trait(DataManager.get_enemy(unit_id), "steam_armor"), "def_loss", 0))
	BattleEffect.spawn(
		AURA_SCENE, get_parent(), global_position, BattleEffect.get_color("action_colors", "skill"))


## Benar bila HP-nya baru turun sampai `hp_ratio` pada sifat `last_order` dan fase keduanya belum dimulai.
func should_enrage() -> bool:
	if is_enraged or not is_alive() or team == Team.PARTY:
		return false
	var order: Dictionary = MonsterRules.get_trait(DataManager.get_enemy(unit_id), "last_order")
	return not order.is_empty() and (
		current_hp <= get_max_hp() * DataManager.read_float(order, "hp_ratio", 0.0))


## Memulai fase kedua: statistiknya berubah menurut `stat_bonus` (boleh negatif) dan giliran dihitung dari awal.
func enrage() -> void:
	is_enraged = true
	turns_taken = 0
	var order: Dictionary = MonsterRules.get_trait(DataManager.get_enemy(unit_id), "last_order")
	var bonus: Dictionary = DataManager.read_dict(order, "stat_bonus")
	for stat_key: String in bonus:
		_stats[stat_key] = maxi(0, _stats.get(stat_key, 0) + DataManager.read_int(bonus, stat_key, 0))
	BattleEffect.spawn(
		AURA_SCENE, get_parent(), global_position, BattleEffect.get_color("action_colors", "skill"))


func can_revive() -> bool:
	return not is_alive() and not has_escaped and _revive_ratio > 0.0


## Bangkit sekali dengan sebagian HP.
func revive() -> void:
	current_hp = maxi(1, roundi(get_max_hp() * _revive_ratio))
	_revive_ratio = 0.0
	_play_rise()
	BattleEffect.spawn(
		AURA_SCENE, get_parent(), global_position, BattleEffect.get_color("action_colors", "skill"))
	EventBus.battle_unit_changed.emit(self)


## Menampilkan lagi sprite yang sudah memudar karena tumbang.
func _play_rise() -> void:
	_tint_tween = _restart_tween(_tint_tween)
	_sprite.restore_lit_material()
	_sprite.modulate = Color(_base_tint, 1.0)
	show()
	_tint_tween.tween_interval(HURT_SECONDS)


## Berlari keluar arena dan tidak kembali.
func escape(threat: Vector3) -> void:
	has_escaped = true
	await play_flee(threat)
	current_hp = 0
	hide()
	EventBus.battle_unit_changed.emit(self)


## Menerapkan hasil aksi beserta reaksinya: angka melayang, bergetar, atau memudar.
## `shows_amount` dimatikan saat angkanya sudah tampil lewat `flinch()`.
func apply_result(result: DamageCalculator.HitResult, shows_amount: bool = true) -> void:
	_absorb_with_barrier(result)
	if shows_amount:
		_show_floating_text(result)
	if result.is_miss or result.is_blocked:
		return
	if result.is_revive and not is_alive():
		# Terjerat dan bertahan dari sebelum ia tumbang tidak ikut terbawa.
		is_bound = false
		is_defending = false
		_play_rise()
	var change: int = result.amount if result.is_heal else -result.amount
	current_hp = clampi(current_hp + change, 0, get_max_hp())
	if result.is_heal:
		BattleEffect.spawn(
			HEAL_SCENE, get_parent(), global_position, BattleEffect.get_color("action_colors", "heal"))
	else:
		_play_hurt(result.is_critical)
	if not is_alive():
		is_defending = false
		# Efek sihir berakhir saat ia tumbang.
		_stat_changes.clear()
		barrier = 0
		_play_defeat()
	EventBus.battle_unit_changed.emit(self)


## Pelindung menahan damage lebih dulu; `result.amount` menjadi sisa yang benar-benar mengenai HP.
func _absorb_with_barrier(result: DamageCalculator.HitResult) -> void:
	if barrier <= 0 or result.is_heal or result.is_miss or result.is_blocked:
		return
	var absorbed: int = mini(barrier, result.amount)
	barrier -= absorbed
	result.amount -= absorbed


## Bertahan dari pukulan mematikan dengan `last_stand` bagian HP-nya, sekali tiap pertarungan.
## Dipanggil TurnManager setelah aksinya selesai. `false` bila tidak berlaku.
func make_last_stand() -> bool:
	var ratio: float = get_passive("last_stand")
	if ratio <= 0.0 or has_made_last_stand or is_alive() or has_escaped:
		return false
	has_made_last_stand = true
	apply_result(DamageCalculator.create_revive(self, ratio))
	return true


## Warna sihir: warna elemen rune yang memuatnya, atau `vfx_color` rune yang tidak berelemen.
func get_spell_color(spell: Dictionary) -> Color:
	for rune_id: String in _rune_ids:
		var rune: Dictionary = DataManager.get_rune(rune_id)
		if not RuneRules.get_spells(rune).has(spell):
			continue
		var element: String = DataManager.read_optional_string(rune, "element")
		if not element.is_empty():
			return BattleEffect.get_color("element_colors", element)
		if rune.has("vfx_color"):
			return DataManager.read_color(rune, "vfx_color", Color.WHITE)
	return Color.WHITE


# --- Animasi aksi ---

## Memainkan ancang-ancang `action` terhadap `targets` dan selesai tepat saat aksinya kena.
## Resonansi punya urutannya sendiri (lihat TurnManager dan "Animasi Resonansi" di bawah).
func play_windup(action: BattleAction, targets: Array[BattleUnit]) -> void:
	match action.type:
		BattleAction.Type.ATTACK:
			await _play_attack(targets)
		BattleAction.Type.SKILL:
			if action.get_target_type() in ["self", "single_ally"]:
				_play_pose(&"cast")
				BattleEffect.spawn(AURA_SCENE, get_parent(), global_position,
					BattleEffect.get_color("action_colors", "skill"))
				await _wait(CAST_SECONDS)
			else:
				await _play_skill(targets)
		BattleAction.Type.RUNE:
			await _play_cast(action, targets)
		BattleAction.Type.ITEM:
			_play_pose(&"cast")
			BattleEffect.spawn(ITEM_SCENE, get_parent(), global_position,
				BattleEffect.get_color("action_colors", "item"))
			await _wait(ITEM_SECONDS)
		BattleAction.Type.DEFEND:
			# Kuda-kuda dan perisainya muncul dari `is_defending`.
			await _wait(DEFEND_SECONDS)


## Kembali ke formasi setelah aksinya kena.
func play_recovery() -> void:
	var is_recovering: bool = _sprite.show_recovery()
	if not position.is_zero_approx():
		var tween: Tween = create_tween()
		tween.tween_property(self, "position", Vector3.ZERO, RETREAT_SECONDS).set_trans(
			Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		await tween.finished
	elif _animation_player.current_animation == &"leap":
		await _animation_player.animation_finished
	elif is_recovering:
		await _wait(RETREAT_SECONDS)
	_sprite.show_idle(_idle_facing)
	_refresh_defend_pose()


## Berlari menjauhi `threat` sampai keluar arena.
func play_flee(threat: Vector3) -> void:
	is_defending = false
	_sprite.use_walking_sheet()
	var direction: Vector3 = _get_flee_direction(threat)
	await _lunge_to(
		global_position + direction * FLEE_DISTANCE,
		CharacterSprite3D.get_facing(Vector2(direction.x, direction.z)), FLEE_SECONDS)


## Baru berbalik, lalu terhadang dan kembali ke tempatnya.
func play_failed_flee(threat: Vector3) -> void:
	var direction: Vector3 = _get_flee_direction(threat)
	await _lunge_to(
		global_position + direction * FAILED_FLEE_DISTANCE,
		CharacterSprite3D.get_facing(Vector2(direction.x, direction.z)), FAILED_FLEE_SECONDS)
	await play_recovery()


func _get_flee_direction(threat: Vector3) -> Vector3:
	return ((global_position - threat) * Vector3(1.0, 0.0, 1.0)).normalized()


# --- Animasi Resonansi ---

## Aura menyala di kaki tiap anggota sebelum melesat.
func play_resonance_charge() -> void:
	_play_pose(&"cast")
	BattleEffect.spawn(
		AURA_SCENE, get_parent(), global_position, BattleEffect.get_color("action_colors", "unite_gold"))


## Melesat ke `destination` (posisi dunia) sambil meninggalkan bayangan.
func dash_to(destination: Vector3, seconds: float) -> void:
	var direction: Vector3 = global_position.direction_to(destination)
	var facing: CharacterSprite3D.Facing = CharacterSprite3D.get_facing(
		Vector2(direction.x, direction.z))
	var trail: Tween = create_tween()
	for index: int in AFTERIMAGE_COUNT:
		trail.tween_callback(_leave_afterimage)
		trail.tween_interval(seconds / AFTERIMAGE_COUNT)
	await _lunge_to(destination, facing, seconds)


## Satu pukulan ke `target`: kilatan tebasan, atau ledakan sihir berwarna elemen rune-nya.
func play_resonance_strike(target: BattleUnit, is_magic: bool, is_flipped: bool) -> void:
	_face(target.global_position)
	_play_pose(&"strike")
	if is_magic:
		BattleEffect.spawn(BURST_SCENE, get_parent(), target.global_position, _get_resonance_color())
	else:
		BattleEffect.spawn(
			SLASH_SCENE, get_parent(), target.global_position,
			BattleEffect.get_color("action_colors", "unite"), is_flipped)


## Terkena satu pukulan beruntun. Hanya tampilan; HP berkurang sekaligus di `apply_result()`.
func flinch(amount: int) -> void:
	_play_pose(&"hurt")
	_flash(HURT_TINT)
	var spread: Vector3 = Vector3(
		randf_range(-COMBO_TEXT_SPREAD, COMBO_TEXT_SPREAD), randf_range(-0.2, 0.2), 0.0)
	FloatingText.spawn(
		get_parent(), global_position + Vector3.UP * TEXT_HEIGHT + spread, str(amount),
		BattleEffect.get_color("text_colors", "damage"), COMBO_TEXT_SCALE)


## Menandai unit yang kehilangan giliran karena terkejut.
func set_staggered(is_staggered: bool) -> void:
	_stagger_label.visible = is_staggered
	_base_tint = STAGGERED_TINT if is_staggered else Color.WHITE
	if is_alive():
		_sprite.modulate = _base_tint


## Menyimpan HP dan charge ke GameState. Anggota yang tumbang bangkit dengan 1 HP.
func save_to_game_state() -> void:
	var state: GameState.CharacterState = GameState.get_character_state(unit_id)
	if state != null:
		state.current_hp = maxi(1, current_hp)
		state.spell_charges = spell_charges.duplicate()


func _get_charge_index(spell: Dictionary) -> int:
	return DataManager.read_int(spell, "spell_level", 1) - 1


## Senjata jarak dekat melesat ke depan target, ancang-ancang, lalu mengayun. Senjata proyektil
## menembak dari tempatnya. Tampilannya mengikuti `WeaponStyle`, bukan jangkauannya.
func _play_attack(targets: Array[BattleUnit]) -> void:
	var focus: Vector3 = UniteCinematic.get_center(targets)
	var direction: Vector3 = global_position.direction_to(focus)
	var facing: CharacterSprite3D.Facing = CharacterSprite3D.get_facing(
		Vector2(direction.x, direction.z))
	if _weapon_style.is_projectile:
		await _shoot(targets, direction, facing)
	else:
		await _swing(targets, focus, direction, facing)


func _swing(
		targets: Array[BattleUnit], focus: Vector3, direction: Vector3,
		facing: CharacterSprite3D.Facing) -> void:
	var stand: Vector3 = focus - direction * _weapon_style.stop_distance
	await _lunge_to(stand, facing, APPROACH_SECONDS)
	for index: int in _weapon_style.strikes:
		# Tebasan berikutnya menyambung dari tebasan sebelumnya, tanpa ancang-ancang lagi.
		var is_chained: bool = index > 0 and _sprite.has_battle_sheet()
		var windup_seconds: float = WINDUP_SECONDS if is_chained else _get_windup_seconds()
		if not is_chained:
			_sprite.show_windup(facing, windup_seconds)
		await _move_to(stand - direction * WINDUP_DISTANCE, windup_seconds, Tween.EASE_OUT)
		_play_pose(&"strike")
		if not is_chained:
			_sprite.show_strike(facing, BattleSprite3D.SWING_STAGE)
		await _move_to(stand + direction * FOLLOW_THROUGH_DISTANCE, SWING_SECONDS, Tween.EASE_IN)
		_sprite.show_strike(facing, BattleSprite3D.IMPACT_STAGE + index)
		for target: BattleUnit in targets:
			WeaponSlash.strike(
				WEAPON_SLASH_SCENE, get_parent(), target.global_position, _weapon_style,
				direction, index % 2 == 1)
		await _wait(STRIKE_SECONDS)


## Selesai saat proyektil terakhir mengenai target.
func _shoot(
		targets: Array[BattleUnit], direction: Vector3,
		facing: CharacterSprite3D.Facing) -> void:
	var stand: Vector3 = global_position
	var windup_seconds: float = maxf(APPROACH_SECONDS, _get_windup_seconds())
	_sprite.show_windup(facing, windup_seconds)
	_play_pose(_weapon_style.pose)
	await _move_to(stand - direction * WINDUP_DISTANCE, windup_seconds, Tween.EASE_OUT)
	_sprite.show_strike(facing, BattleSprite3D.SWING_STAGE)
	await _move_to(stand, SWING_SECONDS, Tween.EASE_OUT)
	_sprite.show_strike(facing, BattleSprite3D.IMPACT_STAGE)
	var flight_seconds: float = 0.0
	for index: int in _weapon_style.strikes:
		if index > 0:
			await _wait(VOLLEY_SECONDS)
		# Proyektil beruntun sedikit menyebar, naik turun dari tengah badan.
		var spread: float = (index - (_weapon_style.strikes - 1) * 0.5) * VOLLEY_SPREAD
		for target: BattleUnit in targets:
			flight_seconds = WeaponProjectile.launch(
				WEAPON_PROJECTILE_SCENE, get_parent(),
				_sprite.global_position + direction * MUZZLE_DISTANCE,
				target.global_position + Vector3.UP * (BODY_HEIGHT + spread), _weapon_style)
	await _wait(flight_seconds)


func _get_windup_seconds() -> float:
	return BattleSprite3D.WINDUP_SECONDS if _sprite.has_battle_sheet() else WINDUP_SECONDS


func _move_to(destination: Vector3, seconds: float, easing: Tween.EaseType) -> void:
	var tween: Tween = create_tween()
	tween.tween_property(self, "global_position", destination, seconds).set_trans(
		Tween.TRANS_QUAD).set_ease(easing)
	await tween.finished


## Skill musuh: menerjang dengan perisai terangkat, apa pun jangkauan senjatanya. Perisainya
## disembunyikan lagi oleh `play_recovery()`. Musuh dengan battle sheet memakai ayunan senjatanya
## sendiri, didahului aura.
func _play_skill(targets: Array[BattleUnit]) -> void:
	var color: Color = BattleEffect.get_color("action_colors", "skill")
	if _sprite.has_battle_sheet():
		BattleEffect.spawn(AURA_SCENE, get_parent(), global_position, color)
		await _wait(CAST_SECONDS)
		await _play_attack(targets)
		return
	var focus: Vector3 = UniteCinematic.get_center(targets)
	var direction: Vector3 = global_position.direction_to(focus)
	var facing: CharacterSprite3D.Facing = CharacterSprite3D.get_facing(
		Vector2(direction.x, direction.z))
	_shield.show()
	_play_pose(&"brace")
	BattleEffect.spawn(AURA_SCENE, get_parent(), global_position, color)
	await _wait(CAST_SECONDS)
	await _lunge_to(focus - direction * STRIKE_DISTANCE, facing, APPROACH_SECONDS)
	_play_pose(&"strike")
	_sprite.show_step(facing)
	for target: BattleUnit in targets:
		BattleEffect.spawn(BURST_SCENE, get_parent(), target.global_position, color)
	_shake_camera(CRITICAL_CAMERA_SHAKE)
	await _wait(STRIKE_SECONDS)


func _lunge_to(
		destination: Vector3, facing: CharacterSprite3D.Facing, seconds: float) -> void:
	var start: Vector3 = global_position
	var tween: Tween = create_tween()
	tween.tween_method(func(progress: float) -> void:
		global_position = start.lerp(destination, progress)
		_sprite.advance_walk(facing, get_process_delta_time() * 2.0),
		0.0, 1.0, seconds).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	await tween.finished


## Merapal menurut `cast_style` sihirnya, lalu SpellVfx memainkan efeknya sampai mengenai target.
## Efek pulih ditampilkan target sendiri lewat `apply_result()`.
func _play_cast(action: BattleAction, targets: Array[BattleUnit]) -> void:
	var style: Dictionary = SpellVfx.get_cast_style(action.data)
	var seconds: float = DataManager.read_float(style, "seconds", CAST_SECONDS)
	var step: float = DataManager.read_float(style, "step", 0.0)
	var direction: Vector3 = global_position.direction_to(UniteCinematic.get_center(targets))
	var points: Array[Vector3] = []
	for target: BattleUnit in targets:
		points.append(target.global_position)
	var vfx: SpellVfx = SpellVfx.create(get_parent(), action.data, get_spell_color(action.data))
	_play_pose(StringName(DataManager.read_string(style, "pose", "cast")))
	_sprite.show_cast(_idle_facing, seconds)
	vfx.play_cast(global_position, style, seconds)
	if step > 0.0:
		var stand: Vector3 = global_position
		await _move_to(stand - direction * step * 0.4, seconds, Tween.EASE_OUT)
		await _move_to(stand + direction * step, SWING_SECONDS, Tween.EASE_IN)
	else:
		await _wait(seconds)
	await vfx.play_travel(
		global_position + Vector3.UP * BODY_HEIGHT + direction * MUZZLE_DISTANCE, points)
	vfx.play_impact(points)
	vfx.finish()


func _play_hurt(is_critical: bool) -> void:
	_play_pose(&"hurt")
	_flash(HURT_TINT)
	_shake_camera(CRITICAL_CAMERA_SHAKE if is_critical else CAMERA_SHAKE)
	if is_defending:
		_tint_tween.tween_callback(_refresh_defend_pose)


func _flash(tint: Color) -> void:
	_sprite.modulate = tint
	_tint_tween = _restart_tween(_tint_tween)
	_tint_tween.tween_property(_sprite, "modulate", _base_tint, HURT_SECONDS)


func _face(world_position: Vector3) -> void:
	var direction: Vector3 = global_position.direction_to(world_position)
	_sprite.show_step(CharacterSprite3D.get_facing(Vector2(direction.x, direction.z)))


func _leave_afterimage() -> void:
	var ghost: Sprite3D = Sprite3D.new()
	ghost.texture = _sprite.texture
	ghost.hframes = _sprite.hframes
	ghost.vframes = _sprite.vframes
	ghost.frame = _sprite.frame
	ghost.flip_h = _sprite.flip_h
	ghost.pixel_size = _sprite.pixel_size
	ghost.billboard = _sprite.billboard
	ghost.texture_filter = _sprite.texture_filter
	ghost.modulate = Color(
		BattleEffect.get_color("action_colors", "unite_gold"), AFTERIMAGE_ALPHA)
	get_parent().add_child(ghost)
	ghost.global_position = _sprite.global_position
	var tween: Tween = ghost.create_tween()
	tween.tween_property(ghost, "modulate:a", 0.0, AFTERIMAGE_SECONDS)
	tween.tween_callback(ghost.queue_free)


## Warna elemen rune pertama yang berelemen, atau emas bila tidak ada.
func _get_resonance_color() -> Color:
	for rune_id: String in _rune_ids:
		var element: String = DataManager.read_optional_string(DataManager.get_rune(rune_id), "element")
		if not element.is_empty():
			return BattleEffect.get_color("element_colors", element)
	return BattleEffect.get_color("action_colors", "unite_gold")


func _play_defeat() -> void:
	_stagger_label.hide()
	# Alpha cut hanya mengenal tampak atau hilang, jadi dimatikan agar bisa memudar.
	_sprite.use_plain_material()
	_sprite.alpha_cut = SpriteBase3D.ALPHA_CUT_DISABLED
	_tint_tween = _restart_tween(_tint_tween)
	_tint_tween.tween_interval(HURT_SECONDS * 0.5)
	_tint_tween.tween_property(_sprite, "modulate:a", 0.0, FADE_SECONDS)
	_tint_tween.tween_callback(hide)


func _refresh_bound_look() -> void:
	_stagger_label.text = DataManager.read_string(
		DataManager.get_entry("battle_text", "labels"), "bound" if is_bound else "staggered", "")
	_stagger_label.visible = is_bound
	_base_tint = STAGGERED_TINT if is_bound else Color.WHITE
	if is_alive():
		_flash(_base_tint)


func _refresh_defend_pose() -> void:
	if not is_node_ready():
		return
	_shield.visible = is_defending or shell_multiplier < 1.0
	_play_pose(&"brace" if is_defending else &"RESET")


func _play_pose(pose_name: StringName) -> void:
	if _animation_player.current_animation == pose_name:
		_animation_player.stop()
	_animation_player.play(pose_name, POSE_BLEND_SECONDS)


func _show_floating_text(result: DamageCalculator.HitResult) -> void:
	var key: String = "damage"
	if result.is_miss:
		key = "miss"
	elif result.is_blocked:
		key = "block"
	elif result.is_heal:
		key = "heal"
	elif result.is_critical:
		key = "critical"
	var texts: Dictionary = DataManager.get_entry("battle_text", "floating")
	var text: String = (
		DataManager.read_string(texts, key, "") if texts.has(key) else "{amount}")
	FloatingText.spawn(
		get_parent(), global_position + Vector3.UP * TEXT_HEIGHT,
		text.format({"amount": result.amount}), BattleEffect.get_color("text_colors", key),
		CRITICAL_TEXT_SCALE if result.is_critical else 1.0)


func _shake_camera(strength: float) -> void:
	var camera: Camera3D = get_viewport().get_camera_3d()
	if camera == null:
		return
	var tween: Tween = camera.create_tween()
	tween.tween_method(func(remaining: float) -> void:
		camera.h_offset = randf_range(-strength, strength) * remaining
		camera.v_offset = randf_range(-strength, strength) * remaining,
		1.0, 0.0, HURT_SECONDS)


func _restart_tween(tween: Tween) -> Tween:
	if tween != null:
		tween.kill()
	return create_tween()


func _wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout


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
	if weapon.has("base_magic_damage"):
		weapon_magic = DataManager.read_int(weapon, "base_magic_damage", 0)
	weapon_range = DataManager.read_string(weapon, "range", "S")
	_weapon_style = WeaponStyle.load_for(weapon)

	_sprite.setup(data)
	_stagger_label.text = DataManager.read_string(
		DataManager.get_entry("battle_text", "labels"), "staggered", "")
	# Party di kanan bawah dan musuh di kiri atas, jadi keduanya saling berhadapan.
	_idle_facing = (
		CharacterSprite3D.Facing.UP_LEFT if team == Team.PARTY
		else CharacterSprite3D.Facing.DOWN_RIGHT)
	_sprite.show_idle(_idle_facing)
	_shield.position.x = -SHIELD_OFFSET if team == Team.PARTY else SHIELD_OFFSET
