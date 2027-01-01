extends Node
## State runtime permainan: flag cerita, roster karakter yang direkrut, Gema Cakrawala,
## formasi party, inventori, dan uang. Juga menyimpan dan memuatnya dari
## `SAVE_SLOT_COUNT` slot (`SAVE_PATH_FORMAT`).
##
## Data statis dibaca dari DataManager (harus terdaftar lebih dulu di autoload).
## Setiap perubahan diumumkan lewat EventBus.

## Biaya satu kali memakai sihir, dari jatah charge di level sihirnya.
const SPELL_CHARGE_COST: int = 1
const PARTY_SIZE: int = 6
## Batas `guest_party`.
const GUEST_SIZE: int = 2
## Slot 0-2 = baris depan, slot 3-5 = baris belakang.
const FRONT_ROW_SIZE: int = 3
const EMPTY_SLOT: String = ""
const STARTING_LEVEL: int = 1
## Nilai `effect_type` dan `target` di `items_equip.json`.
const EFFECT_HEAL: String = "heal"
const EFFECT_RESTORE_CHARGES: String = "restore_charges"
const FIELD_EFFECTS: Array[String] = [EFFECT_HEAL, EFFECT_RESTORE_CHARGES]
const TARGET_ALL_ALLIES: String = "all_allies"
## Nilai `category` di `items_equip.json`.
const CATEGORY_CONSUMABLE: String = "consumable"
const CATEGORY_KEY: String = "key"
const CATEGORY_EQUIPMENT: String = "equipment"
## Aliansi: anggota tetap yang dihitung sebagai Gema Cakrawala.
const RECRUIT_ALLIANCE: String = "alliance"
## Guest: ikut berbicara selama alur cerita. Tidak bertarung, tidak mendapat EXP,
## perlengkapannya tidak bisa diubah, dan tidak dihitung sebagai Gema.
const RECRUIT_GUEST: String = "guest"

const SAVE_SLOT_COUNT: int = 3
const SAVE_PATH_FORMAT: String = "user://save_slot_%d.save"
## Nilai nomor slot yang berarti "tidak ada"; slot dihitung dari 1.
const NO_SAVE_SLOT: int = 0
## Simpanan tunggal dari sebelum ada slot: disalin ke slot 1 bila semua slot masih kosong, dan
## tidak pernah diubah atau dihapus.
const LEGACY_SAVE_PATH: String = "user://savegame.json"
## Menyala saat Prasasti Cakrawala pertama kali dibuka; sejak itu Nama Gema tampil di PartyMenu.
const TABLET_UNLOCKED_FLAG: String = "castle_tablet_unlocked"
## Naikkan bila bentuk simpanan berubah; simpanan versi lain ditolak.
const SAVE_VERSION: int = 1
## Sub-story yang bisa terlewat; kuncinya flag penyelesaiannya.
const MISSABLE_TABLE: String = "missables"
## Fase cerita beserta tokoh kunci yang wajib ada di party aktif.
const STORY_PARTY_TABLE: String = "story_party"


## State satu karakter yang sudah direkrut; nilai awalnya dari `characters.json`.
class CharacterState extends RefCounted:
	var character_id: String = ""
	var level: int = STARTING_LEVEL
	## EXP menuju level berikutnya; tiap naik level hanya sisa lebihnya yang tertinggal.
	var experience: int = 0
	var current_hp: int = 0
	## Level tempa; nama dan ATK senjata dihitung `WeaponForge` dari nilai ini.
	var weapon_level: int = 1
	## Nama slot (`RuneRules.SLOTS`) -> ID rune, `""` jika kosong.
	var equipped_runes: Dictionary[String, String] = {}
	## Nama slot (`GearRules.SLOTS`) -> ID item, `""` jika kosong.
	var equipped_gear: Dictionary[String, String] = {}
	## Hanya ksatria bersenjata satu tangan; lihat `GearRules.can_equip_shield()`.
	var can_equip_shield: bool = false
	## Sisa spell charge; indeks 0 = spell level 1. Batasnya dari `get_max_spell_charges()`.
	var spell_charges: Array[int] = []
	## Tidak terpilih saat party penuh, jadi menunggu di bar markas sampai dijemput lewat Penjaga
	## Bar. Ia tetap terhitung sudah direkrut.
	var awaiting_hq_bar: bool = false


## Ringkasan satu slot simpanan untuk SaveLoadMenu dan TitleScreen.
class SaveSummary extends RefCounted:
	## Chapter yang sedang dimainkan.
	var chapter: int = 1
	## Kunci `maps.json`; kosong pada simpanan lama.
	var map_id: String = ""
	## -1 pada simpanan dari sebelum waktu bermain dicatat.
	var play_seconds: float = -1.0
	var echo_count: int = 0
	## Flag jalur cerita yang sudah dipilih (kunci `routes` di `save_slots`); kosong sebelum pilihannya.
	var route: String = ""
	## Waktu simpan (detik Unix, UTC).
	var saved_at: int = 0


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
		# Selama sebuah tim bertugas, yang lain tinggal di markas.
		if not _active_squad.is_empty():
			return []
		return get_recruited_ids().filter(is_combatant).filter(
			func(id: String) -> bool:
				return (
					not _party_slots.has(id) and not is_absent(id) and not is_guest(id)
					and not is_awaiting_hq_bar(id)))

## Anggota yang menunggu di bar markas, urut waktu perekrutan. Mereka tidak ikut bepergian, jadi
## tidak termasuk `reserve_party`. Hanya untuk dibaca; ubah lewat `swap_into_party()` dan
## `send_to_hq_bar()`.
var waiting_party: Array[String]:
	get:
		return get_recruited_ids().filter(
			func(id: String) -> bool: return is_awaiting_hq_bar(id) and not is_absent(id))

## Spesialis markas yang sudah direkrut (`is_combatant()` = `false`) dan tidak sedang ikut sebagai
## tokoh kunci (`is_story_guest()`), urut waktu perekrutan. Mereka dihitung sebagai Gema dan tetap
## berbicara di cerita, tetapi tidak pernah bertarung.
var hq_specialists: Array[String]:
	get:
		return get_recruited_ids().filter(
			func(id: String) -> bool:
				return (
					not is_combatant(id) and not is_guest(id) and not is_story_guest(id)
					and not is_absent(id)))

## Isi slot Guest (maksimal `GUEST_SIZE`), terpisah dari party aktif dan cadangan: tokoh kunci fase
## cerita ini yang bukan petarung (`get_story_guests()`), lalu Guest urut waktu bergabung. Hanya
## untuk dibaca; Guest diubah lewat `recruit_character()` dan `remove_guest()`.
var guest_party: Array[String]:
	get:
		if not _active_squad.is_empty():
			return []
		var guests: Array[String] = get_story_guests()
		guests.append_array(
			_guest_ids.filter(func(id: String) -> bool: return not is_absent(id)))
		return guests.slice(0, GUEST_SIZE)

## Gema Cakrawala yang sudah terkumpul: `echo_number` -> ID karakter, urut nomor.
## Hanya untuk dibaca; Guest dan karakter tanpa nomor Gema tidak dihitung.
var recruited_echoes: Dictionary[int, String]:
	get:
		return _collect_recruited_echoes()

## ID item kunci yang sedang dimiliki. Hanya untuk dibaca; ubah lewat `add_item()`/`remove_item()`.
var key_items: Array[String]:
	get:
		return get_owned_item_ids(CATEGORY_KEY)

## Gema yang gugur di cerita, urut waktunya (lihat `lose_character()`). Hanya untuk dibaca.
var fallen_members: Array[String]:
	get:
		return _fallen_members.duplicate()

## Nomor chapter terakhir yang tamat; 0 di awal permainan.
var completed_chapter: int = 0
## Versi demo: perpindahan peta berikutnya diganti layar akhir chapter (`DemoRules`).
var _demo_end_pending: bool = false

## Lama bermain (detik), tidak termasuk saat permainan dijeda.
var play_seconds: float = 0.0

## Slot yang terakhir disimpan atau dimuat di permainan ini, atau `NO_SAVE_SLOT`. Inilah "save
## point terakhir" bagi `retry_from_save()`, supaya simpanan perjalanan lain tidak ikut termuat.
var active_slot: int = NO_SAVE_SLOT

## Tempat berdiri rekrutan tanpa ruangan di kastil: ID karakter -> kunci `roaming.spots` di
## `castle.json`. Diundi CastleRules dan diundi ulang tiap pemain bermalam.
var castle_spots: Dictionary[String, String] = {}

## Penentu isi peti acak (lihat RandomLootChest): diundi sekali saat permainan baru dimulai.
var loot_seed: int = 0

## Lokasi World Map yang terakhir dimasuki atau ditinggalkan (kunci `locations` di `maps.json`);
## kosong sebelum pemain pernah ke World Map. Ubah lewat `remember_world_position()`.
var world_location_id: String = ""
## Posisi terakhir pemain di World Map, di dekat `world_location_id`.
var world_position: Vector3 = Vector3.ZERO

## Uang party. Hanya untuk dibaca; ubah lewat `add_potch()`/`spend_potch()`.
var potch: int:
	get:
		return _potch

var _flags: Dictionary[String, bool] = {}
## Monster yang pernah dikalahkan: ID -> jumlahnya. Dibaca buku monster Linnea (MonsterBookUI).
var _defeated_monsters: Dictionary[String, int] = {}
var _roster: Dictionary[String, CharacterState] = {}
var _party_slots: Array[String] = []
## Anggota roster yang hanya bergabung sementara (lihat `RECRUIT_GUEST`), termasuk yang sedang dipinjam cerita.
var _guest_ids: Array[String] = []
## Anggota yang gugur di cerita: bukan bagian roster lagi dan tidak bisa direkrut ulang.
var _fallen_members: Array[String] = []
## Isi `get_story_guests()` terakhir yang sudah diumumkan.
var _last_story_guests: Array[String] = []
## Anggota yang sedang dipinjam cerita (lihat `remove_temporarily()`): ID -> slot asalnya.
var _absent_members: Dictionary[String, int] = {}
## Anggota baru yang datang saat party penuh dan belum diputuskan pemain (lihat PartyRosterUI).
var _pending_party_choices: Array[String] = []
## Tokoh kunci yang dimasukkan ke party penuh dan menggeser seseorang, belum dikonfirmasi pemain:
## tiap entri `{"member": tokoh kunci, "displaced": yang tergeser}`. PartyRosterUI membukanya
## setelah dialog supaya pemain memilih sendiri siapa yang keluar. Tidak disimpan: bila permainan
## dimuat ulang sebelum itu, susunan otomatisnya yang berlaku.
var _story_swaps: Array[Dictionary] = []
## Anggota yang dipindah ke bar markas karena cadangan melebihi `get_reserve_limit()` dan belum
## diberitahukan ke pemain (lihat `take_reserve_overflow()`).
var _reserve_overflow: Array[String] = []
## Pendukung tiap War Battle (menu Atur Unit): ID pertempuran -> (kunci pasukan -> isi slot, `""` =
## kosong). Hanya selama permainan berjalan, supaya pertempuran yang diulang memakai susunan yang sama.
var _war_supports: Dictionary[String, Dictionary] = {}
## Tim cerita `squads.json`: ID tim -> anggotanya, termasuk pemimpin (lihat SquadRules).
var _squads: Dictionary[String, Array] = {}
## Tim yang sedang bertugas; kosong di luar itu. Selama terisi, `_party_slots` berisi anggota tim ini
## dan susunan party yang sebenarnya disimpan di `_home_slots`.
var _active_squad: String = ""
var _home_slots: Array[String] = []
var _item_counts: Dictionary[String, int] = {}
var _potch: int = 0
## Rune yang dimiliki party tetapi tidak sedang dipasang: ID rune -> jumlah.
var _rune_stash: Dictionary[String, int] = {}


func _ready() -> void:
	_import_legacy_save()
	reset_new_game()


func _process(delta: float) -> void:
	play_seconds += delta


## Mereset seluruh state, lalu merekrut karakter dengan `recruited_by_default`.
func reset_new_game() -> void:
	_flags.clear()
	_defeated_monsters.clear()
	_roster.clear()
	_guest_ids.clear()
	_absent_members.clear()
	_fallen_members.clear()
	_pending_party_choices.clear()
	_story_swaps.clear()
	_reserve_overflow.clear()
	_war_supports.clear()
	_squads.clear()
	_active_squad = ""
	_home_slots.clear()
	_item_counts.clear()
	_rune_stash.clear()
	_set_potch(0)
	loot_seed = randi()
	completed_chapter = 0
	play_seconds = 0.0
	active_slot = NO_SAVE_SLOT
	castle_spots.clear()
	remember_world_position("", Vector3.ZERO)
	for item_id: String in DataManager.get_ids(DataManager.ITEM_TABLE):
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

## `true` bila slot itu punya file, termasuk yang rusak. Untuk tahu apakah isinya bisa dimuat,
## pakai `get_slot_summary()`.
func has_save(slot_id: int) -> bool:
	return FileAccess.file_exists(_get_save_path(slot_id))


## Slot terbaru yang bisa dimuat, atau `NO_SAVE_SLOT` bila tidak ada.
func get_latest_slot() -> int:
	var latest_slot: int = NO_SAVE_SLOT
	var latest_time: int = -1
	for slot_id: int in range(1, SAVE_SLOT_COUNT + 1):
		var summary: SaveSummary = get_slot_summary(slot_id)
		if summary != null and summary.saved_at > latest_time:
			latest_slot = slot_id
			latest_time = summary.saved_at
	return latest_slot


## Isi singkat sebuah slot, atau `null` jika kosong atau tidak bisa dimuat.
func get_slot_summary(slot_id: int) -> SaveSummary:
	var data: Dictionary = _read_save(slot_id)
	if data.is_empty():
		return null
	var summary: SaveSummary = SaveSummary.new()
	summary.chapter = DataManager.read_int(data, "completed_chapter", 0) + 1
	# Setelah chapter terakhir tamat belum ada chapter berikutnya untuk ditulis di kartu slot.
	if not DataManager.has_entry("chapters", "chapter_%d" % summary.chapter):
		summary.chapter -= 1
	summary.map_id = DataManager.read_optional_string(data["location"], "map_id")
	if data.has("play_seconds"):
		summary.play_seconds = DataManager.read_float(data, "play_seconds", 0.0)
	# Hanya simpanan dari sebelum ada slot yang tidak punya kunci ini.
	summary.saved_at = (
		DataManager.read_int(data, "saved_at", 0) if data.has("saved_at")
		else FileAccess.get_modified_time(LEGACY_SAVE_PATH))
	for route_flag: String in DataManager.read_dict(
			DataManager.get_entry("menu_text", "save_slots"), "routes"):
		if data["flags"].get(route_flag, false):
			summary.route = route_flag
	var guest_ids: Array = data["guest_party"]
	for character_id: String in data["roster"]:
		if (
				not guest_ids.has(character_id)
				and DataManager.has_entry("characters", character_id)
				and DataManager.get_character(character_id).get("echo_number") != null):
			summary.echo_count += 1
	return summary


## Menyimpan seluruh state beserta lokasi pemain ke sebuah slot. Pemain hanya bisa menyimpan di
## titik simpan, jadi ini hanya dipanggil InnUI. Mengembalikan `false` jika gagal ditulis.
func save_game(slot_id: int) -> bool:
	var roster: Dictionary = {}
	for character_id: String in _roster:
		var state: CharacterState = _roster[character_id]
		roster[character_id] = {
			"level": state.level,
			"experience": state.experience,
			"current_hp": state.current_hp,
			"weapon_level": state.weapon_level,
			"equipped_runes": state.equipped_runes,
			"equipped_gear": state.equipped_gear,
			"spell_charges": state.spell_charges,
			"awaiting_hq_bar": state.awaiting_hq_bar,
		}
	var data: Dictionary = {
		"version": SAVE_VERSION,
		"saved_at": int(Time.get_unix_time_from_system()),
		"location": SceneFlow.get_location(),
		"completed_chapter": completed_chapter,
		"play_seconds": play_seconds,
		"flags": _flags,
		"party_slots": _party_slots,
		"guest_party": _guest_ids,
		"squads": _squads,
		"active_squad": _active_squad,
		"home_slots": _home_slots,
		"absent_members": _absent_members,
		"fallen_members": _fallen_members,
		"castle_spots": castle_spots,
		"defeated_monsters": _defeated_monsters,
		"items": _item_counts,
		"potch": _potch,
		"loot_seed": loot_seed,
		"rune_stash": _rune_stash,
		"roster": roster,
		"world_map": {
			"location_id": world_location_id,
			"position": [world_position.x, world_position.y, world_position.z],
		},
	}
	# Ditulis ke file sementara dulu agar simpanan lama tetap utuh bila penulisan gagal.
	var save_path: String = _get_save_path(slot_id)
	var temporary_path: String = save_path + ".tmp"
	var file: FileAccess = FileAccess.open(temporary_path, FileAccess.WRITE)
	if file == null:
		push_warning("GameState: gagal menulis simpanan (%s)." % error_string(
			FileAccess.get_open_error()))
		return false
	# Urutan kunci dipertahankan: urutan roster = urutan perekrutan.
	var is_written: bool = file.store_string(JSON.stringify(data, "\t", false))
	file.close()
	if not is_written or DirAccess.rename_absolute(temporary_path, save_path) != OK:
		return false
	active_slot = slot_id
	return true


## Mengganti seluruh state dengan isi sebuah slot, lalu pindah ke lokasinya.
## Mengembalikan `false` tanpa mengubah apa pun jika simpanan tidak ada atau rusak.
func load_game(slot_id: int) -> bool:
	var data: Dictionary = _read_save(slot_id)
	if data.is_empty():
		return false
	active_slot = slot_id
	completed_chapter = DataManager.read_int(data, "completed_chapter", 0)
	# Simpanan dari sebelum waktu bermain dicatat tidak punya kunci ini.
	play_seconds = (
		DataManager.read_float(data, "play_seconds", 0.0) if data.has("play_seconds") else 0.0)
	_flags.clear()
	var saved_flags: Dictionary = data["flags"]
	for flag_name: String in saved_flags:
		_flags[flag_name] = DataManager.read_bool(saved_flags, flag_name, false)
	_reopen_missables()

	var saved_items: Dictionary = data["items"]
	_item_counts.clear()
	for item_id: String in DataManager.get_ids(DataManager.ITEM_TABLE):
		_item_counts[item_id] = (
			DataManager.read_int(saved_items, item_id, 0) if saved_items.has(item_id) else 0)

	# Simpanan dari sebelum ada Potch tidak punya kunci ini.
	_set_potch(DataManager.read_int(data, "potch", 0) if data.has("potch") else 0)
	# Simpanan dari sebelum ada peti acak tidak punya kunci ini; nilainya harus tetap sama
	# tiap dimuat agar isinya tidak bisa diundi ulang.
	loot_seed = DataManager.read_int(data, "loot_seed", 0) if data.has("loot_seed") else 0
	_rune_stash.clear()
	# Simpanan dari sebelum ada simpanan Rune tidak punya kunci ini.
	if data.has("rune_stash"):
		var saved_runes: Dictionary = DataManager.read_dict(data, "rune_stash")
		for rune_id: String in saved_runes:
			if DataManager.has_entry("runes", rune_id):
				_rune_stash[rune_id] = DataManager.read_int(saved_runes, rune_id, 0)
	# Simpanan dari sebelum ada World Map tidak punya kunci ini.
	var saved_world: Dictionary = (
		DataManager.read_dict(data, "world_map") if data.has("world_map") else {})
	remember_world_position(
		DataManager.read_optional_string(saved_world, "location_id"),
		DataManager.read_vector3(saved_world, "position", Vector3.ZERO)
		if saved_world.has("position") else Vector3.ZERO)
	_restore_roster(data["roster"])
	_fallen_members.clear()
	# Simpanan dari sebelum ada anggota yang bisa gugur tidak punya kunci ini.
	if data.has("fallen_members"):
		for fallen_id: Variant in DataManager.read_array(data, "fallen_members"):
			if DataManager.has_entry("characters", str(fallen_id)):
				_fallen_members.append(str(fallen_id))
	_guest_ids.clear()
	for guest_id: Variant in data["guest_party"]:
		if is_recruited(str(guest_id)) and _guest_ids.size() < GUEST_SIZE:
			_guest_ids.append(str(guest_id))
	var saved_slots: Array = data["party_slots"]
	for slot: int in PARTY_SIZE:
		var character_id: Variant = saved_slots[slot]
		_party_slots[slot] = (
			str(character_id)
			if is_recruited(str(character_id)) and not is_guest(str(character_id))
			and is_combatant(str(character_id))
			else EMPTY_SLOT)
	_restore_squads(data)
	_pending_party_choices.clear()
	_story_swaps.clear()
	_absent_members.clear()
	# Simpanan dari sebelum ada anggota yang dipinjam cerita tidak punya kunci ini.
	if data.has("absent_members"):
		var saved_absent: Dictionary = DataManager.read_dict(data, "absent_members")
		for absent_id: String in saved_absent:
			if is_recruited(absent_id):
				_absent_members[absent_id] = DataManager.read_int(saved_absent, absent_id, 0)
	_restore_defeated_monsters(data)
	castle_spots.clear()
	# Simpanan dari sebelum ada penempatan acak tidak punya kunci ini; undiannya dibuat lagi.
	if data.has("castle_spots"):
		var saved_spots: Dictionary = DataManager.read_dict(data, "castle_spots")
		for spot_owner: String in saved_spots:
			castle_spots[spot_owner] = DataManager.read_string(saved_spots, spot_owner, "")
	_seat_story_members()
	EventBus.party_changed.emit(get_party_slots())
	SceneFlow.restore_location(data["location"])
	return true


## Mengulang dari simpanan terakhir permainan ini (`active_slot`) setelah Game Over. Peta, flag, item, Potch, dan anggota kembali
## seperti saat disimpan, tetapi level, EXP, dan level senjata yang sudah diraih tetap dibawa, lalu
## HP dan spell charge dipulihkan penuh. Anggota yang baru bergabung setelah menyimpan ikut hilang;
## saat direkrut lagi levelnya menyamai rata-rata party. File simpanannya tidak diubah.
## Mengembalikan `false` tanpa mengubah apa pun jika simpanan tidak ada atau rusak.
func retry_from_save() -> bool:
	var earned: Dictionary[String, CharacterState] = _roster.duplicate()
	if not load_game(active_slot):
		return false
	for character_id: String in _roster:
		if not earned.has(character_id):
			continue
		var state: CharacterState = _roster[character_id]
		state.level = earned[character_id].level
		state.experience = earned[character_id].experience
		state.weapon_level = earned[character_id].weapon_level
	heal_all_party()
	EventBus.party_changed.emit(get_party_slots())
	return true


func _get_save_path(slot_id: int) -> String:
	return SAVE_PATH_FORMAT % slot_id


func _import_legacy_save() -> void:
	if not FileAccess.file_exists(LEGACY_SAVE_PATH):
		return
	for slot_id: int in range(1, SAVE_SLOT_COUNT + 1):
		if has_save(slot_id):
			return
	var error: Error = DirAccess.copy_absolute(LEGACY_SAVE_PATH, _get_save_path(1))
	if error != OK:
		push_warning("GameState: simpanan lama gagal disalin ke slot 1 (%s)." % error_string(error))


## Membaca dan memeriksa sebuah slot. Mengembalikan `{}` jika tidak bisa dipakai.
func _read_save(slot_id: int) -> Dictionary:
	if not has_save(slot_id):
		return {}
	var json: JSON = JSON.new()
	var text: String = FileAccess.get_file_as_string(_get_save_path(slot_id))
	if json.parse(text) != OK or not json.data is Dictionary:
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
	# Simpanan dari sebelum ada Guest tidak punya kunci ini.
	if not data.get("guest_party") is Array:
		data["guest_party"] = []
	_apply_renamed_ids(data)
	return data


## Menerjemahkan ID item, rune, dan flag yang sudah berganti nama (`renamed_ids.json`) di simpanan lama.
func _apply_renamed_ids(data: Dictionary) -> void:
	var items: Dictionary = DataManager.get_entry("renamed_ids", "items")
	var runes: Dictionary = DataManager.get_entry("renamed_ids", "runes")
	_rename_keys(data["items"], items)
	_rename_keys(data["flags"], DataManager.get_entry("renamed_ids", "flags"))
	if data.get("rune_stash") is Dictionary:
		_rename_keys(data["rune_stash"], runes)
	for saved: Variant in (data["roster"] as Dictionary).values():
		if not saved is Dictionary:
			continue
		var member: Dictionary = saved
		if member.get("equipped_gear") is Dictionary:
			_rename_values(member["equipped_gear"], items)
		if member.get("equipped_runes") is Dictionary:
			_rename_values(member["equipped_runes"], runes)


func _rename_keys(counts: Dictionary, renames: Dictionary) -> void:
	for old_id: String in renames:
		if counts.has(old_id):
			counts[renames[old_id]] = counts[old_id]
			counts.erase(old_id)


func _rename_values(slots: Dictionary, renames: Dictionary) -> void:
	for slot_name: String in slots:
		slots[slot_name] = renames.get(slots[slot_name], slots[slot_name])


func _restore_roster(saved_roster: Dictionary) -> void:
	_roster.clear()
	for character_id: String in saved_roster:
		if not DataManager.has_entry("characters", character_id):
			push_warning("GameState: karakter '%s' di simpanan sudah tidak ada." % character_id)
			continue
		var saved: Dictionary = DataManager.read_dict(saved_roster, character_id)
		var state: CharacterState = _create_character_state(
			character_id, DataManager.get_character(character_id),
			DataManager.read_int(saved, "level", STARTING_LEVEL))
		# Simpanan dari sebelum ada EXP tidak punya kunci ini.
		if saved.has("experience"):
			state.experience = DataManager.read_int(saved, "experience", 0)
		state.weapon_level = DataManager.read_int(saved, "weapon_level", state.weapon_level)
		var saved_runes: Dictionary = DataManager.read_dict(saved, "equipped_runes")
		for slot_name: String in state.equipped_runes:
			var rune_id: String = DataManager.read_optional_string(saved_runes, slot_name)
			state.equipped_runes[slot_name] = (
				rune_id if DataManager.has_entry("runes", rune_id) else "")
		# Simpanan dari sebelum ada perlengkapan tidak punya kunci ini.
		if saved.has("equipped_gear"):
			_restore_gear(state, DataManager.read_dict(saved, "equipped_gear"))
		state.current_hp = clampi(
			DataManager.read_int(saved, "current_hp", state.current_hp), 1, _get_max_hp(state))
		var saved_charges: Array = DataManager.read_array(saved, "spell_charges")
		for index: int in state.spell_charges.size():
			var charge: Variant = saved_charges[index] if index < saved_charges.size() else 0.0
			state.spell_charges[index] = int(charge as float) if charge is float else 0
		_clamp_spell_charges(state)
		# Simpanan dari sebelum ada bar markas tidak punya kunci ini; anggotanya tetap di cadangan.
		if saved.has("awaiting_hq_bar"):
			state.awaiting_hq_bar = DataManager.read_bool(saved, "awaiting_hq_bar", false)
		_roster[character_id] = state


## Simpanan dari sebelum ada tim tidak punya kunci-kuncinya.
func _restore_squads(data: Dictionary) -> void:
	_squads.clear()
	_home_slots.clear()
	_active_squad = ""
	if not data.has("squads"):
		return
	var saved_squads: Dictionary = DataManager.read_dict(data, "squads")
	for squad_id: String in SquadRules.get_squad_ids():
		if saved_squads.has(squad_id):
			var members: Array[String] = []
			members.assign(DataManager.read_array(saved_squads, squad_id).map(str))
			_squads[squad_id] = members.filter(is_recruited)
	var squad_id: String = DataManager.read_optional_string(data, "active_squad")
	var saved_slots: Array = DataManager.read_array(data, "home_slots")
	if _squads.has(squad_id) and saved_slots.size() == PARTY_SIZE:
		_active_squad = squad_id
		_home_slots.assign(saved_slots.map(str))


func _restore_defeated_monsters(data: Dictionary) -> void:
	_defeated_monsters.clear()
	if data.has("defeated_monsters"):
		var saved: Dictionary = DataManager.read_dict(data, "defeated_monsters")
		for monster_id: String in saved:
			_defeated_monsters[monster_id] = DataManager.read_int(saved, monster_id, 0)
		return
	# Simpanan dari sebelum ada buku monster: hanya pertarungan cerita yang bisa diketahui, dari
	# `victory_flag`-nya.
	for encounter_id: String in DataManager.get_ids("encounters"):
		var encounter: Dictionary = DataManager.get_entry("encounters", encounter_id)
		var victory_flag: String = DataManager.read_optional_string(encounter, "victory_flag")
		if victory_flag.is_empty() or not get_flag(victory_flag) or not encounter.has("enemy_slots"):
			continue
		var enemy_ids: Array[String] = []
		for enemy_id: Variant in DataManager.read_array(encounter, "enemy_slots"):
			if enemy_id != null:
				enemy_ids.append(str(enemy_id))
		record_defeated_monsters(enemy_ids)


## Mencatat musuh yang baru dikalahkan untuk buku monster.
func record_defeated_monsters(monster_ids: Array[String]) -> void:
	for monster_id: String in monster_ids:
		_defeated_monsters[monster_id] = get_defeated_count(monster_id) + 1


func get_defeated_count(monster_id: String) -> int:
	return _defeated_monsters.get(monster_id, 0)


func _restore_gear(state: CharacterState, saved_gear: Dictionary) -> void:
	var data: Dictionary = DataManager.get_character(state.character_id)
	for slot_name: String in GearRules.SLOTS:
		var item_id: String = DataManager.read_optional_string(saved_gear, slot_name)
		var is_usable: bool = (
			DataManager.has_entry(DataManager.ITEM_TABLE, item_id)
			and GearRules.can_equip(data, DataManager.get_item(item_id), slot_name))
		state.equipped_gear[slot_name] = item_id if is_usable else ""


# --- Flag cerita ---

## Dipanggil tiap kali pemain masuk atau keluar lokasi di World Map.
func remember_world_position(location_id: String, position: Vector3) -> void:
	world_location_id = location_id
	world_position = position


func get_flag(flag_name: String) -> bool:
	return _flags.get(flag_name, false)


func set_flag(flag_name: String, value: bool = true) -> void:
	if get_flag(flag_name) == value:
		return
	if value and is_missable_locked(flag_name):
		push_warning("GameState: '%s' sudah terlewat dan tidak bisa dinyalakan lagi." % flag_name)
		return
	_flags[flag_name] = value
	EventBus.flag_changed.emit(flag_name, value)
	if value:
		_lock_missables(flag_name)
	_seat_story_members()


## `true` bila flag penyelesaian sub-story ini (`missables.json`) terkunci karena pemain sudah
## melewati batas waktunya.
func is_missable_locked(done_flag: String) -> bool:
	if not DataManager.has_entry(MISSABLE_TABLE, done_flag):
		return false
	return get_flag(DataManager.read_string(
		DataManager.get_entry(MISSABLE_TABLE, done_flag), "locked_flag", ""))


## Mengunci semua sub-story yang belum selesai dan batas waktunya adalah `flag_name`: penandanya
## dimatikan, dan flag penyelesaiannya tidak bisa menyala lagi. Yang sudah selesai dibiarkan.
func _lock_missables(flag_name: String) -> void:
	for done_flag: String in DataManager.get_ids(MISSABLE_TABLE):
		var missable: Dictionary = DataManager.get_entry(MISSABLE_TABLE, done_flag)
		if (
				DataManager.read_string(missable, "locked_by_flag", "") != flag_name
				or get_flag(done_flag)):
			continue
		for open_flag: String in DataManager.read_array(missable, "close_flags"):
			set_flag(open_flag, false)
		set_flag(DataManager.read_string(missable, "locked_flag", ""))
		if OS.is_debug_build():
			print("[Missable] '%s' terkunci oleh '%s'" % [done_flag, flag_name])


## Simpanan dari sebelum sebuah batas waktu dimundurkan bisa terkunci padahal batas barunya belum
## lewat. Yang punya `reopen_flag` dibuka lagi dari awal permintaannya; barang yang sudah didapat tetap ada.
func _reopen_missables() -> void:
	for done_flag: String in DataManager.get_ids(MISSABLE_TABLE):
		var missable: Dictionary = DataManager.get_entry(MISSABLE_TABLE, done_flag)
		if (
				missable.has("reopen_flag") and is_missable_locked(done_flag)
				and not get_flag(DataManager.read_string(missable, "locked_by_flag", ""))):
			_flags[DataManager.read_string(missable, "locked_flag", "")] = false
			_flags[DataManager.read_string(missable, "reopen_flag", "")] = true


# --- Roster ---

## `true` untuk semua anggota roster, termasuk Guest.
func is_recruited(character_id: String) -> bool:
	return _roster.has(character_id)


func is_guest(character_id: String) -> bool:
	return _guest_ids.has(character_id)


## `false` untuk spesialis markas (`"combatant": false` di `characters.json`): tetap direkrut dan
## dihitung sebagai Gema, tetapi tidak pernah masuk party, cadangan, maupun bar markas.
func is_combatant(character_id: String) -> bool:
	var data: Dictionary = DataManager.get_character(character_id)
	return not data.has("combatant") or DataManager.read_bool(data, "combatant", true)


func get_recruited_ids() -> Array[String]:
	return _roster.keys()


## Mengembalikan state karakter, atau `null` jika belum direkrut.
func get_character_state(character_id: String) -> CharacterState:
	return _roster.get(character_id)


## Menambahkan karakter ke roster. `recruit_type`:
## - `RECRUIT_ALLIANCE`: anggota tetap, masuk slot party kosong pertama. Bila party penuh, pemain
##   memilih siapa yang pergi ke bar markas (lihat `get_pending_party_choice()`).
## - `RECRUIT_GUEST`: masuk `guest_party` sampai `remove_guest()`; paling banyak `GUEST_SIZE` orang.
## Levelnya menyamai rata-rata party aktif agar anggota baru tidak tertinggal. Guest yang direkrut
## lagi sebagai Aliansi menjadi anggota tetap.
## Mengembalikan `false` jika sudah direkrut, sudah gugur, tidak dikenal, tidak bisa direkrut, atau
## tempat Guest sudah penuh.
func recruit_character(character_id: String, recruit_type: String = RECRUIT_ALLIANCE) -> bool:
	if recruit_type != RECRUIT_ALLIANCE and recruit_type != RECRUIT_GUEST:
		push_warning("GameState: tipe rekrutmen '%s' tidak dikenal." % recruit_type)
		return false
	var data: Dictionary = DataManager.get_character(character_id)
	if is_guest(character_id) and recruit_type == RECRUIT_ALLIANCE:
		_guest_ids.erase(character_id)
		# Guest tidak mendapat EXP, jadi levelnya disusulkan.
		_roster[character_id] = _create_character_state(
			character_id, data, maxi(_roster[character_id].level, _get_average_level()))
		EventBus.character_recruited.emit(character_id, recruit_type)
		_join_party(character_id)
		return true
	if is_recruited(character_id) or is_fallen(character_id) or data.is_empty():
		return false
	if not DataManager.read_bool(data, "recruitable", false):
		push_warning("GameState: karakter '%s' tidak bisa direkrut." % character_id)
		return false
	if recruit_type == RECRUIT_GUEST and guest_party.size() >= GUEST_SIZE:
		push_warning("GameState: tempat Guest penuh, '%s' tidak bisa bergabung." % character_id)
		return false

	_roster[character_id] = _create_character_state(character_id, data, _get_average_level())
	if recruit_type == RECRUIT_GUEST:
		_guest_ids.append(character_id)
	EventBus.character_recruited.emit(character_id, recruit_type)
	if recruit_type == RECRUIT_GUEST:
		EventBus.party_changed.emit(get_party_slots())
	else:
		_join_party(character_id)
	return true


## Mengisi slot kosong pertama. Bila penuh, karakternya ditandai menunggu di bar markas sampai
## pemain memutuskan siapa yang tetap ikut, jadi ia tidak pernah hilang walau pilihannya tertunda.
func _join_party(character_id: String) -> void:
	var empty_slot: int = _party_slots.find(EMPTY_SLOT)
	if is_absent(character_id) or not is_combatant(character_id):
		EventBus.party_changed.emit(get_party_slots())
	elif empty_slot == -1:
		_roster[character_id].awaiting_hq_bar = true
		_pending_party_choices.append(character_id)
		EventBus.party_changed.emit(get_party_slots())
	else:
		set_party_slot(empty_slot, character_id)
	_seat_story_members()


## Melepas Guest dari roster saat ia berpisah di cerita.
func remove_guest(character_id: String) -> bool:
	if not is_guest(character_id):
		push_warning("GameState: '%s' bukan Guest." % character_id)
		return false
	_guest_ids.erase(character_id)
	_absent_members.erase(character_id)
	_roster.erase(character_id)
	EventBus.party_changed.emit(get_party_slots())
	return true


## `true` bila karakter ini gugur di cerita.
func is_fallen(character_id: String) -> bool:
	return _fallen_members.has(character_id)


## Gema yang pernah menjawab panggilan, termasuk yang gugur. Dipakai syarat level kastil dan sihir
## Raiden supaya keduanya tidak mundur; jumlah Gema yang tampil tetap `recruited_echoes`.
func get_gathered_echo_count() -> int:
	return recruited_echoes.size() + _fallen_members.size()


## Anggota tetap gugur di cerita (aksi dialog `lose_character`): ia hilang selamanya dari party, bar,
## markas, Resonansi, dan War Battle. Perlengkapan dan Rune yang bisa dilepas kembali ke tas; Rune
## terkunci ikut hilang bersamanya.
func lose_character(character_id: String) -> bool:
	if (
			not is_recruited(character_id) or is_guest(character_id)
			or character_id == get_protagonist_id()):
		push_warning("GameState: '%s' tidak bisa gugur." % character_id)
		return false
	if not _vacate_party_slot(character_id):
		return false
	var state: CharacterState = _roster[character_id]
	for item_id: String in state.equipped_gear.values():
		if not item_id.is_empty():
			add_item(item_id)
	for rune_id: String in state.equipped_runes.values():
		if not rune_id.is_empty() and not RuneRules.is_rune_locked(rune_id):
			add_rune(rune_id)
	_roster.erase(character_id)
	_fallen_members.append(character_id)
	_absent_members.erase(character_id)
	_pending_party_choices.erase(character_id)
	_reserve_overflow.erase(character_id)
	castle_spots.erase(character_id)
	_story_swaps = _story_swaps.filter(
		func(swap: Dictionary) -> bool: return not swap.values().has(character_id))
	# Susunan pendukung lama bisa memuatnya, jadi pertempuran berikutnya diatur dari awal.
	_war_supports.clear()
	EventBus.party_changed.emit(get_party_slots())
	_seat_story_members()
	return true


## Statistik karakter di levelnya sekarang, termasuk bonus perlengkapan dan hidangan Jossa.
func get_total_stats(state: CharacterState) -> Dictionary[String, int]:
	var stats: Dictionary[String, int] = GearRules.get_total_stats(
		DataManager.get_character(state.character_id), state.level, state.equipped_gear)
	var meal: Dictionary[String, int] = CastleRules.get_meal_bonus()
	for stat: String in meal:
		stats[stat] = stats.get(stat, 0) + meal[stat]
	return stats


## Membagikan EXP kemenangan: penuh untuk `survivor_ids` dan sebagian untuk `reserve_party`
## (`reserve_experience_ratio`). Anggota aktif yang tumbang, yang menunggu di bar markas, yang
## sedang pergi, dan Guest tidak mendapat apa-apa.
##
## `catches_up` (latihan Madoc): yang levelnya di bawah anggota tertinggi mendapat tambahan per selisih
## level (`training` di `battle_rules.json`).
func give_battle_experience(
		amount: int, survivor_ids: Array[String], catches_up: bool = false) -> void:
	var highest_level: int = 0
	if catches_up:
		for character_id: String in active_party + reserve_party:
			highest_level = maxi(highest_level, _roster[character_id].level)
	for character_id: String in survivor_ids:
		if active_party.has(character_id):
			_add_experience(
				_roster[character_id],
				roundi(amount * _get_catch_up_factor(_roster[character_id], highest_level)))
	var ratio: float = DataManager.read_float(
		DataManager.get_entry("battle_rules", "leveling"), "reserve_experience_ratio", 0.0)
	for character_id: String in reserve_party:
		_add_experience(
			_roster[character_id],
			roundi(amount * ratio * _get_catch_up_factor(_roster[character_id], highest_level)))


func _get_catch_up_factor(state: CharacterState, highest_level: int) -> float:
	var rules: Dictionary = DataManager.get_entry("battle_rules", "training")
	return minf(
		1.0 + maxi(0, highest_level - state.level)
			* DataManager.read_float(rules, "bonus_per_missing_level", 0.0),
		DataManager.read_float(rules, "maximum_factor", 1.0))


## Saat naik level, HP bertambah sebesar kenaikan batasnya dan spell charge terisi penuh.
func _add_experience(state: CharacterState, amount: int) -> void:
	var old_level: int = state.level
	var old_max_hp: int = _get_max_hp(state)
	state.experience += amount
	while (
			state.level < LevelRules.get_maximum_level()
			and state.experience >= LevelRules.get_experience_to_next(state.level)):
		state.experience -= LevelRules.get_experience_to_next(state.level)
		state.level += 1
	if state.level == LevelRules.get_maximum_level():
		state.experience = 0
	if state.level == old_level:
		return
	state.current_hp += _get_max_hp(state) - old_max_hp
	state.spell_charges = get_max_spell_charges(state)
	EventBus.character_leveled_up.emit(state.character_id, state.level)


## Bagian set yang bisa diberikan kepada Rikkit: ada di tas, dan masih punya kembarannya di tas atau
## sedang dipakai seseorang.
func get_barter_offers() -> Array[String]:
	return _get_set_pieces().filter(func(item_id: String) -> bool:
		return get_item_count(item_id) > 0 and get_item_count(item_id) + _count_worn(item_id) > 1)


## Bagian set yang belum dimiliki sama sekali. Set ber-`condition` baru ditawarkan setelah syaratnya
## terpenuhi, supaya set Chapter 6 tidak didapat sebelum tempatnya terbuka.
func get_barter_wishes() -> Array[String]:
	return _get_set_pieces().filter(func(item_id: String) -> bool:
		var gear_set: Dictionary = DataManager.get_entry("gear_sets", GearRules.get_set_id(item_id))
		if gear_set.has("condition") and not is_condition_met(
				DataManager.read_dict(gear_set, "condition")):
			return false
		return get_item_count(item_id) + _count_worn(item_id) == 0)


## Menukar satu bagian set yang dobel dengan yang belum dimiliki. `false` tanpa perubahan bila tidak bisa.
func barter_gear(given_id: String, wanted_id: String) -> bool:
	if not get_barter_offers().has(given_id) or not get_barter_wishes().has(wanted_id):
		return false
	remove_item(given_id)
	return add_item(wanted_id)


func _get_set_pieces() -> Array[String]:
	return DataManager.get_ids(DataManager.ITEM_TABLE).filter(
		func(item_id: String) -> bool: return not GearRules.get_set_id(item_id).is_empty())


func _count_worn(item_id: String) -> int:
	var count: int = 0
	for state: CharacterState in _roster.values():
		count += state.equipped_gear.values().count(item_id)
	return count


func get_average_level() -> int:
	return _get_average_level()


func _get_average_level() -> int:
	var members: Array[String] = active_party
	if members.is_empty():
		return STARTING_LEVEL
	var total: int = 0
	for character_id: String in members:
		total += _roster[character_id].level
	return roundi(float(total) / members.size())


## Jumlah Rune di simpanan party (tidak termasuk yang sedang dipasang).
func get_stashed_rune_count(rune_id: String) -> int:
	return _rune_stash.get(rune_id, 0)


## ID Rune yang ada di simpanan party, sesuai urutan di `runes.json`.
func get_stashed_rune_ids() -> Array[String]:
	return DataManager.get_ids("runes").filter(
		func(rune_id: String) -> bool: return get_stashed_rune_count(rune_id) > 0)


func add_rune(rune_id: String) -> void:
	if not DataManager.has_entry("runes", rune_id):
		push_warning("GameState: rune '%s' tidak dikenal." % rune_id)
		return
	_rune_stash[rune_id] = get_stashed_rune_count(rune_id) + 1


func is_rune_slot_unlocked(character_id: String, slot_name: String) -> bool:
	var state: CharacterState = get_character_state(character_id)
	return state != null and RuneRules.is_slot_unlocked(
		DataManager.get_character(character_id), slot_name, state.level)


## Memasang Rune dari simpanan party; `rune_id` kosong = melepas. Rune lama masuk simpanan.
## Mengembalikan `false` tanpa mengubah apa pun jika ia Guest, slotnya belum terbuka, Rune
## lamanya terkunci, atau Rune barunya tidak ada di simpanan.
func equip_rune(character_id: String, slot_name: String, rune_id: String) -> bool:
	var state: CharacterState = get_character_state(character_id)
	if state == null or not state.equipped_runes.has(slot_name):
		push_warning("GameState: '%s' tidak punya slot rune '%s'." % [character_id, slot_name])
		return false
	if is_guest(character_id):
		return false
	var old_rune_id: String = state.equipped_runes[slot_name]
	if rune_id == old_rune_id:
		return true
	if (
			not is_rune_slot_unlocked(character_id, slot_name)
			or RuneRules.is_rune_locked(old_rune_id)):
		return false
	if not rune_id.is_empty():
		if get_stashed_rune_count(rune_id) <= 0:
			return false
		_rune_stash[rune_id] -= 1
	state.equipped_runes[slot_name] = rune_id
	if not old_rune_id.is_empty():
		add_rune(old_rune_id)
	EventBus.rune_equipped.emit(character_id, slot_name, rune_id)
	return true


## Memulihkan HP dan spell charge semua karakter yang direkrut, termasuk cadangan.
## Dipakai penginapan dan aksi dialog `heal_all_party` (api unggun dan event cerita).
func heal_all_party() -> void:
	for state: CharacterState in _roster.values():
		state.current_hp = _get_max_hp(state)
	restore_all_charges()


## Bermalam di penginapan atau markas: party pulih, dan kastil boleh naik level (CastleProgress).
func pass_night() -> void:
	heal_all_party()
	castle_spots.clear()
	_grow_overnight(CastleRules.get_garden())
	_grow_overnight(CastleRules.get_expedition())
	for daily_flag: String in CastleRules.get_meal_flags() + CastleRules.get_nightly_flags():
		if get_flag(daily_flag):
			set_flag(daily_flag, false)
	if CastleRules.is_owned():
		set_flag(CastleRules.NIGHT_FLAG)


## Maju satu tahap tiap bermalam sejak `planted_flag` menyala: kebun Oswin (`garden` di `castle.json`)
## dan ekspedisi Fabrizio (`expedition`).
func _grow_overnight(data: Dictionary) -> void:
	if not get_flag(DataManager.read_string(data, "planted_flag", "")):
		return
	for stage_flag: Variant in DataManager.read_array(data, "stage_flags"):
		if not get_flag(str(stage_flag)):
			set_flag(str(stage_flag))
			return


## Mengisi penuh spell charge semua karakter yang direkrut, termasuk cadangan.
func restore_all_charges() -> void:
	for state: CharacterState in _roster.values():
		state.spell_charges = get_max_spell_charges(state)


## Batas charge per level spell menurut level dan MGC dasar karakter (perlengkapan tidak dihitung).
## Indeks 0 = spell level 1.
func get_max_spell_charges(state: CharacterState) -> Array[int]:
	return RuneRules.get_max_charges(
		DataManager.get_character(state.character_id), state.level)


func _clamp_spell_charges(state: CharacterState) -> void:
	var max_charges: Array[int] = get_max_spell_charges(state)
	for index: int in max_charges.size():
		state.spell_charges[index] = clampi(state.spell_charges[index], 0, max_charges[index])


## Entri spell yang sudah terbuka dari semua rune yang terpasang
## (spell dengan level di luar 1-4 diabaikan).
func get_equipped_spells(state: CharacterState) -> Array[Dictionary]:
	return _get_rune_spells(state).filter(is_spell_unlocked)


func _get_rune_spells(state: CharacterState) -> Array[Dictionary]:
	var spells: Array[Dictionary] = []
	var rune_ids: Array[String] = []
	for slot_name: String in RuneRules.SLOTS:
		var rune_id: String = state.equipped_runes[slot_name]
		# Rune yang sama di dua slot tidak menggandakan daftar spell.
		if rune_id.is_empty() or rune_ids.has(rune_id):
			continue
		rune_ids.append(rune_id)
		for spell: Variant in RuneRules.get_spells(DataManager.get_rune(rune_id)):
			var spell_data: Dictionary = spell if spell is Dictionary else {}
			var level: int = DataManager.read_int(spell_data, "spell_level", 0)
			if level < 1 or level > RuneRules.SPELL_LEVEL_COUNT:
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


## Consumable yang dimiliki dan boleh dipakai saat bertarung (`usable_in` berisi `battle`).
func get_battle_item_ids() -> Array[String]:
	return get_owned_item_ids(CATEGORY_CONSUMABLE).filter(
		func(item_id: String) -> bool:
			return DataManager.read_array(DataManager.get_item(item_id), "usable_in").has("battle"))


## `false` tanpa mengubah apa pun jika itemnya tidak ada di `items_equip.json`.
func add_item(item_id: String, amount: int = 1) -> bool:
	if amount <= 0 or not DataManager.has_entry(DataManager.ITEM_TABLE, item_id):
		push_warning("GameState: tidak bisa menambah %d item '%s'." % [amount, item_id])
		return false
	_set_item_count(item_id, get_item_count(item_id) + amount)
	if is_key_item(item_id):
		EventBus.key_item_obtained.emit(item_id)
	return true


## Nama tiap item beserta jumlahnya (bila lebih dari satu) untuk teks pemberitahuan. Key Item
## dilewati karena punya pemberitahuan sendiri.
func describe_items(items: Dictionary[String, int]) -> Array[String]:
	var pattern: String = DataManager.read_string(
		DataManager.get_entry("field_text", "notices"), "loot_item", "")
	var names: Array[String] = []
	for item_id: String in items:
		if is_key_item(item_id):
			continue
		var item_name: String = DataManager.read_string(
			DataManager.get_item(item_id), "name", item_id)
		names.append(item_name if items[item_id] == 1 else pattern.format(
			{"name": item_name, "amount": items[item_id]}))
	return names


## Item kunci punya pemberitahuan sendiri (KeyItemPopup) dari mana pun asalnya.
func is_key_item(item_id: String) -> bool:
	return DataManager.read_string(DataManager.get_item(item_id), "category", "") == CATEGORY_KEY


## Mengurangi item. Mengembalikan `false` tanpa mengubah apa pun jika jumlahnya kurang.
func remove_item(item_id: String, amount: int = 1) -> bool:
	if amount <= 0 or get_item_count(item_id) < amount:
		return false
	_set_item_count(item_id, get_item_count(item_id) - amount)
	return true


## `true` jika `item_id` bisa dipakai di field dan ada gunanya untuk `character_id`
## (untuk item `all_allies`, cukup satu anggota party aktif yang membutuhkannya).
func can_use_field_item(item_id: String, character_id: String) -> bool:
	if get_item_count(item_id) <= 0 or not is_field_item(item_id):
		return false
	var effect: String = DataManager.read_string(DataManager.get_item(item_id), "effect_type", "")
	for target_id: String in _get_field_targets(DataManager.get_item(item_id), character_id):
		var state: CharacterState = _roster[target_id]
		if effect == EFFECT_HEAL and state.current_hp < _get_max_hp(state):
			return true
		if effect == EFFECT_RESTORE_CHARGES and state.spell_charges != get_max_spell_charges(state):
			return true
	return false


## Efek lain di `items_equip.json` (racun, keluar dungeon, ikatan) belum punya sistemnya di field.
func is_field_item(item_id: String) -> bool:
	var item: Dictionary = DataManager.get_item(item_id)
	return (
		item.has("usable_in") and DataManager.read_array(item, "usable_in").has("field")
		and DataManager.read_string(item, "effect_type", "") in FIELD_EFFECTS)


## Memakai satu item di field. `false` tanpa mengurangi item jika tidak ada gunanya.
func use_field_item(item_id: String, character_id: String) -> bool:
	if not can_use_field_item(item_id, character_id):
		return false
	var item: Dictionary = DataManager.get_item(item_id)
	var amount: int = DataManager.read_int(item, "amount", 0)
	var is_heal: bool = DataManager.read_string(item, "effect_type", "") == EFFECT_HEAL
	for target_id: String in _get_field_targets(item, character_id):
		var state: CharacterState = _roster[target_id]
		if is_heal:
			state.current_hp = mini(state.current_hp + amount, _get_max_hp(state))
		else:
			for index: int in state.spell_charges.size():
				state.spell_charges[index] += amount
			_clamp_spell_charges(state)
	return remove_item(item_id)


## Sihir penyembuh milik anggota yang bisa dipakai di luar pertarungan: sudah terbuka, `usable_in`-nya
## berisi `field`, dan level karakternya cukup untuk punya charge di level sihir itu.
func get_field_spells(character_id: String) -> Array[Dictionary]:
	var spells: Array[Dictionary] = []
	if not (active_party + reserve_party).has(character_id):
		return spells
	var state: CharacterState = _roster[character_id]
	var max_charges: Array[int] = get_max_spell_charges(state)
	for spell: Dictionary in get_equipped_spells(state):
		if (
				spell.has("usable_in") and DataManager.read_array(spell, "usable_in").has("field")
				and DataManager.read_string(spell, "effect_type", "") == EFFECT_HEAL
				and max_charges[DataManager.read_int(spell, "spell_level", 1) - 1] > 0):
			spells.append(spell)
	return spells


## Rune terpasang yang memuat `spell`; `""` jika tidak ada.
func get_spell_rune_id(character_id: String, spell: Dictionary) -> String:
	for rune_id: String in _roster[character_id].equipped_runes.values():
		if not rune_id.is_empty() and RuneRules.get_spells(
				DataManager.get_rune(rune_id)).has(spell):
			return rune_id
	return ""


## HP yang dipulihkan sihir ini per sasaran; rumusnya sama dengan di pertarungan.
func get_field_heal_amount(character_id: String, spell: Dictionary) -> int:
	var magic: int = get_total_stats(_roster[character_id])["mgc"]
	var weapon: Dictionary = DataManager.read_dict(
		DataManager.get_character(character_id), "weapon")
	if weapon.has("base_magic_damage"):
		magic += DataManager.read_int(weapon, "base_magic_damage", 0)
	var power_factor: float = 1.0 + RuneRules.get_passive_total(
		RuneRules.get_unique_ids(_roster[character_id].equipped_runes), "magic_power_bonus")
	power_factor += GearRules.get_set_passive_total(
		_roster[character_id].equipped_gear, "magic_power_bonus")
	return roundi(DamageCalculator.get_magic_heal_power(
		magic, DataManager.read_float(spell, "power_multiplier", 1.0)) * power_factor)


## `true` jika charge-nya cukup dan ada sasaran yang HP-nya belum penuh. `target_id` diabaikan
## untuk sihir `all_allies`, yang mengenai seluruh party aktif.
func can_cast_field_spell(caster_id: String, spell: Dictionary, target_id: String) -> bool:
	if not get_field_spells(caster_id).has(spell):
		return false
	var charge_index: int = DataManager.read_int(spell, "spell_level", 1) - 1
	if _roster[caster_id].spell_charges[charge_index] < SPELL_CHARGE_COST:
		return false
	return _get_field_targets(spell, target_id).any(func(id: String) -> bool:
		return _roster[id].current_hp < _get_max_hp(_roster[id]))


## Memakai sihir penyembuh di luar pertarungan. Mengembalikan HP yang pulih per karakter; kosong
## tanpa mengurangi charge jika tidak ada gunanya.
func cast_field_spell(
		caster_id: String, spell: Dictionary, target_id: String) -> Dictionary[String, int]:
	var healed: Dictionary[String, int] = {}
	if not can_cast_field_spell(caster_id, spell, target_id):
		return healed
	var amount: int = get_field_heal_amount(caster_id, spell)
	_roster[caster_id].spell_charges[
		DataManager.read_int(spell, "spell_level", 1) - 1] -= SPELL_CHARGE_COST
	for id: String in _get_field_targets(spell, target_id):
		var state: CharacterState = _roster[id]
		var old_hp: int = state.current_hp
		state.current_hp = mini(old_hp + amount, _get_max_hp(state))
		if state.current_hp > old_hp:
			healed[id] = state.current_hp - old_hp
	return healed


## Sasaran item atau sihir `data` di luar pertarungan, menurut `target`-nya.
func _get_field_targets(data: Dictionary, character_id: String) -> Array[String]:
	if DataManager.read_string(data, "target", "") == TARGET_ALL_ALLIES:
		return active_party
	var targets: Array[String] = []
	if is_recruited(character_id):
		targets.append(character_id)
	return targets


func add_potch(amount: int) -> void:
	if amount > 0:
		_set_potch(_potch + amount)


## Mengembalikan `false` tanpa mengubah apa pun jika uangnya kurang.
func spend_potch(amount: int) -> bool:
	if amount < 0 or _potch < amount:
		return false
	_set_potch(_potch - amount)
	return true


## Membeli `amount` item seharga `buy_price` masing-masing. Semua diperiksa dulu (Potch dan batas
## `ShopRules`); bila satu syarat gagal, tidak ada yang berubah dan hasilnya `false`.
func buy_item(item_id: String, amount: int = 1) -> bool:
	if amount < 1 or not DataManager.has_entry(DataManager.ITEM_TABLE, item_id):
		return false
	var price: int = DataManager.read_int(DataManager.get_item(item_id), "buy_price", 0)
	if not ShopRules.get_block_reason(price, get_item_count(item_id), _potch, amount).is_empty():
		return false
	if amount > ShopRules.get_max_per_purchase() or not spend_potch(price * amount):
		return false
	add_item(item_id, amount)
	return true


## Membeli `amount` Rune ke simpanan party, dengan pemeriksaan yang sama seperti `buy_item()`.
func buy_rune(rune_id: String, amount: int = 1) -> bool:
	if amount < 1 or not DataManager.has_entry("runes", rune_id):
		return false
	var price: int = DataManager.read_int(DataManager.get_rune(rune_id), "buy_price", 0)
	if not ShopRules.get_block_reason(price, get_stashed_rune_count(rune_id), _potch, amount).is_empty():
		return false
	if amount > ShopRules.get_max_per_purchase() or not spend_potch(price * amount):
		return false
	for _index: int in amount:
		add_rune(rune_id)
	return true


## Menjual satu item dari inventori seharga `sell_price`.
func sell_item(item_id: String) -> bool:
	if not remove_item(item_id):
		return false
	add_potch(DataManager.read_int(DataManager.get_item(item_id), "sell_price", 0))
	return true


# --- Perlengkapan ---

## Memasang perlengkapan dari inventori; `item_id` kosong = melepas. Item lama kembali
## ke inventori. Mengembalikan `false` tanpa mengubah apa pun jika tidak bisa dipakai.
func equip_gear(character_id: String, slot_name: String, item_id: String) -> bool:
	var state: CharacterState = get_character_state(character_id)
	if state == null or not state.equipped_gear.has(slot_name):
		push_warning("GameState: '%s' tidak punya slot perlengkapan '%s'." % [
			character_id, slot_name])
		return false
	if is_guest(character_id):
		return false
	var old_item_id: String = state.equipped_gear[slot_name]
	if item_id == old_item_id:
		return true
	if not item_id.is_empty():
		if not GearRules.can_equip(
				DataManager.get_character(character_id), DataManager.get_item(item_id), slot_name):
			return false
		if not remove_item(item_id):
			return false
	state.equipped_gear[slot_name] = item_id
	if not old_item_id.is_empty():
		add_item(old_item_id)
	EventBus.gear_equipped.emit(character_id, slot_name, item_id)
	return true


# --- Senjata ---

## Menaikkan level tempa senjata satu tingkat dan membayar biayanya.
## Mengembalikan `false` tanpa mengubah apa pun jika syaratnya belum terpenuhi.
func forge_weapon(character_id: String) -> bool:
	var state: CharacterState = get_character_state(character_id)
	if state == null or is_guest(character_id):
		return false
	if WeaponForge.get_status(state.weapon_level) != WeaponForge.Status.READY:
		return false
	var next_level: int = state.weapon_level + 1
	spend_potch(WeaponForge.get_potch_cost(next_level))
	state.weapon_level = next_level
	EventBus.weapon_forged.emit(character_id, next_level)
	return true


# --- Party ---

## Salinan 6 slot party; slot kosong berisi `EMPTY_SLOT`.
func get_party_slots() -> Array[String]:
	return _party_slots.duplicate()


## Tokoh utama, satu-satunya yang tampil berjalan di peta apa pun susunan party-nya: karakter
## pertama dengan `recruited_by_default`.
func get_protagonist_id() -> String:
	for character_id: String in DataManager.get_ids("characters"):
		if DataManager.read_bool(
				DataManager.get_character(character_id), "recruited_by_default", false):
			return character_id
	return EMPTY_SLOT


## Yang tampil berjalan di peta: pemimpin tim yang sedang bertugas, selain itu tokoh utama.
func get_leader_id() -> String:
	if _active_squad.is_empty():
		return get_protagonist_id()
	return SquadRules.get_leader(_active_squad)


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
	if is_guest(character_id):
		push_warning("GameState: Guest '%s' tidak bisa masuk barisan tempur." % character_id)
		return false
	if is_absent(character_id) or is_awaiting_hq_bar(character_id):
		push_warning("GameState: '%s' sedang tidak ikut party." % character_id)
		return false
	if not is_combatant(character_id):
		push_warning("GameState: '%s' bertugas di markas, bukan anggota tempur." % character_id)
		return false
	var previous_slot: int = _party_slots.find(character_id)
	if previous_slot == slot:
		return true
	# Penghuni lamanya baru keluar dari party bila penggantinya datang dari cadangan.
	if previous_slot == -1 and is_story_member(_party_slots[slot]):
		return false
	if previous_slot != -1:
		_party_slots[previous_slot] = _party_slots[slot]
	_party_slots[slot] = character_id
	EventBus.party_changed.emit(get_party_slots())
	return true


## Memindahkan penghuni slot ke `reserve_party`. Anggota terakhir tidak bisa dikeluarkan, dan
## cadangan yang sudah penuh (`is_reserve_full()`) menolaknya.
func clear_party_slot(slot: int) -> bool:
	if is_reserve_full() or not _active_squad.is_empty():
		return false
	if not _can_clear_slot(slot):
		return false
	_party_slots[slot] = EMPTY_SLOT
	EventBus.party_changed.emit(get_party_slots())
	return true


func _can_clear_slot(slot: int) -> bool:
	if slot < 0 or slot >= PARTY_SIZE or _party_slots[slot] == EMPTY_SLOT:
		return false
	if is_story_member(_party_slots[slot]):
		return false
	if active_party.size() <= 1:
		push_warning("GameState: party tidak boleh kosong.")
		return false
	return true


## `true` selama karakter menunggu di bar markas karena tidak terpilih saat party penuh.
func is_awaiting_hq_bar(character_id: String) -> bool:
	# Yang menunggu di bar boleh ikut sebuah tim; tandanya berlaku lagi setelah tim itu pulang.
	if not _active_squad.is_empty() and _party_slots.has(character_id):
		return false
	return is_recruited(character_id) and _roster[character_id].awaiting_hq_bar


## Anggota baru yang menunggu keputusan pemain karena party penuh, atau `EMPTY_SLOT`.
func get_pending_party_choice() -> String:
	return EMPTY_SLOT if _pending_party_choices.is_empty() else _pending_party_choices[0]


## Panggil setelah pemain memutuskan nasib `get_pending_party_choice()`.
func finish_party_choice() -> void:
	_pending_party_choices.pop_front()


## Isi slot pendukung terakhir untuk War Battle `war_battle_id`: kunci pasukan -> isi slot.
func get_war_supports(war_battle_id: String) -> Dictionary[String, Array]:
	var saved: Dictionary[String, Array] = {}
	var stored: Dictionary = _war_supports.get(war_battle_id, {})
	for unit_key: Variant in stored:
		saved[str(unit_key)] = (stored[unit_key] as Array).duplicate()
	return saved


func set_war_supports(war_battle_id: String, supports: Dictionary[String, Array]) -> void:
	_war_supports[war_battle_id] = supports.duplicate(true)


## Pergantian tokoh kunci berikutnya yang menunggu pemain (`{"member", "displaced"}`), atau `{}`.
## Entri yang sudah tidak berlaku (tokohnya tidak lagi di party, atau yang tergeser sudah kembali)
## dibuang lebih dulu.
func get_pending_story_swap() -> Dictionary:
	while not _story_swaps.is_empty():
		var swap: Dictionary = _story_swaps[0]
		var displaced: String = DataManager.read_string(swap, "displaced", EMPTY_SLOT)
		if (
				_party_slots.has(DataManager.read_string(swap, "member", EMPTY_SLOT))
				and is_recruited(displaced) and not _party_slots.has(displaced)
				and not is_absent(displaced)):
			return swap
		_story_swaps.pop_front()
	return {}


## Panggil setelah pemain memutuskan pergantian `get_pending_story_swap()`.
func finish_story_swap() -> void:
	if not _story_swaps.is_empty():
		_story_swaps.pop_front()


## Tokoh utama selalu ikut karena ia yang tampil di peta, begitu juga tokoh kunci fase cerita ini.
func can_leave_party(character_id: String) -> bool:
	return (
		character_id != EMPTY_SLOT and character_id != get_leader_id()
		and not is_story_member(character_id))


## Tokoh kunci yang wajib ada di party aktif selama fase cerita sekarang: `members` fase pertama di
## `story_party.json` yang `condition`-nya terpenuhi. Yang belum direkrut, sedang dipinjam cerita,
## atau bukan anggota tempur dilewati.
func get_story_members() -> Array[String]:
	return _read_story_phase("members").filter(is_combatant)


func is_story_member(character_id: String) -> bool:
	return character_id != EMPTY_SLOT and get_story_members().has(character_id)


## Tokoh kunci bukan petarung yang ikut selama fase cerita sekarang: `guests` fase itu di
## `story_party.json`. Mereka mengisi slot Guest dan terkunci di sana, tetapi tetap anggota tetap
## yang dihitung sebagai Gema. Di luar fasenya mereka kembali bertugas di markas.
func get_story_guests() -> Array[String]:
	return _read_story_phase("guests").filter(
		func(id: String) -> bool: return not is_combatant(id)).slice(0, GUEST_SIZE)


func is_story_guest(character_id: String) -> bool:
	return get_story_guests().has(character_id)


## Isi daftar `key` pada fase pertama yang `condition`-nya terpenuhi. Yang belum direkrut, sedang
## dipinjam cerita, atau ikut sebagai Guest biasa dilewati.
func _read_story_phase(key: String) -> Array[String]:
	var found: Array[String] = []
	if not _active_squad.is_empty():
		if key == "members":
			found.append(get_leader_id())
		return found
	for phase_id: String in DataManager.get_ids(STORY_PARTY_TABLE):
		var phase: Dictionary = DataManager.get_entry(STORY_PARTY_TABLE, phase_id)
		if not is_condition_met(DataManager.read_dict(phase, "condition")):
			continue
		if phase.has(key):
			for entry: Variant in DataManager.read_array(phase, key):
				var character_id: String = str(entry)
				if (
						is_recruited(character_id) and not is_guest(character_id)
						and not is_absent(character_id)):
					found.append(character_id)
		break
	return found


## Memasukkan tokoh kunci yang belum ada di party aktif, dari cadangan maupun bar markas. Bila party
## penuh, satu anggota yang bukan tokoh kunci pindah ke cadangan. Pergantian tokoh kunci di slot
## Guest ikut diumumkan.
func _seat_story_members() -> void:
	var story_guests: Array[String] = get_story_guests()
	var has_changed: bool = story_guests != _last_story_guests
	_last_story_guests = story_guests
	for character_id: String in get_story_members():
		if _party_slots.has(character_id):
			continue
		var slot: int = _find_story_slot(character_id)
		if slot == -1:
			push_warning("GameState: tidak ada tempat untuk tokoh kunci '%s'." % character_id)
			continue
		var displaced: String = _party_slots[slot]
		if displaced != EMPTY_SLOT:
			# Yang tergeser ke cadangan, atau ke bar bila cadangan sudah penuh, supaya batasnya
			# tetap terjaga. Pemain lalu memilih sendiri siapa yang keluar (PartyRosterUI).
			_roster[displaced].awaiting_hq_bar = is_reserve_full()
			_story_swaps.append({"member": character_id, "displaced": displaced})
			EventBus.story_member_required.emit(character_id, displaced)
		_party_slots[slot] = character_id
		_roster[character_id].awaiting_hq_bar = false
		_pending_party_choices.erase(character_id)
		has_changed = true
	if _enforce_reserve_limit():
		has_changed = true
	if has_changed:
		EventBus.party_changed.emit(get_party_slots())


## Batas `reserve_party` dari `party.reserve_size` di `battle_rules.json`.
func get_reserve_limit() -> int:
	return maxi(0, DataManager.read_int(
		DataManager.get_entry("battle_rules", "party"), "reserve_size", 0))


func is_reserve_full() -> bool:
	return reserve_party.size() >= get_reserve_limit()


## Memindahkan kelebihan cadangan (yang terakhir direkrut) ke bar markas, mis. dari simpanan lama
## atau setelah tokoh kunci menggeser anggota aktif. Spesialis markas dan tokoh kunci bukan petarung
## tidak pernah ada di cadangan, karena mereka mengisi slot Guest atau bertugas di markas.
## Mengembalikan `true` bila ada yang dipindah; pemain diberi tahu lewat
## `EventBus.reserve_overflowed`.
func _enforce_reserve_limit() -> bool:
	var excess: Array[String] = reserve_party.slice(get_reserve_limit())
	if excess.is_empty():
		return false
	for character_id: String in excess:
		_roster[character_id].awaiting_hq_bar = true
		if not _reserve_overflow.has(character_id):
			_reserve_overflow.append(character_id)
	EventBus.reserve_overflowed.emit(excess)
	return true


## Mengambil daftar anggota yang dipindah ke bar karena cadangan penuh dan belum diberitahukan,
## lalu mengosongkannya. Dipakai FieldHUD, juga setelah memuat simpanan sebelum petanya tampil.
func take_reserve_overflow() -> Array[String]:
	var moved: Array[String] = _reserve_overflow.duplicate()
	_reserve_overflow.clear()
	return moved


## Slot untuk tokoh kunci: yang kosong dulu, lalu yang penghuninya boleh pergi. Keduanya mengutamakan
## baris yang cocok dengan jangkauan senjatanya. -1 = tidak ada.
func _find_story_slot(character_id: String) -> int:
	var weapon: Dictionary = DataManager.read_dict(DataManager.get_character(character_id), "weapon")
	var fits_front: bool = DataManager.read_string(weapon, "range", "") == "S"
	var slots: Array = range(PARTY_SIZE).filter(
		func(slot: int) -> bool: return is_front_row(slot) == fits_front)
	slots.append_array(range(PARTY_SIZE).filter(
		func(slot: int) -> bool: return is_front_row(slot) != fits_front))
	for slot: int in slots:
		if _party_slots[slot] == EMPTY_SLOT:
			return slot
	for slot: int in slots:
		if can_leave_party(_party_slots[slot]):
			return slot
	return -1


## Memasukkan anggota cadangan atau yang menunggu di bar ke sebuah slot. Penghuni lamanya (bila ada)
## bertukar tempat dengannya: ke cadangan atau ke bar markas, jadi jumlah cadangan tidak berubah dan
## batasnya tidak menghalangi. Semua syarat diperiksa sebelum ada yang diubah; bila penempatannya
## tetap gagal, keadaan sebelumnya dikembalikan.
func swap_into_party(slot: int, character_id: String) -> bool:
	if slot < 0 or slot >= PARTY_SIZE or not is_recruited(character_id):
		push_warning("GameState: '%s' tidak bisa masuk slot %d." % [character_id, slot])
		return false
	if (
			_party_slots.has(character_id) or is_absent(character_id) or is_guest(character_id)
			or not is_combatant(character_id)):
		return false
	var leaving_id: String = _party_slots[slot]
	if leaving_id != EMPTY_SLOT and not can_leave_party(leaving_id):
		return false
	var was_waiting: bool = is_awaiting_hq_bar(character_id)
	var leaving_was_waiting: bool = (
		leaving_id != EMPTY_SLOT and _roster[leaving_id].awaiting_hq_bar)
	_roster[character_id].awaiting_hq_bar = false
	if leaving_id != EMPTY_SLOT:
		_roster[leaving_id].awaiting_hq_bar = was_waiting
	if set_party_slot(slot, character_id):
		return true
	_roster[character_id].awaiting_hq_bar = was_waiting
	if leaving_id != EMPTY_SLOT:
		_roster[leaving_id].awaiting_hq_bar = leaving_was_waiting
	return false


## Menukar anggota cadangan dengan yang menunggu di bar markas, satu lawan satu. Jumlah cadangan
## tidak berubah, jadi cadangan yang penuh tidak menghalanginya. Keduanya diperiksa dulu sebelum
## ada yang diubah.
func swap_reserve_with_bar(reserve_id: String, waiting_id: String) -> bool:
	if not reserve_party.has(reserve_id) or not waiting_party.has(waiting_id):
		push_warning("GameState: '%s' (cadangan) dan '%s' (bar) tidak bisa ditukar." % [
			reserve_id, waiting_id])
		return false
	_roster[reserve_id].awaiting_hq_bar = true
	_roster[waiting_id].awaiting_hq_bar = false
	EventBus.party_changed.emit(get_party_slots())
	return true


## Memanggil anggota yang menunggu di bar markas ke cadangan; ditolak bila cadangan sudah penuh.
func call_from_hq_bar(waiting_id: String) -> bool:
	if not waiting_party.has(waiting_id) or is_reserve_full():
		return false
	_roster[waiting_id].awaiting_hq_bar = false
	EventBus.party_changed.emit(get_party_slots())
	return true


## Menitipkan anggota cadangan di bar markas.
func send_reserve_to_hq_bar(reserve_id: String) -> bool:
	if not reserve_party.has(reserve_id):
		return false
	_roster[reserve_id].awaiting_hq_bar = true
	EventBus.party_changed.emit(get_party_slots())
	return true


## Menitipkan anggota aktif di slot itu ke bar markas.
func send_to_hq_bar(slot: int) -> bool:
	if slot < 0 or slot >= PARTY_SIZE or not can_leave_party(_party_slots[slot]):
		return false
	var character_id: String = _party_slots[slot]
	if not _can_clear_slot(slot):
		return false
	_party_slots[slot] = EMPTY_SLOT
	_roster[character_id].awaiting_hq_bar = true
	EventBus.party_changed.emit(get_party_slots())
	return true


## `true` selama karakter dipinjam cerita, mis. muncul sebagai NPC.
func is_absent(character_id: String) -> bool:
	return _absent_members.has(character_id)


## Mengeluarkan karakter dari party tanpa menghapus level dan perlengkapannya. Ia juga tidak ada
## di cadangan sampai `return_to_party()`.
func remove_temporarily(character_id: String) -> bool:
	if not is_recruited(character_id) or is_absent(character_id):
		push_warning("GameState: '%s' tidak ada di party." % character_id)
		return false
	var slot: int = _party_slots.find(character_id)
	if not _vacate_party_slot(character_id):
		return false
	_absent_members[character_id] = slot
	EventBus.party_changed.emit(get_party_slots())
	return true


## Mengosongkan slot karakter (bila ada) tanpa mengumumkannya. Party tidak boleh kosong, jadi
## anggota aktif terakhir digantikan cadangan pertama; `false` jika cadangannya tidak ada.
func _vacate_party_slot(character_id: String) -> bool:
	var slot: int = _party_slots.find(character_id)
	if slot == -1:
		return true
	if active_party.size() > 1:
		_party_slots[slot] = EMPTY_SLOT
		return true
	if reserve_party.is_empty():
		push_warning("GameState: party tidak boleh kosong.")
		return false
	_party_slots[slot] = reserve_party[0]
	return true


## Mengembalikan karakter dari `remove_temporarily()` ke slot asalnya, ke slot kosong lain bila
## sudah terisi, atau ke cadangan bila party penuh.
func return_to_party(character_id: String) -> bool:
	if not is_absent(character_id):
		push_warning("GameState: '%s' tidak sedang dipinjam cerita." % character_id)
		return false
	var slot: int = _absent_members[character_id]
	_absent_members.erase(character_id)
	# -1 = sebelumnya memang di cadangan.
	if slot != -1 and _party_slots[slot] != EMPTY_SLOT:
		slot = _party_slots.find(EMPTY_SLOT)
	if slot != -1:
		_party_slots[slot] = character_id
	EventBus.party_changed.emit(get_party_slots())
	_seat_story_members()
	return true


# --- Tim cerita ---

## Tim yang sedang bertugas (kunci `squads.json`), atau `""`.
func get_active_squad() -> String:
	return _active_squad


## Anggota sebuah tim. Pemimpinnya selalu di urutan pertama.
func get_squad(squad_id: String) -> Array[String]:
	var members: Array[String] = []
	var leader: String = SquadRules.get_leader(squad_id)
	if is_recruited(leader):
		members.append(leader)
	for member: Variant in _squads.get(squad_id, []):
		if is_recruited(str(member)) and not members.has(str(member)):
			members.append(str(member))
	return members


## Tim tempat karakter ini ikut, atau `""`. Pemimpin selalu milik timnya sendiri.
func get_squad_of(character_id: String) -> String:
	for squad_id: String in SquadRules.get_squad_ids():
		if get_squad(squad_id).has(character_id):
			return squad_id
	return ""


## Mengganti isi sebuah tim. Ditolak bila timnya sudah selesai bertugas, kelebihan orang, atau ada
## anggota yang tidak bisa bertarung atau sudah ikut tim lain.
func set_squad(squad_id: String, members: Array[String]) -> bool:
	if not SquadRules.get_squad_ids().has(squad_id) or SquadRules.is_done(squad_id):
		return false
	var fighters: Array[String] = SquadRules.get_fighters()
	for member: String in members:
		if not fighters.has(member) or not get_squad_of(member) in ["", squad_id]:
			push_warning("GameState: '%s' tidak bisa masuk tim '%s'." % [member, squad_id])
			return false
	var accepted: Array[String] = [SquadRules.get_leader(squad_id)]
	for member: String in members:
		if not accepted.has(member):
			accepted.append(member)
	if accepted.size() > SquadRules.get_squad_size():
		push_warning("GameState: tim '%s' kelebihan anggota." % squad_id)
		return false
	_squads[squad_id] = accepted
	return true


## `true` bila semua tim yang belum bertugas sudah penuh.
func are_squads_ready() -> bool:
	return SquadRules.get_squad_ids().all(
		func(squad_id: String) -> bool:
			return (
				SquadRules.is_done(squad_id)
				or get_squad(squad_id).size() == SquadRules.get_squad_size()))


## Memberangkatkan sebuah tim: party aktif diganti anggotanya sampai `end_squad()`. Yang tertinggal
## disusulkan ke rata-rata party asal (level dan senjata), dan slot perlengkapan yang kosong diisi
## perlengkapan pinjaman markas. Yang memindahkan peta adalah pemanggilnya.
func start_squad(squad_id: String) -> bool:
	if (
			not _active_squad.is_empty() or not SquadRules.is_open()
			or SquadRules.is_done(squad_id) or not are_squads_ready()):
		return false
	var level: int = _get_average_level()
	var weapon_total: int = 0
	for character_id: String in active_party:
		weapon_total += _roster[character_id].weapon_level
	var weapon_level: int = roundi(float(weapon_total) / active_party.size())
	var members: Array[String] = get_squad(squad_id)
	for character_id: String in members:
		_prepare_for_squad(_roster[character_id], level, weapon_level)
	_home_slots = _party_slots.duplicate()
	_party_slots = SquadRules.arrange(members)
	_active_squad = squad_id
	heal_all_party()
	EventBus.party_changed.emit(get_party_slots())
	return true


## Memulihkan party asal. Dipanggil WorldMap begitu pemain berada di peta yang bukan milik tim itu,
## jadi berlaku lewat jalan pulang mana pun.
func end_squad() -> void:
	if _active_squad.is_empty():
		return
	_active_squad = ""
	for slot: int in PARTY_SIZE:
		_party_slots[slot] = (
			_home_slots[slot]
			if is_recruited(_home_slots[slot]) and not is_absent(_home_slots[slot]) else EMPTY_SLOT)
	_home_slots.clear()
	EventBus.party_changed.emit(get_party_slots())
	_seat_story_members()


func _prepare_for_squad(state: CharacterState, level: int, weapon_level: int) -> void:
	if state.level < level:
		state.level = level
		state.experience = 0
	state.weapon_level = maxi(state.weapon_level, weapon_level)
	var loaned: Dictionary = DataManager.read_dict(SquadRules.get_settings(), "loaned_gear")
	for slot_name: String in loaned:
		if state.equipped_gear.get(slot_name, "").is_empty():
			state.equipped_gear[slot_name] = DataManager.read_string(loaned, slot_name, "")


# --- Dialog ---

## Memeriksa `trigger_condition` dialog. Tanpa kondisi berarti selalu bisa dipicu.
func can_trigger_dialogue(dialogue_id: String) -> bool:
	var dialogue: Dictionary = DataManager.get_dialogue(dialogue_id)
	if dialogue.is_empty() or DemoRules.is_dialogue_locked(dialogue_id):
		return false
	if not dialogue.has("trigger_condition"):
		return true
	return is_condition_met(DataManager.read_dict(dialogue, "trigger_condition"))


## Chapter yang sedang dimainkan (1 sejak New Game; `set_chapter` 4 berarti Chapter 3 selesai).
func get_current_chapter() -> int:
	if DemoRules.is_locked(completed_chapter + 1):
		return DemoRules.get_last_chapter()
	return completed_chapter + 1


## Memeriksa object kondisi dari JSON; semua kuncinya harus terpenuhi. Object kosong selalu terpenuhi.
func is_condition_met(condition: Dictionary) -> bool:
	for key: String in condition:
		# Chapter yang sedang dimainkan paling tidak sekian (`set_chapter`), mis. pembuka Chapter 4.
		if key == "min_chapter":
			if get_current_chapter() < DataManager.read_int(condition, key, 1):
				return false
			continue
		# Semua flag di daftar ini menyala (mis. tiga daun Ulva, dikumpulkan dalam urutan bebas).
		if key == "required_flags":
			for entry: Variant in DataManager.read_array(condition, key):
				if not get_flag(str(entry)):
					return false
			continue
		# Tidak satu pun flag di daftar ini menyala.
		if key == "blocked_by_flags":
			for entry: Variant in DataManager.read_array(condition, key):
				if get_flag(str(entry)):
					return false
			continue
		var target: String = DataManager.read_string(condition, key, "")
		match key:
			"required_flag":
				if not get_flag(target):
					return false
			# Mencegah adegan sekali jalan terulang.
			"blocked_by_flag":
				if get_flag(target):
					return false
			"recruited":
				if not is_recruited(target):
					return false
			# Yang gugur pernah direkrut, jadi ajakan bergabungnya tidak muncul lagi.
			"not_recruited":
				if is_recruited(target) or is_fallen(target):
					return false
			# Ikut bepergian: di party aktif atau cadangan (bukan di bar, markas, atau dipinjam cerita).
			"in_party":
				if not active_party.has(target) and not reserve_party.has(target):
					return false
			"required_item":
				if get_item_count(target) <= 0:
					return false
			# Aturan bersama yang tidak muat dalam satu kunci, mis. perahu bebas (`FerryRules`).
			"rule":
				if not _is_rule_met(target):
					return false
			_:
				push_warning("GameState: kondisi '%s' tidak dikenal." % key)
				return false
	return true


func _is_rule_met(rule_id: String) -> bool:
	match rule_id:
		FerryRules.RULE_ID:
			return FerryRules.is_open()
	push_warning("GameState: aturan kondisi '%s' tidak dikenal." % rule_id)
	return false


## Menjalankan `actions` dari sebuah node atau pilihan dialog (yang tanpa `actions` diabaikan).
func apply_dialogue_actions(node: Dictionary, key: String = "actions") -> void:
	if not node.has(key):
		return
	var gifts: Dictionary[String, int] = {}
	for action: Variant in DataManager.read_array(node, key):
		if not action is Dictionary:
			push_warning("GameState: aksi dialog harus berupa object.")
		elif (action as Dictionary).get("type") == "give_item":
			_give_item(action, gifts)
		else:
			_apply_action(action)
	if not gifts.is_empty():
		EventBus.gift_received.emit(gifts)


## Item biasa dicatat di `gifts` supaya semua pemberian satu baris dialog diumumkan sekaligus.
func _give_item(action: Dictionary, gifts: Dictionary[String, int]) -> void:
	var item_id: String = DataManager.read_string(action, "item_id", "")
	var amount: int = DataManager.read_int(action, "amount", 1)
	if add_item(item_id, amount) and not is_key_item(item_id):
		gifts[item_id] = gifts.get(item_id, 0) + amount


func _set_potch(amount: int) -> void:
	_potch = amount
	EventBus.potch_changed.emit(amount)


func _set_item_count(item_id: String, count: int) -> void:
	_item_counts[item_id] = count
	EventBus.item_count_changed.emit(item_id, count)


func _apply_action(action: Dictionary) -> void:
	var type: String = DataManager.read_string(action, "type", "")
	match type:
		"recruit_character":
			var recruit_type: String = DataManager.read_optional_string(action, "recruit_type")
			recruit_character(
				DataManager.read_string(action, "target_id", ""),
				RECRUIT_ALLIANCE if recruit_type.is_empty() else recruit_type)
		"remove_guest":
			remove_guest(DataManager.read_string(action, "target_id", ""))
		"lose_character":
			lose_character(DataManager.read_string(action, "target_id", ""))
		"temp_remove_party":
			remove_temporarily(DataManager.read_string(action, "target_id", ""))
		"return_party":
			return_to_party(DataManager.read_string(action, "target_id", ""))
		"wake_up_from_bed":
			if EventBus.wake_up_requested.has_connections():
				EventBus.wake_up_requested.emit()
			else:
				# Tanpa BedSleeper tidak ada adegannya; jangan biarkan dialog menunggu selamanya.
				push_warning("GameState: tidak ada yang tidur di map ini.")
				EventBus.cutscene_action_completed.emit(type)
		"play_cutscene":
			var cutscene_id: String = DataManager.read_string(action, "cutscene_id", "")
			if FieldCutscene.is_available(get_tree(), cutscene_id):
				EventBus.cutscene_requested.emit(cutscene_id)
			else:
				# Jangan biarkan dialog menunggu selamanya.
				push_warning("GameState: adegan '%s' tidak ada di map ini." % cutscene_id)
				EventBus.cutscene_action_completed.emit(type)
		"set_flag":
			var flag_name: String = DataManager.read_string(action, "flag_name", "")
			if not flag_name.is_empty():
				set_flag(flag_name, DataManager.read_bool(action, "value", true))
		"toggle_flag":
			var toggled_flag: String = DataManager.read_string(action, "flag_name", "")
			if not toggled_flag.is_empty():
				set_flag(toggled_flag, not get_flag(toggled_flag))
		"consume_item":
			var item_id: String = DataManager.read_string(action, "item_id", "")
			if not remove_item(item_id, DataManager.read_int(action, "amount", 1)):
				push_warning("GameState: item '%s' tidak cukup untuk aksi dialog." % item_id)
		"equip_rune":
			# Rune pemberian cerita masuk simpanan dulu, lalu langsung dipasang.
			var rune_id: String = DataManager.read_string(action, "rune_id", "")
			add_rune(rune_id)
			if not equip_rune(
					DataManager.read_string(action, "target_id", ""),
					DataManager.read_string(action, "slot", ""), rune_id):
				push_warning("GameState: rune '%s' tidak bisa dipasang aksi dialog." % rune_id)
		"open_blacksmith":
			EventBus.blacksmith_requested.emit()
		"open_monster_book":
			# Ditunda agar dialog yang memintanya sempat ditutup lebih dulu.
			EventBus.monster_book_requested.emit.call_deferred()
		"open_squads":
			EventBus.squads_requested.emit.call_deferred()
		"open_waystone_travel":
			# Ditunda agar dialog yang memintanya sempat ditutup lebih dulu.
			EventBus.waystone_travel_requested.emit.call_deferred()
		"open_castle_lift":
			# Ditunda agar dialog yang memintanya sempat ditutup lebih dulu.
			EventBus.castle_lift_requested.emit.call_deferred()
		"open_barter":
			# Ditunda agar dialog yang memintanya sempat ditutup lebih dulu.
			EventBus.barter_requested.emit.call_deferred()
		"move_weights":
			EventBus.weights_move_requested.emit(
				DataManager.read_string(action, "place", ""), DataManager.read_int(action, "amount", 0))
		"open_party_bar":
			# Ditunda agar dialog yang memintanya sempat ditutup lebih dulu.
			EventBus.party_bar_requested.emit.call_deferred()
		"stay_at_inn":
			EventBus.inn_stay_requested.emit()
		"open_save":
			# Ditunda agar dialog yang memintanya sempat ditutup lebih dulu.
			EventBus.save_requested.emit.call_deferred()
		"heal_all_party":
			heal_all_party()
		"change_scene":
			_request_scene_fade(action)
			# `set_chapter` di baris yang sama sudah melewati chapter terakhir demo: ceritanya berhenti di sini.
			if _demo_end_pending:
				_demo_end_pending = false
				EventBus.scene_change_requested.emit(DemoRules.END_SCENE_PATH, "")
				return
			EventBus.scene_change_requested.emit(
				DataManager.read_string(action, "scene_path", ""),
				DataManager.read_optional_string(action, "spawn_id"))
		"start_battle":
			EventBus.battle_requested.emit(BattleRequest.from_action(action))
		"start_war_battle":
			EventBus.war_battle_requested.emit(WarBattleRequest.from_action(action))
		"set_chapter":
			# Chapter yang sedang dimainkan selalu satu di atas chapter terakhir yang tamat.
			completed_chapter = DataManager.read_int(
				action, "chapter_number", completed_chapter + 1) - 1
			_demo_end_pending = DemoRules.is_locked(completed_chapter + 1)
		"trigger_chapter_end":
			completed_chapter = DataManager.read_int(action, "chapter_number", completed_chapter)
			EventBus.chapter_ended.emit(completed_chapter)
			_request_scene_fade(action)
			EventBus.scene_change_requested.emit(
				DataManager.read_string(action, "next_scene", ""), "")
		_:
			push_warning("GameState: tipe aksi dialog '%s' tidak dikenal." % type)


## Aksi pindah scene boleh punya `fade_seconds`; tanpa itu layarnya langsung berganti.
func _request_scene_fade(action: Dictionary) -> void:
	if action.has("fade_seconds"):
		EventBus.scene_fade_requested.emit(DataManager.read_float(action, "fade_seconds", 0.0))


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
			return get_gathered_echo_count() >= DataManager.read_int(condition, "required_count", 0)
	push_warning("GameState: unlock_condition '%s' tidak dikenal." % type)
	return false


func _get_max_hp(state: CharacterState) -> int:
	return get_total_stats(state)["hp"]


func _collect_recruited_echoes() -> Dictionary[int, String]:
	var found: Dictionary[int, String] = {}
	for character_id: String in _roster:
		var data: Dictionary = DataManager.get_character(character_id)
		if is_guest(character_id) or data.get("echo_number") == null:
			continue
		var number: int = DataManager.read_int(data, "echo_number", 0)
		if found.has(number):
			push_warning("GameState: Gema nomor %d dipakai '%s' dan '%s'." % [
				number, found[number], character_id])
			continue
		found[number] = character_id
	found.sort()
	return found


func _create_character_state(
		character_id: String, data: Dictionary, level: int) -> CharacterState:
	var state: CharacterState = CharacterState.new()
	state.character_id = character_id
	state.level = level
	state.weapon_level = DataManager.read_int(DataManager.read_dict(data, "weapon"), "level", 1)
	var rune_slots: Dictionary = DataManager.read_dict(data, "rune_slots")
	for slot_name: String in RuneRules.SLOTS:
		state.equipped_runes[slot_name] = DataManager.read_optional_string(
			DataManager.read_dict(rune_slots, slot_name), "equipped_rune_id")
	var gear: Dictionary = DataManager.read_dict(data, "equipped_gear")
	for slot_name: String in GearRules.SLOTS:
		state.equipped_gear[slot_name] = DataManager.read_optional_string(gear, slot_name)
	state.can_equip_shield = GearRules.can_equip_shield(data)
	state.current_hp = _get_max_hp(state)
	state.spell_charges = get_max_spell_charges(state)
	return state
