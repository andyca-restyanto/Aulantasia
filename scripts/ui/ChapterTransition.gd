class_name ChapterTransition
extends Control
## Layar penutup chapter: judul, ringkasan, dan jumlah Gema yang terkumpul, serta pilihan memuat.
## Teks tiap chapter berasal dari `data/json/chapters.json`.

@export var fade_seconds: float = 1.5

@onready var _chapter_label: Label = %ChapterLabel
@onready var _title_label: Label = %TitleLabel
@onready var _summary_label: Label = %SummaryLabel
@onready var _echo_label: Label = %EchoLabel
@onready var _next_label: Label = %NextLabel
@onready var _load_panel: LoadPanel = %LoadPanel
@onready var _restart_button: Button = %RestartButton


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
	_restart_button.text = DataManager.read_string(texts, "restart", "")
	_restart_button.pressed.connect(_on_restart_button_pressed)
	modulate.a = 0.0
	var tween: Tween = create_tween()
	tween.tween_property(self, "modulate:a", 1.0, fade_seconds)
	# Baru difokuskan setelah layarnya tampil penuh, agar Enter beruntun dari dialog terakhir
	# tidak langsung memulai ulang permainan.
	tween.tween_callback(_focus_first_button)


func _focus_first_button() -> void:
	if not _load_panel.focus_load_button():
		_restart_button.grab_focus()


func _on_restart_button_pressed() -> void:
	_restart_button.disabled = true
	GameState.start_new_game()
	EventBus.scene_change_requested.emit(
		ProjectSettings.get_setting("application/run/main_scene", ""), "")
