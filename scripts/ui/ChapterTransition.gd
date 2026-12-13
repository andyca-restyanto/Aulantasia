class_name ChapterTransition
extends Control
## Layar penutup chapter: judul, ringkasan, dan jumlah Gema yang terkumpul, serta tombol ke TitleScreen.
## Teks tiap chapter berasal dari `data/json/chapters.json`.

@export var fade_seconds: float = 1.5

@onready var _chapter_label: Label = %ChapterLabel
@onready var _title_label: Label = %TitleLabel
@onready var _summary_label: Label = %SummaryLabel
@onready var _echo_label: Label = %EchoLabel
@onready var _next_label: Label = %NextLabel
@onready var _title_button: Button = %ReturnToTitleButton


func _ready() -> void:
	var texts: Dictionary = DataManager.get_entry("chapters", "labels")
	# Dijalankan sendirian (F6) belum ada chapter yang tamat, jadi tampilkan chapter 1.
	var number: int = maxi(1, GameState.completed_chapter)
	var chapter: Dictionary = DataManager.get_entry("chapters", "chapter_%d" % number)
	_chapter_label.text = DataManager.read_string(texts, "completed", "").format({"number": number})
	_title_label.text = DataManager.read_string(chapter, "title", "")
	_summary_label.text = DataManager.read_string(chapter, "summary", "")
	_echo_label.text = DataManager.read_string(texts, "echoes", "").format(
		{"count": GameState.recruited_echoes.size()})
	_next_label.text = DataManager.read_string(chapter, "next", "")
	_title_button.text = DataManager.read_string(texts, "return_to_title", "")
	_title_button.pressed.connect(_on_title_button_pressed)
	modulate.a = 0.0
	var tween: Tween = create_tween()
	tween.tween_property(self, "modulate:a", 1.0, fade_seconds)
	# Baru difokuskan setelah layarnya tampil penuh, agar Enter beruntun dari dialog terakhir
	# tidak langsung menutupnya.
	tween.tween_callback(_title_button.grab_focus)


func _on_title_button_pressed() -> void:
	_title_button.disabled = true
	EventBus.scene_change_requested.emit(
		ProjectSettings.get_setting("application/run/main_scene", ""), "")
