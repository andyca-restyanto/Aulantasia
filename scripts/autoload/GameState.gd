extends Node
## State runtime permainan: flag cerita, roster karakter yang direkrut, dan formasi party.
##
## Data statis dibaca dari DataManager (harus terdaftar lebih dulu di autoload).
## Setiap perubahan diumumkan lewat EventBus.

const PARTY_SIZE: int = 6
## Slot 0-2 = baris depan, slot 3-5 = baris belakang.
const FRONT_ROW_SIZE: int = 3
const EMPTY_SLOT: String = ""
const STARTING_LEVEL: int = 1


## State satu karakter yang sudah direkrut; nilai awalnya dari `characters.json`.
class CharacterState extends RefCounted:
	var character_id: String = ""
	var level: int = STARTING_LEVEL
	var current_hp: int = 0
	var weapon_level: int = 1
	## Nama slot (`head`, `right_hand`, `left_hand`) -> ID rune, `""` jika kosong.
	var equipped_runes: Dictionary[String, String] = {}


var _flags: Dictionary[String, bool] = {}
var _roster: Dictionary[String, CharacterState] = {}
var _party_slots: Array[String] = []


func _ready() -> void:
	start_new_game()


## Mereset seluruh state, lalu merekrut karakter dengan `recruited_by_default`.
func start_new_game() -> void:
	_flags.clear()
	_roster.clear()
	_party_slots.resize(PARTY_SIZE)
	_party_slots.fill(EMPTY_SLOT)
	EventBus.party_changed.emit(get_party_slots())
	for character_id: String in DataManager.get_ids("characters"):
		if DataManager.read_bool(
				DataManager.get_character(character_id), "recruited_by_default", false):
			recruit_character(character_id)


# --- Flag cerita ---

func get_flag(flag_name: String) -> bool:
	return _flags.get(flag_name, false)


func set_flag(flag_name: String, value: bool = true) -> void:
	if get_flag(flag_name) == value:
		return
	_flags[flag_name] = value
	EventBus.flag_changed.emit(flag_name, value)


# --- Roster ---

func is_recruited(character_id: String) -> bool:
	return _roster.has(character_id)


func get_recruited_ids() -> Array[String]:
	return _roster.keys()


## Mengembalikan state karakter, atau `null` jika belum direkrut.
func get_character_state(character_id: String) -> CharacterState:
	return _roster.get(character_id)


## Menambahkan karakter ke roster dan ke slot party kosong pertama (bila ada).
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
	EventBus.character_recruited.emit(character_id)
	var empty_slot: int = _party_slots.find(EMPTY_SLOT)
	if empty_slot != -1:
		set_party_slot(empty_slot, character_id)
	return true


# --- Party ---

## Salinan 6 slot party; slot kosong berisi `EMPTY_SLOT`.
func get_party_slots() -> Array[String]:
	return _party_slots.duplicate()


## ID anggota party tanpa slot kosong, urut dari slot 0.
func get_party_members() -> Array[String]:
	return _party_slots.filter(func(id: String) -> bool: return id != EMPTY_SLOT)


## Pemimpin party yang tampil di field: anggota di slot terisi pertama.
func get_party_leader() -> String:
	var members: Array[String] = get_party_members()
	return EMPTY_SLOT if members.is_empty() else members[0]


func is_front_row(slot: int) -> bool:
	return slot >= 0 and slot < FRONT_ROW_SIZE


## Menempatkan karakter di sebuah slot. Jika ia sudah ada di slot lain, keduanya bertukar.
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


## Mengosongkan slot party. Anggota terakhir tidak bisa dikeluarkan.
func clear_party_slot(slot: int) -> bool:
	if slot < 0 or slot >= PARTY_SIZE or _party_slots[slot] == EMPTY_SLOT:
		return false
	if get_party_members().size() <= 1:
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
	var condition: Dictionary = DataManager.read_dict(dialogue, "trigger_condition")
	for key: String in condition:
		var target: String = DataManager.read_string(condition, key, "")
		match key:
			"required_flag":
				if not get_flag(target):
					return false
			"not_recruited":
				if is_recruited(target):
					return false
			_:
				push_warning("GameState: kondisi '%s' di dialog '%s' tidak dikenal." % [key, dialogue_id])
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


func _apply_action(action: Dictionary) -> void:
	var type: String = DataManager.read_string(action, "type", "")
	match type:
		"recruit_character":
			recruit_character(DataManager.read_string(action, "target_id", ""))
		"set_flag":
			var flag_name: String = DataManager.read_string(action, "flag_name", "")
			if not flag_name.is_empty():
				set_flag(flag_name, DataManager.read_bool(action, "value", true))
		_:
			push_warning("GameState: tipe aksi dialog '%s' tidak dikenal." % type)


func _create_character_state(character_id: String, data: Dictionary) -> CharacterState:
	var state: CharacterState = CharacterState.new()
	state.character_id = character_id
	state.current_hp = DataManager.read_int(DataManager.read_dict(data, "base_stats"), "hp", 1)
	state.weapon_level = DataManager.read_int(DataManager.read_dict(data, "weapon"), "level", 1)
	var rune_slots: Dictionary = DataManager.read_dict(data, "rune_slots")
	for slot_name: String in rune_slots:
		state.equipped_runes[slot_name] = DataManager.read_optional_string(
			DataManager.read_dict(rune_slots, slot_name), "equipped_rune_id")
	return state
