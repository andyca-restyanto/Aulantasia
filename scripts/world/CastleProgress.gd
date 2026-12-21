class_name CastleProgress
extends Node
## Menaikkan level kastil di Balairung (`CastleEventHall.tscn`): setelah pemain bermalam dan jumlah
## Rekrutan Aktif cukup, adegan level berikutnya diputar. Adegan itu yang menyalakan flag levelnya,
## jadi area dan fasilitasnya langsung terbuka. Paling banyak satu level tiap malam. Aula Utama
## hanya memberi petunjuk lewat CastleEventHint.

## Jeda setelah dialog, menu, atau pindah map, supaya adegan cerita sempat mulai lebih dulu.
const DELAY: float = 0.6

var _is_in_dialogue: bool = false
var _idle_seconds: float = 0.0
## Level yang adegannya sedang diputar; 0 = tidak ada.
var _rising_level: int = 0


func _ready() -> void:
	EventBus.dialogue_started.connect(_on_event_bus_dialogue_started)
	EventBus.dialogue_finished.connect(_on_event_bus_dialogue_finished)


func _process(delta: float) -> void:
	if (
			_is_in_dialogue or SceneFlow.is_changing_scene()
			or not GameState.get_flag(CastleRules.NIGHT_FLAG)):
		_idle_seconds = 0.0
		return
	_idle_seconds += delta
	if _idle_seconds >= DELAY:
		_idle_seconds = 0.0
		_use_night()


func _use_night() -> void:
	var dialogue_id: String = CastleRules.get_pending_level_dialogue()
	GameState.set_flag(CastleRules.NIGHT_FLAG, false)
	if not dialogue_id.is_empty():
		_rising_level = CastleRules.get_level() + 1
		EventBus.dialogue_requested.emit(dialogue_id)


func _on_event_bus_dialogue_started(_dialogue_id: String) -> void:
	_is_in_dialogue = true


func _on_event_bus_dialogue_finished(_dialogue_id: String) -> void:
	_is_in_dialogue = false
	if _rising_level > 0 and CastleRules.get_level() >= _rising_level:
		EventBus.field_notice_requested.emit(
			"castle_level_up", CastleRules.get_status_values())
	_rising_level = 0
