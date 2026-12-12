extends Node
## Memutar BGM dan berpindah lagu dengan crossfade.
##
## Lagu tiap peta diambil dari `bgm` di `maps.json`, lagu pertarungan dari `bgm` di
## `encounters.json` (opsional) atau `battle_bgm` di `audio.json`. Daftar file dan volumenya
## ada di `tracks` pada `audio.json`.

const BGM_BUS: StringName = &"BGM"
## Ekstensi yang dicoba untuk tiap lagu, urut prioritas.
const EXTENSIONS: Array[String] = ["ogg", "mp3", "wav"]

## Lagu yang sedang diputar atau sedang masuk; `""` = hening.
var current_track: String = ""

## Dua pemutar bergantian: satu untuk lagu sekarang, satu untuk lagu yang memudar.
var _active_player: AudioStreamPlayer
var _fading_player: AudioStreamPlayer
var _fade_tween: Tween
## Lagu field sebelum pertarungan beserta posisinya, agar berlanjut setelah kembali.
var _resume_track: String = ""
var _resume_seconds: float = 0.0


func _ready() -> void:
	# Musik tetap berjalan saat menu menjeda permainan.
	process_mode = Node.PROCESS_MODE_ALWAYS
	_active_player = _create_player()
	_fading_player = _create_player()
	EventBus.map_entered.connect(_on_event_bus_map_entered)
	EventBus.battle_started.connect(_on_event_bus_battle_started)
	EventBus.chapter_ended.connect(_on_event_bus_chapter_ended)


## Crossfade ke `track_id` (`""` = hening). Tidak berpengaruh bila lagu itu sudah diputar.
func play_bgm(track_id: String, from_seconds: float = 0.0) -> void:
	if track_id == current_track:
		return
	var fade_seconds: float = _get_fade_seconds(track_id)
	current_track = track_id
	var previous: AudioStreamPlayer = _active_player
	_active_player = _fading_player
	_fading_player = previous

	if _fade_tween != null:
		_fade_tween.kill()
	_active_player.stop()
	# Kurva sinus di kedua sisi menjaga kenyaringan gabungannya tetap rata.
	_fade_tween = create_tween().set_parallel().set_trans(Tween.TRANS_SINE)
	_fade_tween.tween_property(
		_fading_player, "volume_linear", 0.0, fade_seconds).set_ease(Tween.EASE_IN)
	var stream: AudioStream = _load_stream(track_id)
	if stream != null:
		_active_player.stream = stream
		_active_player.volume_linear = 0.0
		_active_player.play(from_seconds)
		_fade_tween.tween_property(
			_active_player, "volume_linear", _get_volume_linear(track_id), fade_seconds
		).set_ease(Tween.EASE_OUT)
	_fade_tween.chain().tween_callback(_fading_player.stop)


func stop_bgm() -> void:
	play_bgm("")


func _create_player() -> AudioStreamPlayer:
	var player: AudioStreamPlayer = AudioStreamPlayer.new()
	player.bus = BGM_BUS
	add_child(player)
	return player


## Memuat lagu yang selalu berulang, atau `null` (hening) bila filenya belum ada.
func _load_stream(track_id: String) -> AudioStream:
	if track_id.is_empty():
		return null
	var base_path: String = DataManager.read_string(_get_track(track_id), "path", "")
	for extension: String in EXTENSIONS:
		var path: String = "%s.%s" % [base_path, extension]
		if ResourceLoader.exists(path, "AudioStream"):
			var stream: AudioStream = load(path)
			_enable_loop(stream)
			return stream
	push_warning("AudioManager: file lagu '%s' belum ada (%s), diputar hening." % [
		track_id, base_path])
	return null


func _enable_loop(stream: AudioStream) -> void:
	if stream is AudioStreamOggVorbis:
		(stream as AudioStreamOggVorbis).loop = true
	elif stream is AudioStreamMP3:
		(stream as AudioStreamMP3).loop = true
	elif stream is AudioStreamWAV:
		var wav: AudioStreamWAV = stream
		wav.loop_mode = AudioStreamWAV.LOOP_FORWARD
		wav.loop_end = roundi(wav.get_length() * wav.mix_rate)


func _get_track(track_id: String) -> Dictionary:
	return DataManager.read_dict(DataManager.get_entry("audio", "tracks"), track_id)


func _get_volume_linear(track_id: String) -> float:
	return db_to_linear(DataManager.read_float(_get_track(track_id), "volume_db", 0.0))


## Lagu boleh menentukan lama crossfade sendiri lewat `fade_seconds`.
func _get_fade_seconds(track_id: String) -> float:
	var settings: Dictionary = DataManager.get_entry("audio", "settings")
	var default_seconds: float = DataManager.read_float(settings, "fade_seconds", 1.0)
	if track_id.is_empty() or not _get_track(track_id).has("fade_seconds"):
		return default_seconds
	return DataManager.read_float(_get_track(track_id), "fade_seconds", default_seconds)


func _on_event_bus_map_entered(map_id: String, _display_name: String) -> void:
	var track_id: String = DataManager.read_optional_string(
		DataManager.get_entry("maps", map_id), "bgm")
	play_bgm(track_id, _resume_seconds if track_id == _resume_track else 0.0)
	_resume_track = ""


func _on_event_bus_battle_started(encounter_id: String) -> void:
	_resume_track = current_track
	_resume_seconds = _active_player.get_playback_position()
	var track_id: String = DataManager.read_optional_string(
		DataManager.get_encounter(encounter_id), "bgm")
	if track_id.is_empty():
		track_id = DataManager.read_string(
			DataManager.get_entry("audio", "settings"), "battle_bgm", "")
	play_bgm(track_id)


func _on_event_bus_chapter_ended(_chapter_number: int) -> void:
	stop_bgm()
