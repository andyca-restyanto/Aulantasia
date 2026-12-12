extends Node
## State runtime permainan: flag cerita, roster karakter yang direkrut, Gema Cakrawala,
## formasi party, dan inventori. Juga menyimpan dan memuatnya dari `SAVE_PATH`.
##
## Data statis dibaca dari DataManager (harus terdaftar lebih dulu di autoload).
## Setiap perubahan diumumkan lewat EventBus.

const PARTY_SIZE: int = 6
## Slot 0-2 = baris depan, slot 3-5 = baris belakang.
const FRONT_ROW_SIZE: int = 3
const EMPTY_SLOT: String = ""
const STARTING_LEVEL: int = 1
## Spell dibagi menjadi level 1-4, masing-masing dengan jatah charge sendiri.
const SPELL_LEVEL_COUNT: int = 4
## Nilai `category` di `items.json`.
const CATEGORY_CONSUMABLE: String = "consumable"
const CATEGORY_KEY: String = "key"

const SAVE_PATH: String = "user://savegame.json"
## Naikkan bila bentuk simpanan berubah; simpanan versi lain ditolak.
const SAVE_VERSION: int = 1


## State satu karakter yang sudah direkrut; nilai awalnya dari `characters.json`.
class CharacterState extends RefCounted:
	var character_id: String = ""
	var level: int = STARTING_LEVEL
	var current_hp: int = 0
	var weapon_level: int = 1
	## Nama slot (`head`, `right_hand`, `left_hand`) -> ID rune, `""` jika kosong.
	var equipped_runes: Dictionary[String, String] = {}
	## Sisa spell charge; indeks 0 = spell level 1.
	var spell_charges: Array[int] = []
	## Batas charge saat terakhir dihitung, untuk mendeteksi spell yang baru terbuka.
	var max_spell_charges: Array[int] = []


## Anggota party aktif (maksimal `PARTY_SIZE`) tanpa slot kosong, urut dari slot 0.
## Hanya untuk dibaca; posisi barisnya ada di `get_party_slots()`.
var active_party: Array[String]:
	get:
		return _party_slots.filter(func(id: String) -> bool: return id != EMPTY_SLOT)

## Karakter yang sudah direkrut tetapi tidak ada di 6 slot party aktif, urut waktu perekrutan.
## Hanya untuk dibaca: dihitung dari roster, jadi berubah sendiri setelah perekrutan
## (`EventBus.character_recruited`) atau perubahan formasi (`EventBus.party_changed`).
var reserve_party: Array[String]:
	get:
		return get_recruited_ids().filter(
			func(id: String) -> bool: return not _party_slots.has(id))

## Gema Cakrawala yang sudah terkumpul: `echo_number` -> ID karakter, urut nomor.
## Hanya untuk dibaca; karakter tanpa nomor Gema tidak dihitung.
var recruited_echoes: Dictionary[int, String]:
	get:
		return _collect_recruited_echoes()

## ID item kunci yang sedang dimiliki. Hanya untuk dibaca; ubah lewat `add_item()`/`remove_item()`.
var key_items: Array[String]:
	get:
		return get_owned_item_ids(CATEGORY_KEY)

## Nomor chapter terakhir yang tamat; 0 di awal permainan.
var completed_chapter: int = 0

var _flags: Dictionary[String, bool] = {}
var _roster: Dictionary[String, CharacterState] = {}
var _party_slots: Array[String] = []
var _item_counts: Dictionary[String, int] = {}


func _ready() -> void:
	start_new_game()


## Mereset seluruh state, lalu merekrut karakter dengan `recruited_by_default`.
func start_new_game() -> void:
	_flags.clear()
	_roster.clear()
	_item_counts.clear()
	completed_chapter = 0
	for item_id: String in DataManager.get_ids("items"):
		_item_counts[item_id] = DataManager.read_int(
			DataManager.get_item(item_id), "starting_quantity", 0)
	_party_slots.resize(PARTY_SIZE)
	_party_slots.fill(EMPTY_SLOT)
	EventBus.party_changed.emit(get_party_slots())
	for character_id: String in DataManager.get_ids("characters"):
		if DataManager.read_bool(
				DataManager.get_character(character_id), "recruited_by_default", false):
			recruit_character(character_id)


# --- Simpan & muat ---

func has_save() -> bool:
	return FileAccess.file_exists(SAVE_PATH)


## Menyimpan seluruh state beserta lokasi pemain. Mengembalikan `false` jika gagal ditulis.
func save_game() -> bool:
	var roster: Dictionary = {}
	for character_id: String in _roster:
		var state: CharacterState = _roster[character_id]
		roster[character_id] = {
			"level": state.level,
			"current_hp": state.current_hp,
			"weapon_level": state.weapon_level,
			"equipped_runes": state.equipped_runes,
			"spell_charges": state.spell_charges,
		}
	var data: Dictionary = {
		"version": SAVE_VERSION,
		"location": SceneFlow.get_location(),
		"completed_chapter": completed_chapter,
		"flags": _flags,
		"party_slots": _party_slots,
		"items": _item_counts,
		"roster": roster,
	}
	# Ditulis ke file sementara dulu agar simpanan lama tetap utuh bila penulisan gagal.
	var temporary_path: String = SAVE_PATH + ".tmp"
	var file: FileAccess = FileAccess.open(temporary_path, FileAccess.WRITE)
	if file == null:
		push_warning("GameState: gagal menulis simpanan (%s)." % error_string(
			FileAccess.get_open_error()))
		return false
	# Urutan kunci dipertahankan: urutan roster = urutan perekrutan.
	var is_written: bool = file.store_string(JSON.stringify(data, "\t", false))
	file.close()
	return is_written and DirAccess.rename_absolute(temporary_path, SAVE_PATH) == OK


## Mengganti seluruh state dengan isi simpanan, lalu pindah ke lokasinya.
## Mengembalikan `false` tanpa mengubah apa pun jika simpanan tidak ada atau rusak.
func load_game() -> bool:
	var data: Dictionary = _read_save()
	if data.is_empty():
		return false
	completed_chapter = DataManager.read_int(data, "completed_chapter", 0)
	_flags.clear()
	var saved_flags: Dictionary = data["flags"]
	for flag_name: String in saved_flags:
		_flags[flag_name] = DataManager.read_bool(saved_flags, flag_name, false)

	var saved_items: Dictionary = data["items"]
	_item_counts.clear()
	for item_id: String in DataManager.get_ids("items"):
		_item_counts[item_id] = (
			DataManager.read_int(saved_items, item_id, 0) if saved_items.has(item_id) else 0)

	_restore_roster(data["roster"])
	var saved_slots: Array = data["party_slots"]
	for slot: int in PARTY_SIZE:
		var character_id: Variant = saved_slots[slot]
		_party_slots[slot] = (
			str(character_id) if is_recruited(str(character_id)) else EMPTY_SLOT)
	EventBus.party_changed.emit(get_party_slots())
	SceneFlow.restore_location(data["location"])
	return true


## Membaca dan memeriksa simpanan. Mengembalikan `{}` jika tidak bisa dipakai.
func _read_save() -> Dictionary:
	if not has_save():
		return {}
	var json: JSON = JSON.new()
	if json.parse(FileAccess.get_file_as_string(SAVE_PATH)) != OK or not json.data is Dictionary:
		push_warning("GameState: isi simpanan bukan JSON yang valid.")
		return {}
	var data: Dictionary = json.data
	if data.get("version") != float(SAVE_VERSION):
		push_warning("GameState: versi simpanan tidak didukung.")
		return {}
	for key: String in ["location", "flags", "items", "roster"]:
		if not data.get(key) is Dictionary:
			push_warning("GameState: simpanan tidak punya '%s'." % key)
			return {}
	if not data.get("party_slots") is Array or (data["party_slots"] as Array).size() != PARTY_SIZE:
		push_warning("GameState: formasi party di simpanan tidak valid.")
		return {}
	var saved_roster: Dictionary = data["roster"]
	var has_member: bool = (data["party_slots"] as Array).any(
		func(id: Variant) -> bool:
			return (
				id is String and saved_roster.get(id) is Dictionary
				and DataManager.has_entry("characters", str(id))))
	if not has_member or not SceneFlow.is_location_valid(data["location"]):
		push_warning("GameState: party atau lokasi di simpanan tidak valid.")
		return {}
	return data


func _restore_roster(saved_roster: Dictionary) -> void:
	_roster.clear()
	for character_id: String in saved_roster:
		if not DataManager.has_entry("characters", character_id):
			push_warning("GameState: karakter '%s' di simpanan sudah tidak ada." % character_id)
			continue
		var saved: Dictionary = DataManager.read_dict(saved_roster, character_id)
		var state: CharacterState = _create_character_state(
			character_id, DataManager.get_character(character_id))
		state.level = DataManager.read_int(saved, "level", state.level)
		state.current_hp = clampi(
			DataManager.read_int(saved, "current_hp", state.current_hp), 1, state.current_hp)
		state.weapon_level = DataManager.read_int(saved, "weapon_level", state.weapon_level)
		var saved_runes: Dictionary = DataManager.read_dict(saved, "equipped_runes")
		for slot_name: String in state.equipped_runes:
			var rune_id: String = DataManager.read_optional_string(saved_runes, slot_name)
			state.equipped_runes[slot_name] = (
				rune_id if DataManager.has_entry("runes", rune_id) else "")
		_roster[character_id] = state
	# Batas charge bergantung pada jumlah Gema, jadi dihitung setelah roster lengkap.
	for character_id: String in _roster:
		var state: CharacterState = _roster[character_id]
		var saved_charges: Array = DataManager.read_array(
			DataManager.read_dict(saved_roster, character_id), "spell_charges")
		state.max_spell_charges = get_max_spell_charges(state)
		for index: int in SPELL_LEVEL_COUNT:
			var charge: Variant = saved_charges[index] if index < saved_charges.size() else 0.0
			state.spell_charges[index] = clampi(
				int(charge as float) if charge is float else 0, 0, state.max_spell_charges[index])


# --- Flag cerita ---

func get_flag(flag_name: String) -> bool:
	return _flags.get(flag_name, false)


func set_flag(flag_name: String, value: bool = true) -> void:
	if get_flag(flag_name) == value:
		return
	_flags[flag_name] = value
	_refresh_spell_charges()
	EventBus.flag_changed.emit(flag_name, value)


# --- Roster ---

func is_recruited(character_id: String) -> bool:
	return _roster.has(character_id)


func get_recruited_ids() -> Array[String]:
	return _roster.keys()


## Mengembalikan state karakter, atau `null` jika belum direkrut.
func get_character_state(character_id: String) -> CharacterState:
	return _roster.get(character_id)


## Menambahkan karakter ke roster dan ke slot party kosong pertama. Bila 6 slot sudah penuh,
## karakter masuk `reserve_party`.
## Mengembalikan `false` jika sudah direkrut, tidak dikenal, atau tidak bisa direkrut.
func recruit_character(character_id: String) -> bool:
	if is_recruited(character_id):
		return false
	var data: Dictionary = DataManager.get_character(character_id)
	if data.is_empty():
		return false
	if not DataManager.read_bool(data, "recruitable", false):
		push_warning("GameState: karakter '%s' tidak bisa direkrut." % character_id)
		return false

	_roster[character_id] = _create_character_state(character_id, data)
	_refresh_spell_charges()
	EventBus.character_recruited.emit(character_id)
	var empty_slot: int = _party_slots.find(EMPTY_SLOT)
	if empty_slot != -1:
		set_party_slot(empty_slot, character_id)
	return true


## Memasang rune ke slot karakter; `rune_id` kosong = melepas. Charge spell barunya langsung penuh.
func equip_rune(character_id: String, slot_name: String, rune_id: String) -> bool:
	var state: CharacterState = get_character_state(character_id)
	if state == null or not state.equipped_runes.has(slot_name):
		push_warning("GameState: '%s' tidak punya slot rune '%s'." % [character_id, slot_name])
		return false
	if not rune_id.is_empty() and not DataManager.has_entry("runes", rune_id):
		push_warning("GameState: rune '%s' tidak dikenal." % rune_id)
		return false
	state.equipped_runes[slot_name] = rune_id
	_refresh_spell_charges()
	EventBus.rune_equipped.emit(character_id, slot_name, rune_id)
	return true


## Memulihkan HP dan spell charge semua karakter yang direkrut, termasuk cadangan.
func heal_all_party() -> void:
	for character_id: String in _roster:
		var state: CharacterState = _roster[character_id]
		state.current_hp = _get_max_hp(character_id)
		state.spell_charges = get_max_spell_charges(state)


## Charge maksimum per level spell: jumlah `max_charges` semua spell level itu
## dari rune yang terpasang. Indeks 0 = spell level 1.
func get_max_spell_charges(state: CharacterState) -> Array[int]:
	var max_charges: Array[int] = []
	max_charges.resize(SPELL_LEVEL_COUNT)
	max_charges.fill(0)
	for spell: Dictionary in get_equipped_spells(state):
		max_charges[DataManager.read_int(spell, "spell_level", 1) - 1] += DataManager.read_int(
			spell, "max_charges", 0)
	return max_charges


## Entri spell yang sudah terbuka dari semua rune yang terpasang
## (spell dengan level di luar 1-4 diabaikan).
func get_equipped_spells(state: CharacterState) -> Array[Dictionary]:
	return _get_rune_spells(state).filter(is_spell_unlocked)


## Entri spell dari rune yang terpasang yang `unlock_condition`-nya belum terpenuhi.
func get_locked_spells(state: CharacterState) -> Array[Dictionary]:
	return _get_rune_spells(state).filter(
		func(spell: Dictionary) -> bool: return not is_spell_unlocked(spell))


func _get_rune_spells(state: CharacterState) -> Array[Dictionary]:
	var spells: Array[Dictionary] = []
	for rune_id: String in state.equipped_runes.values():
		if rune_id.is_empty():
			continue
		for spell: Variant in DataManager.read_array(DataManager.get_rune(rune_id), "spells"):
			var spell_data: Dictionary = spell if spell is Dictionary else {}
			var level: int = DataManager.read_int(spell_data, "spell_level", 0)
			if level < 1 or level > SPELL_LEVEL_COUNT:
				push_warning("GameState: spell_level %d di rune '%s' tidak valid." % [level, rune_id])
				continue
			spells.append(spell_data)
	return spells


# --- Inventori ---

func get_item_count(item_id: String) -> int:
	return _item_counts.get(item_id, 0)


## ID item dalam satu kategori yang jumlahnya lebih dari nol.
func get_owned_item_ids(category: String) -> Array[String]:
	return _item_counts.keys().filter(
		func(item_id: String) -> bool:
			return (
				_item_counts[item_id] > 0
				and DataManager.read_string(
					DataManager.get_item(item_id), "category", "") == category))


func add_item(item_id: String, amount: int = 1) -> void:
	if amount <= 0 or not DataManager.has_entry("items", item_id):
		push_warning("GameState: tidak bisa menambah %d item '%s'." % [amount, item_id])
		return
	_set_item_count(item_id, get_item_count(item_id) + amount)


## Mengurangi item. Mengembalikan `false` tanpa mengubah apa pun jika jumlahnya kurang.
func remove_item(item_id: String, amount: int = 1) -> bool:
	if amount <= 0 or get_item_count(item_id) < amount:
		return false
	_set_item_count(item_id, get_item_count(item_id) - amount)
	return true


# --- Party ---

## Salinan 6 slot party; slot kosong berisi `EMPTY_SLOT`.
func get_party_slots() -> Array[String]:
	return _party_slots.duplicate()


## Pemimpin party yang tampil di field: anggota di slot terisi pertama.
func get_party_leader() -> String:
	var members: Array[String] = active_party
	return EMPTY_SLOT if members.is_empty() else members[0]


func is_front_row(slot: int) -> bool:
	return slot >= 0 and slot < FRONT_ROW_SIZE


## Menempatkan karakter di sebuah slot. Jika ia sudah ada di slot lain, keduanya bertukar;
## jika ia dari `reserve_party`, penghuni lama slot itu menjadi cadangan.
func set_party_slot(slot: int, character_id: String) -> bool:
	if slot < 0 or slot >= PARTY_SIZE:
		push_warning("GameState: slot party %d di luar 0-%d." % [slot, PARTY_SIZE - 1])
		return false
	if not is_recruited(character_id):
		push_warning("GameState: '%s' belum direkrut." % character_id)
		return false
	var previous_slot: int = _party_slots.find(character_id)
	if previous_slot == slot:
		return true
	if previous_slot != -1:
		_party_slots[previous_slot] = _party_slots[slot]
	_party_slots[slot] = character_id
	EventBus.party_changed.emit(get_party_slots())
	return true


## Memindahkan penghuni slot ke `reserve_party`. Anggota terakhir tidak bisa dikeluarkan.
func clear_party_slot(slot: int) -> bool:
	if slot < 0 or slot >= PARTY_SIZE or _party_slots[slot] == EMPTY_SLOT:
		return false
	if active_party.size() <= 1:
		push_warning("GameState: party tidak boleh kosong.")
		return false
	_party_slots[slot] = EMPTY_SLOT
	EventBus.party_changed.emit(get_party_slots())
	return true


# --- Dialog ---

## Memeriksa `trigger_condition` dialog. Tanpa kondisi berarti selalu bisa dipicu.
func can_trigger_dialogue(dialogue_id: String) -> bool:
	var dialogue: Dictionary = DataManager.get_dialogue(dialogue_id)
	if dialogue.is_empty():
		return false
	if not dialogue.has("trigger_condition"):
		return true
	return is_condition_met(DataManager.read_dict(dialogue, "trigger_condition"))


## Memeriksa object kondisi dari JSON; semua kuncinya harus terpenuhi. Object kosong selalu terpenuhi.
func is_condition_met(condition: Dictionary) -> bool:
	for key: String in condition:
		var target: String = DataManager.read_string(condition, key, "")
		match key:
			"required_flag":
				if not get_flag(target):
					return false
			# Mencegah adegan sekali jalan terulang.
			"blocked_by_flag":
				if get_flag(target):
					return false
			"not_recruited":
				if is_recruited(target):
					return false
			"required_item":
				if get_item_count(target) <= 0:
					return false
			_:
				push_warning("GameState: kondisi '%s' tidak dikenal." % key)
				return false
	return true


## Menjalankan `actions` dari sebuah node dialog (node tanpa `actions` diabaikan).
func apply_dialogue_actions(node: Dictionary) -> void:
	if not node.has("actions"):
		return
	for action: Variant in DataManager.read_array(node, "actions"):
		if action is Dictionary:
			_apply_action(action)
		else:
			push_warning("GameState: aksi dialog harus berupa object.")


func _set_item_count(item_id: String, count: int) -> void:
	_item_counts[item_id] = count
	EventBus.item_count_changed.emit(item_id, count)


func _apply_action(action: Dictionary) -> void:
	var type: String = DataManager.read_string(action, "type", "")
	match type:
		"recruit_character":
			recruit_character(DataManager.read_string(action, "target_id", ""))
		"set_flag":
			var flag_name: String = DataManager.read_string(action, "flag_name", "")
			if not flag_name.is_empty():
				set_flag(flag_name, DataManager.read_bool(action, "value", true))
		"give_item":
			add_item(
				DataManager.read_string(action, "item_id", ""),
				DataManager.read_int(action, "amount", 1))
		"consume_item":
			var item_id: String = DataManager.read_string(action, "item_id", "")
			if not remove_item(item_id, DataManager.read_int(action, "amount", 1)):
				push_warning("GameState: item '%s' tidak cukup untuk aksi dialog." % item_id)
		"equip_rune":
			equip_rune(
				DataManager.read_string(action, "target_id", ""),
				DataManager.read_string(action, "slot", ""),
				DataManager.read_string(action, "rune_id", ""))
		"heal_all_party":
			heal_all_party()
		"change_scene":
			EventBus.scene_change_requested.emit(
				DataManager.read_string(action, "scene_path", ""),
				DataManager.read_optional_string(action, "spawn_id"))
		"start_battle":
			EventBus.battle_requested.emit(BattleRequest.from_action(action))
		"trigger_chapter_end":
			completed_chapter = DataManager.read_int(action, "chapter_number", completed_chapter)
			EventBus.chapter_ended.emit(completed_chapter)
			EventBus.scene_change_requested.emit(
				DataManager.read_string(action, "next_scene", ""), "")
		_:
			push_warning("GameState: tipe aksi dialog '%s' tidak dikenal." % type)


## Memeriksa `unlock_condition` spell (opsional) di `runes.json`.
func is_spell_unlocked(spell: Dictionary) -> bool:
	if not spell.has("unlock_condition"):
		return true
	var condition: Dictionary = DataManager.read_dict(spell, "unlock_condition")
	var type: String = DataManager.read_string(condition, "type", "")
	match type:
		"flag":
			return get_flag(DataManager.read_string(condition, "flag_name", ""))
		"echo_count":
			return recruited_echoes.size() >= DataManager.read_int(condition, "required_count", 0)
	push_warning("GameState: unlock_condition '%s' tidak dikenal." % type)
	return false


## Menyesuaikan charge setelah rune, flag, atau jumlah Gema berubah:
## spell yang baru terbuka mulai dengan charge penuh, sisa charge lain tidak berubah.
func _refresh_spell_charges() -> void:
	for state: CharacterState in _roster.values():
		var new_max: Array[int] = get_max_spell_charges(state)
		for index: int in SPELL_LEVEL_COUNT:
			var gained: int = maxi(0, new_max[index] - state.max_spell_charges[index])
			state.spell_charges[index] = mini(state.spell_charges[index] + gained, new_max[index])
		state.max_spell_charges = new_max


func _get_max_hp(character_id: String) -> int:
	return DataManager.read_int(
		DataManager.read_dict(DataManager.get_character(character_id), "base_stats"), "hp", 1)


func _collect_recruited_echoes() -> Dictionary[int, String]:
	var found: Dictionary[int, String] = {}
	for character_id: String in _roster:
		var data: Dictionary = DataManager.get_character(character_id)
		if data.get("echo_number") == null:
			continue
		var number: int = DataManager.read_int(data, "echo_number", 0)
		if found.has(number):
			push_warning("GameState: Gema nomor %d dipakai '%s' dan '%s'." % [
				number, found[number], character_id])
			continue
		found[number] = character_id
	found.sort()
	return found


func _create_character_state(character_id: String, data: Dictionary) -> CharacterState:
	var state: CharacterState = CharacterState.new()
	state.character_id = character_id
	state.current_hp = _get_max_hp(character_id)
	state.weapon_level = DataManager.read_int(DataManager.read_dict(data, "weapon"), "level", 1)
	var rune_slots: Dictionary = DataManager.read_dict(data, "rune_slots")
	for slot_name: String in rune_slots:
		state.equipped_runes[slot_name] = DataManager.read_optional_string(
			DataManager.read_dict(rune_slots, slot_name), "equipped_rune_id")
	state.max_spell_charges = get_max_spell_charges(state)
	state.spell_charges = state.max_spell_charges.duplicate()
	return state
