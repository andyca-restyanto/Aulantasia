class_name SaveSlotCard
extends Button
## Kartu satu slot simpanan di SaveLoadMenu: nomor slot, chapter, lokasi, dan waktu simpannya.
## Semua teks dari `save_slots` di `menu_text.json`.

const SECONDS_PER_MINUTE: int = 60
const MINUTES_PER_HOUR: int = 60

## Nomor slot (1 sampai `GameState.SAVE_SLOT_COUNT`). Atur sebelum masuk scene tree.
var slot_id: int = 1

@onready var _slot_label: Label = %SlotLabel
@onready var _place_label: Label = %PlaceLabel
@onready var _progress_label: Label = %ProgressLabel
@onready var _saved_at_label: Label = %SavedAtLabel
@onready var _latest_label: Label = %LatestLabel


func _ready() -> void:
	_slot_label.text = read_text("slot").format({"number": slot_id})
	_latest_label.text = read_text("latest")


static func read_text(key: String) -> String:
	return DataManager.read_string(DataManager.get_entry("menu_text", "save_slots"), key, "")


## Chapter dan lokasi dalam satu baris; dipakai juga oleh TitleScreen.
static func describe_place(summary: GameState.SaveSummary) -> String:
	var parts: PackedStringArray = [read_text("chapter").format({"number": summary.chapter})]
	if DataManager.has_entry("maps", summary.map_id):
		parts.append(DataManager.read_string(
			DataManager.get_entry("maps", summary.map_id), "display_name", summary.map_id))
	return read_text("separator").join(parts)


## Membaca ulang isi slot. `summary` `null` = kosong atau rusak; `can_pick` mengatur apakah
## kartunya bisa dipilih.
func refresh(summary: GameState.SaveSummary, is_latest: bool, can_pick: bool) -> void:
	disabled = not can_pick
	focus_mode = Control.FOCUS_ALL if can_pick else Control.FOCUS_NONE
	_latest_label.visible = is_latest
	if summary == null:
		_place_label.text = read_text("broken" if GameState.has_save(slot_id) else "empty")
		_progress_label.text = ""
		_saved_at_label.text = ""
	else:
		_place_label.text = describe_place(summary)
		_progress_label.text = _describe_progress(summary)
		_saved_at_label.text = _format_saved_at(summary.saved_at)
	_progress_label.visible = not _progress_label.text.is_empty()


static func _describe_progress(summary: GameState.SaveSummary) -> String:
	var parts: PackedStringArray = []
	if summary.play_seconds >= 0.0:
		var minutes: int = floori(summary.play_seconds / SECONDS_PER_MINUTE)
		parts.append(read_text("play_time").format({
			"hours": floori(float(minutes) / MINUTES_PER_HOUR),
			"minutes": "%02d" % (minutes % MINUTES_PER_HOUR)}))
	parts.append(read_text("echoes").format({"count": summary.echo_count}))
	if not summary.route.is_empty():
		parts.append(DataManager.read_string(DataManager.read_dict(
			DataManager.get_entry("menu_text", "save_slots"), "routes"), summary.route, ""))
	return read_text("separator").join(parts)


## Tanggal dan jam menurut zona waktu pemain; kosong bila waktunya tidak diketahui.
static func _format_saved_at(saved_at: int) -> String:
	if saved_at <= 0:
		return ""
	var offset_minutes: int = Time.get_time_zone_from_system()["bias"]
	var date: Dictionary = Time.get_datetime_dict_from_unix_time(
		saved_at + offset_minutes * SECONDS_PER_MINUTE)
	return read_text("saved_at").format({
		"day": "%02d" % date["day"], "month": "%02d" % date["month"], "year": date["year"],
		"hour": "%02d" % date["hour"], "minute": "%02d" % date["minute"]})
