class_name CastleResidentNPC
extends NPCInteractable
## Rekrutan yang bertugas di fasilitas kastilnya (`castle_facility` di `characters.json`). Anggota
## party aktif, cadangan, dan Guest ikut rombongan, jadi posnya kosong sampai mereka tinggal di bar
## atau kembali bertugas.
##
## Ucapannya dari `dialogues` fasilitas itu di `castle.json`. Fasilitas yang punya `shop` membuka
## tokonya setelah ucapan itu selesai.

var _facility_id: String = ""
## Syarat dari `away` fasilitasnya: selama terpenuhi ia berada di peta lain, jadi posnya kosong.
var _away_condition: Dictionary = {}
## Sedang berdiri di dekat pemain sebagai pemeran dialog (PartyStage).
var _is_staged: bool = false


func _ready() -> void:
	super()
	EventBus.party_changed.connect(_on_event_bus_party_changed)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)


## Panggil sebelum node masuk scene tree.
func setup_resident(character_id: String, facility_id: String) -> void:
	npc_id = character_id
	_facility_id = facility_id
	var facility: Dictionary = CastleRules.get_facility(facility_id)
	var dialogues: Dictionary = (
		DataManager.read_dict(facility, "dialogues") if facility.has("dialogues") else {})
	_npc_dialogues = (
		DataManager.read_array(dialogues, character_id) if dialogues.has(character_id) else [])
	var away: Dictionary = (
		DataManager.read_dict(facility, "away") if facility.has("away") else {})
	_away_condition = (
		DataManager.read_dict(away, character_id) if away.has(character_id) else {})
	facing = _read_facing(facility)


## Mengosongkan posnya selama dialog yang sedang berjalan.
func step_aside() -> void:
	_is_staged = true
	_refresh_presence()


func interact(player_position: Vector3) -> void:
	if not _facility_id.is_empty() and CastleRules.get_facility(_facility_id).has("shop"):
		EventBus.dialogue_finished.connect(_open_shop, CONNECT_ONE_SHOT)
	super(player_position)


func _is_present() -> bool:
	return (
		super() and not _is_staged and CastleRules.is_resident(npc_id) and _is_post_open()
		and (_away_condition.is_empty() or not GameState.is_condition_met(_away_condition)))


func _is_post_open() -> bool:
	return CastleRules.is_facility_open(_facility_id)


func _open_shop(_dialogue_id: String) -> void:
	var shop: Dictionary = DataManager.read_dict(CastleRules.get_facility(_facility_id), "shop")
	EventBus.shop_requested.emit(
		DataManager.read_string(shop, "town_id", ""),
		DataManager.read_string(shop, "facility_id", ""))


func _on_event_bus_party_changed(_slots: Array[String]) -> void:
	_refresh_presence()


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	if _is_staged:
		_is_staged = false
		_refresh_presence()
