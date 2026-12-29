class_name DemoRules
extends RefCounted
## Batas cerita versi demo. Hanya berlaku di hasil ekspor yang menyalakan fitur `demo` (preset "Web Demo"
## di `export_presets.cfg`); di editor dan game penuh semuanya bernilai salah.
## Chapter terakhir dan teksnya ada di `demo` pada `data/json/chapters.json`.

const FEATURE: String = "demo"
## Untuk mencoba batas demo dari editor: `godot --path . -- --demo`.
const TEST_ARGUMENT: String = "--demo"
const END_SCENE_PATH: String = "res://scenes/ui/ChapterTransition.tscn"


static func is_demo() -> bool:
	return OS.has_feature(FEATURE) or (
		OS.is_debug_build() and OS.get_cmdline_user_args().has(TEST_ARGUMENT))


static func get_last_chapter() -> int:
	return DataManager.read_int(DataManager.get_entry("chapters", "demo"), "last_chapter", 1)


## Benar bila `chapter` tidak boleh dimainkan di versi ini.
static func is_locked(chapter: int) -> bool:
	return is_demo() and chapter > get_last_chapter()


## Adegan chapter yang terkunci dikenali dari awalan ID-nya, mis. `ch6_s01_a_crown`.
static func is_dialogue_locked(dialogue_id: String) -> bool:
	return is_demo() and dialogue_id.begins_with("ch%d_" % (get_last_chapter() + 1))


## Mengganti `text` di layar akhir chapter dengan ucapan penutup demo.
static func get_end_text(chapter: int, text: String) -> String:
	if not is_demo() or chapter < get_last_chapter():
		return text
	return DataManager.read_string(DataManager.get_entry("chapters", "demo"), "end_text", text)
