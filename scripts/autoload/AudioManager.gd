extends Node
## Memutar BGM, berpindah lagu dengan crossfade, dan memutar efek suara (`play_sfx()`).
##
## Lagu tiap peta diambil dari `bgm` di `maps.json`, lagu pertarungan dari `bgm` di
## `encounters.json` (opsional) atau `battle_bgm` di `audio.json`. Daftar file dan volumenya
## ada di `tracks` pada `audio.json`. Lagu peta bisa berganti menurut cerita lewat `variants`
## (`track` + `condition`, yang pertama terpenuhi dipakai), juga saat pemain sedang di peta itu.
##
## Menang memutar lagu kemenangan sekali: `victory_bgm` atau `war_victory_bgm` di `audio.json`, kecuali
## pertarungannya punya `victory_bgm` sendiri. Lagu dengan `"loops": false` tidak berulang dan langsung
## terdengar penuh, sementara lagu sebelumnya memudar.
##
## Efek suara ada di `sfx` pada `audio.json`.
##
## Volume pilihan pemain (`volumes` di `audio.json`, kuncinya nama bus) disimpan di `CONFIG_PATH`
## dan diatur lewat ControlSettingsUI.

const CONFIG_PATH: String = "user://audio.cfg"
const CONFIG_SECTION: String = "volume"
const BGM_BUS: StringName = &"BGM"
const SFX_BUS: StringName = &"SFX"
## Suara yang sama boleh terdengar bertumpuk sebanyak ini.
const SFX_POLYPHONY: int = 4
## Ekstensi yang dicoba untuk tiap lagu, urut prioritas.
const EXTENSIONS: Array[String] = ["ogg", "mp3", "wav"]

## Lagu yang sedang diputar atau sedang masuk; `""` = hening.
var current_track: String = ""

## Lagu peta yang sedang ditempati sebelum `variants` diperiksa; `""` di luar peta.
var _map_track: String = ""

## Lagu peta yang dikembalikan `end_scene_bgm()`.
var _scene_map_track: String = ""
## Lagu kemenangan pertarungan yang sedang berjalan.
var _victory_track: String = ""

## Dua pemutar bergantian: satu untuk lagu sekarang, satu untuk lagu yang memudar.
var _active_player: AudioStreamPlayer
var _fading_player: AudioStreamPlayer
var _fade_tween: Tween
## ID efek suara -> pemutarnya, dibuat saat pertama kali dipakai.
var _sfx_players: Dictionary[String, AudioStreamPlayer] = {}
## Lagu field sebelum pertarungan beserta posisinya, agar berlanjut setelah kembali.
var _resume_track: String = ""
var _resume_seconds: float = 0.0


func _ready() -> void:
	# Musik tetap berjalan saat menu menjeda permainan.
	process_mode = Node.PROCESS_MODE_ALWAYS
	_active_player = _create_player()
	_fading_player = _create_player()
	_load_volumes()
	EventBus.map_entered.connect(_on_event_bus_map_entered)
	EventBus.flag_changed.connect(_on_event_bus_flag_changed)
	EventBus.battle_started.connect(_on_event_bus_battle_started)
	EventBus.battle_finished.connect(_on_event_bus_battle_finished)
	EventBus.war_battle_started.connect(_on_event_bus_war_battle_started)
	EventBus.war_battle_won.connect(_on_event_bus_war_battle_won)
	EventBus.chapter_ended.connect(_on_event_bus_chapter_ended)
	EventBus.game_over_requested.connect(stop_bgm)


## Crossfade ke `track_id` (`""` = hening). Tidak berpengaruh bila lagu itu sudah diputar.
func play_bgm(track_id: String, from_seconds: float = 0.0) -> void:
	_map_track = ""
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
		_active_player.play(from_seconds)
		if _is_looping(track_id):
			_active_player.volume_linear = 0.0
			_fade_tween.tween_property(
				_active_player, "volume_linear", _get_volume_linear(track_id), fade_seconds
			).set_ease(Tween.EASE_OUT)
		else:
			# Pembukanya tidak boleh tertelan crossfade.
			_active_player.volume_linear = _get_volume_linear(track_id)
	_fade_tween.chain().tween_callback(_fading_player.stop)


func stop_bgm() -> void:
	play_bgm("")


## Lagu sementara selama adegan di peta; `end_scene_bgm()` mengembalikan lagu petanya.
func play_scene_bgm(track_id: String) -> void:
	if not _map_track.is_empty():
		_scene_map_track = _map_track
	play_bgm(track_id)


func end_scene_bgm() -> void:
	if _scene_map_track.is_empty():
		return
	var map_track: String = _scene_map_track
	_scene_map_track = ""
	play_bgm(_get_variant(map_track))
	_map_track = map_track


## Lagu kemenangan, menggantikan musik pertarungan. Bila filenya belum ada dipakai `victory_bgm`
## bawaan, dan bila itu pun belum ada musik pertarungannya memudar sampai hening.
func play_victory(track_id: String) -> void:
	for candidate: String in [track_id, _get_setting("victory_bgm")]:
		if not candidate.is_empty() and _has_stream(candidate):
			play_bgm(candidate)
			return
	push_warning("AudioManager: lagu kemenangan '%s' belum ada, diputar hening." % track_id)
	stop_bgm()


## Memutar satu efek suara dari `sfx` di `audio.json`; hening bila filenya belum ada.
func play_sfx(sfx_id: String) -> void:
	if sfx_id.is_empty():
		return
	if not _sfx_players.has(sfx_id):
		_sfx_players[sfx_id] = _create_sfx_player(sfx_id)
	if _sfx_players[sfx_id].stream != null:
		_sfx_players[sfx_id].play()


# --- Volume ---

## Nama bus yang volumenya bisa diatur, sesuai urutan di `audio.json`.
func get_volume_ids() -> Array[String]:
	var ids: Array[String] = []
	for bus_name: String in DataManager.get_entry("audio", "volumes"):
		if AudioServer.get_bus_index(bus_name) >= 0:
			ids.append(bus_name)
		else:
			push_warning("AudioManager: bus '%s' tidak ada." % bus_name)
	return ids


func get_volume_label(bus_name: String) -> String:
	return DataManager.read_string(_get_volume_data(bus_name), "label", bus_name)


## 0 (hening) sampai 1 (penuh).
func get_volume(bus_name: String) -> float:
	return AudioServer.get_bus_volume_linear(AudioServer.get_bus_index(bus_name))


## Langsung terdengar dan disimpan.
func set_volume(bus_name: String, volume: float) -> void:
	_apply_volume(bus_name, volume)
	_save_volumes()


func reset_volumes() -> void:
	for bus_name: String in get_volume_ids():
		_apply_volume(bus_name, _get_default_volume(bus_name))
	_save_volumes()


## Nilai yang tidak ada atau rusak di file memakai volume bawaan.
func _load_volumes() -> void:
	var config: ConfigFile = ConfigFile.new()
	if FileAccess.file_exists(CONFIG_PATH) and config.load(CONFIG_PATH) != OK:
		push_warning("AudioManager: %s tidak bisa dibaca, memakai volume bawaan." % CONFIG_PATH)
	for bus_name: String in get_volume_ids():
		var volume: float = _get_default_volume(bus_name)
		if config.has_section_key(CONFIG_SECTION, bus_name):
			var saved: Variant = config.get_value(CONFIG_SECTION, bus_name)
			if saved is float and is_finite(saved):
				volume = saved
		_apply_volume(bus_name, volume)


func _save_volumes() -> void:
	var config: ConfigFile = ConfigFile.new()
	for bus_name: String in get_volume_ids():
		config.set_value(CONFIG_SECTION, bus_name, get_volume(bus_name))
	var error: Error = config.save(CONFIG_PATH)
	if error != OK:
		push_error("AudioManager: gagal menyimpan %s (%s)." % [CONFIG_PATH, error_string(error)])


func _apply_volume(bus_name: String, volume: float) -> void:
	AudioServer.set_bus_volume_linear(
		AudioServer.get_bus_index(bus_name), clampf(volume, 0.0, 1.0))


func _get_default_volume(bus_name: String) -> float:
	return DataManager.read_float(_get_volume_data(bus_name), "default", 1.0)


func _get_volume_data(bus_name: String) -> Dictionary:
	return DataManager.read_dict(DataManager.get_entry("audio", "volumes"), bus_name)


# --- Pemutar ---

func _create_player() -> AudioStreamPlayer:
	var player: AudioStreamPlayer = AudioStreamPlayer.new()
	player.bus = BGM_BUS
	add_child(player)
	return player


func _create_sfx_player(sfx_id: String) -> AudioStreamPlayer:
	var data: Dictionary = DataManager.read_dict(DataManager.get_entry("audio", "sfx"), sfx_id)
	var player: AudioStreamPlayer = AudioStreamPlayer.new()
	player.bus = SFX_BUS
	player.max_polyphony = SFX_POLYPHONY
	player.volume_db = DataManager.read_float(data, "volume_db", 0.0)
	player.stream = _find_stream(DataManager.read_string(data, "path", ""))
	if player.stream == null:
		push_warning("AudioManager: efek suara '%s' belum ada, dilewati." % sfx_id)
	add_child(player)
	return player


## File pertama yang ada menurut urutan `EXTENSIONS`, atau `null`.
func _find_stream(base_path: String) -> AudioStream:
	for extension: String in EXTENSIONS:
		var path: String = "%s.%s" % [base_path, extension]
		if ResourceLoader.exists(path, "AudioStream"):
			return load(path)
	return null


func _has_stream(track_id: String) -> bool:
	return _find_stream(DataManager.read_optional_string(_get_track(track_id), "path")) != null


func _is_looping(track_id: String) -> bool:
	var track: Dictionary = _get_track(track_id)
	return not track.has("loops") or DataManager.read_bool(track, "loops", true)


func _get_setting(key: String) -> String:
	return DataManager.read_optional_string(DataManager.get_entry("audio", "settings"), key)


## Memuat lagu (berulang, kecuali `"loops": false`), atau `null` (hening) bila filenya belum ada.
func _load_stream(track_id: String) -> AudioStream:
	if track_id.is_empty():
		return null
	var base_path: String = DataManager.read_string(_get_track(track_id), "path", "")
	var stream: AudioStream = _find_stream(base_path)
	if stream != null:
		if _is_looping(track_id):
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


## Lagu pengganti pertama yang syaratnya terpenuhi, atau `track_id` sendiri.
func _get_variant(track_id: String) -> String:
	if track_id.is_empty() or not _get_track(track_id).has("variants"):
		return track_id
	for variant: Variant in DataManager.read_array(_get_track(track_id), "variants"):
		if variant is Dictionary and GameState.is_condition_met(
				DataManager.read_dict(variant, "condition")):
			return DataManager.read_string(variant, "track", track_id)
	return track_id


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
	var map_track: String = DataManager.read_optional_string(
		DataManager.get_entry("maps", map_id), "bgm")
	var track_id: String = _get_variant(map_track)
	play_bgm(track_id, _resume_seconds if track_id == _resume_track else 0.0)
	_map_track = map_track
	_resume_track = ""
	_scene_map_track = ""


func _on_event_bus_flag_changed(_flag_name: String, _value: bool) -> void:
	if _map_track.is_empty():
		return
	var map_track: String = _map_track
	play_bgm(_get_variant(map_track))
	_map_track = map_track


func _on_event_bus_battle_started(encounter_id: String) -> void:
	_play_battle_bgm(DataManager.get_encounter(encounter_id), "victory_bgm")


func _on_event_bus_battle_finished(is_victory: bool) -> void:
	if is_victory:
		play_victory(_victory_track)


func _on_event_bus_war_battle_started(war_battle_id: String) -> void:
	_play_battle_bgm(DataManager.get_entry("war_battles", war_battle_id), "war_victory_bgm")


func _on_event_bus_war_battle_won(_war_battle_id: String) -> void:
	play_victory(_victory_track)


## `bgm` dan `victory_bgm` di data pertarungannya boleh kosong; bawaannya `battle_bgm` dan
## `victory_key` di `audio.json`.
func _play_battle_bgm(battle: Dictionary, victory_key: String) -> void:
	var track_id: String = DataManager.read_optional_string(battle, "bgm")
	_victory_track = DataManager.read_optional_string(battle, "victory_bgm")
	if _victory_track.is_empty():
		_victory_track = _get_setting(victory_key)
	# War Battle yang diulang tidak menggantikan lagu peta yang akan dilanjutkan nanti.
	if track_id.is_empty() or track_id != current_track:
		_resume_track = current_track
		_resume_seconds = _active_player.get_playback_position()
	if track_id.is_empty():
		track_id = DataManager.read_string(
			DataManager.get_entry("audio", "settings"), "battle_bgm", "")
	play_bgm(track_id)


func _on_event_bus_chapter_ended(_chapter_number: int) -> void:
	stop_bgm()
