class_name FerryRules
extends RefCounted
## Syarat perahu bebas antar-kota dari `ferry` di `rivers.json`: rute Sungai Barat dari dermaga markas
## ke Valenport dan dermaga sungai Misstown, beserta jalan pulangnya.
##
## Perahu bebas aktif bila semua `requirements` terpenuhi (markas Aethel-Crown sudah dimiliki, Toby
## sudah direkrut, dan pelayaran pertama bersama Toby sudah dilakukan), atau salah satu
## `story_bypass_flags` menyala. Perpindahan kapal dari adegan cerita (`change_scene` di dialog,
## VoyageCutscene, SailingCutscene) tidak melewati aturan ini, jadi selalu berjalan.
##
## Kondisi JSON memakai aturan ini lewat `{"rule": "ferry_open"}` (lihat `GameState.is_condition_met()`).

const TABLE: String = "rivers"
const SECTION: String = "ferry"
## Nilai `rule` di kondisi JSON.
const RULE_ID: String = "ferry_open"


## `true` bila pemain boleh berlayar bebas antar-dermaga sekarang.
static func is_open() -> bool:
	for flag_name: Variant in DataManager.read_array(_get_section(), "story_bypass_flags"):
		if GameState.get_flag(str(flag_name)):
			return true
	return get_blocked_notice().is_empty()


## Kunci `notices` di `field_text.json` untuk syarat pertama yang belum terpenuhi; `""` bila semua
## syarat terpenuhi.
static func get_blocked_notice() -> String:
	for entry: Variant in DataManager.read_array(_get_section(), "requirements"):
		var requirement: Dictionary = entry if entry is Dictionary else {}
		if not GameState.is_condition_met(DataManager.read_dict(requirement, "condition")):
			return DataManager.read_string(requirement, "notice", "")
	return ""


## Penjelasan syarat perahu baru ditampilkan sejak `explain_after_flag`, supaya pesan dermaga di
## chapter sebelumnya tidak berubah.
static func should_explain() -> bool:
	var flag_name: String = DataManager.read_optional_string(_get_section(), "explain_after_flag")
	return flag_name.is_empty() or GameState.get_flag(flag_name)


static func _get_section() -> Dictionary:
	return DataManager.get_entry(TABLE, SECTION)
