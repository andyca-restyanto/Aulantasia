extends Node
## Pengaturan tombol: memuat `CONFIG_PATH` saat game dibuka, menerapkannya ke InputMap, dan
## menyimpan setiap perubahan. Tampilannya ada di ControlSettingsUI.
##
## Daftar aksi dan nama tombolnya dari `data/json/controls.json`; tombol bawaannya dari Input Map
## di `project.godot`. Satu input ditulis sebagai token: `key:<kode fisik>`, `button:<indeks>`,
## atau `axis:<sumbu>:<-1|1>`.

const CONFIG_PATH: String = "user://controls.cfg"
const KEYBOARD: String = "keyboard"
const GAMEPAD: String = "gamepad"
const DEVICES: Array[String] = [KEYBOARD, GAMEPAD]
## Seberapa jauh stick atau trigger ditekan sampai dianggap dipilih.
const AXIS_THRESHOLD: float = 0.6
## Cocok dengan perangkat mana pun.
const ALL_DEVICES: int = -1

## Kunci dari `_get_slot_key()` -> token yang terpasang. Tidak pernah kosong.
var _bindings: Dictionary[String, PackedStringArray] = {}
var _defaults: Dictionary[String, PackedStringArray] = {}
## Aksi menu bawaan Godot (`ui_*`) -> event aslinya.
var _menu_events: Dictionary[String, Array] = {}


func _ready() -> void:
	for action_id: String in get_action_ids():
		for device: String in DEVICES:
			_defaults[_get_slot_key(action_id, device)] = _read_tokens(action_id, device)
		var menu_action: String = _get_menu_action(action_id)
		if not menu_action.is_empty():
			_menu_events[menu_action] = InputMap.action_get_events(menu_action)
	load_settings()


## Semua aksi yang bisa diatur, sesuai urutan di `controls.json`.
func get_action_ids() -> Array[String]:
	var ids: Array[String] = []
	for action_id: String in DataManager.get_entry("controls", "actions"):
		if InputMap.has_action(action_id):
			ids.append(action_id)
		else:
			push_warning("ControlSettings: aksi '%s' tidak ada di Input Map." % action_id)
	return ids


func get_action_label(action_id: String) -> String:
	return DataManager.read_string(_get_action(action_id), "label", action_id)


func get_tokens(action_id: String, device: String) -> PackedStringArray:
	return _bindings[_get_slot_key(action_id, device)]


## Nama tombol keyboard utama sebuah aksi, untuk petunjuk seperti "[E] Bicara".
func get_key_name(action_id: String) -> String:
	return get_input_name(get_tokens(action_id, KEYBOARD)[0])


func get_input_name(token: String) -> String:
	var inputs: Dictionary = DataManager.get_entry("controls", "inputs")
	if inputs.has(token):
		return DataManager.read_string(DataManager.read_dict(inputs, token), "name", token)
	var code: int = token.get_slice(":", 1).to_int()
	if token.begins_with("key:"):
		return _get_key_label(code)
	var text_key: String = "unknown_axis" if token.begins_with("axis:") else "unknown_button"
	return DataManager.read_string(
		DataManager.get_entry("menu_text", "controls"), text_key, token).format({"index": code})


## Lencana (lihat InputBadge) untuk sebuah input; `[]` bila cukup ditulis namanya.
func get_input_badges(token: String) -> Array:
	var inputs: Dictionary = DataManager.get_entry("controls", "inputs")
	var input: Dictionary = DataManager.read_dict(inputs, token) if inputs.has(token) else {}
	return DataManager.read_array(input, "badges") if input.has("badges") else []


## Token input yang baru ditekan di `device`; `""` bila event ini bukan penekanan di perangkat itu.
func get_pressed_token(event: InputEvent, device: String) -> String:
	if _get_device(event) != device or event.is_echo():
		return ""
	var motion: InputEventJoypadMotion = event as InputEventJoypadMotion
	var is_pressed: bool = (
		event.is_pressed() if motion == null else absf(motion.axis_value) >= AXIS_THRESHOLD)
	return _get_token(event) if is_pressed else ""


## Memasang `token` sebagai satu-satunya input aksi ini di `device`, lalu menyimpan.
## Bila input itu milik aksi lain, aksi tersebut kehilangan input itu; kalau jadi kosong, ia
## mendapat input lama slot ini. Mengembalikan ID aksi yang terkena, atau `""`.
func rebind(action_id: String, device: String, token: String) -> String:
	var slot_key: String = _get_slot_key(action_id, device)
	var old_tokens: PackedStringArray = _bindings[slot_key]
	var affected_id: String = ""
	for other_id: String in get_action_ids():
		var other_key: String = _get_slot_key(other_id, device)
		if other_id == action_id or not _bindings[other_key].has(token):
			continue
		affected_id = other_id
		var remaining: PackedStringArray = _bindings[other_key].duplicate()
		remaining.remove_at(remaining.find(token))
		_bindings[other_key] = old_tokens if remaining.is_empty() else remaining
	_bindings[slot_key] = PackedStringArray([token])
	_apply()
	_save()
	return affected_id


func reset_to_default() -> void:
	_bindings = _defaults.duplicate()
	_apply()
	_save()


## Slot yang tidak ada atau rusak di file memakai tombol bawaan.
func load_settings() -> void:
	_bindings = _defaults.duplicate()
	var config: ConfigFile = ConfigFile.new()
	if FileAccess.file_exists(CONFIG_PATH):
		var error: Error = config.load(CONFIG_PATH)
		if error != OK:
			push_warning("ControlSettings: %s tidak bisa dibaca (%s), memakai tombol bawaan." % [
				CONFIG_PATH, error_string(error)])
	for action_id: String in get_action_ids():
		for device: String in DEVICES:
			if not config.has_section_key(device, action_id):
				continue
			var saved: Variant = config.get_value(device, action_id)
			if _are_tokens_valid(saved, device):
				_bindings[_get_slot_key(action_id, device)] = saved
			else:
				push_warning("ControlSettings: tombol '%s' (%s) tidak valid, memakai bawaan." % [
					action_id, device])
	_apply()


## Hanya slot yang berbeda dari bawaan yang ditulis.
func _save() -> void:
	var config: ConfigFile = ConfigFile.new()
	for action_id: String in get_action_ids():
		for device: String in DEVICES:
			var slot_key: String = _get_slot_key(action_id, device)
			if _bindings[slot_key] != _defaults[slot_key]:
				config.set_value(device, action_id, _bindings[slot_key])
	var error: Error = config.save(CONFIG_PATH)
	if error != OK:
		push_error("ControlSettings: gagal menyimpan %s (%s)." % [CONFIG_PATH, error_string(error)])


func _apply() -> void:
	for action_id: String in get_action_ids():
		var events: Array[InputEvent] = []
		for device: String in DEVICES:
			for token: String in get_tokens(action_id, device):
				events.append(_create_event(token))
		_set_events(action_id, events)

		var menu_action: String = _get_menu_action(action_id)
		if menu_action.is_empty():
			continue
		# Tombol menu bawaan (panah, Enter, Esc) tetap berfungsi selama tidak dipakai aksi lain,
		# agar menu pengaturan selalu bisa dibuka untuk memperbaiki tombol.
		for event: InputEvent in _menu_events[menu_action]:
			if not _is_used_by_other(_get_token(event), action_id):
				events.append(event)
		_set_events(menu_action, events)
	EventBus.controls_changed.emit()


func _set_events(action: String, events: Array[InputEvent]) -> void:
	InputMap.action_erase_events(action)
	for event: InputEvent in events:
		InputMap.action_add_event(action, event)


func _is_used_by_other(token: String, action_id: String) -> bool:
	for other_id: String in get_action_ids():
		if other_id == action_id:
			continue
		for device: String in DEVICES:
			if get_tokens(other_id, device).has(token):
				return true
	return false


# --- Token ---

func _read_tokens(action_id: String, device: String) -> PackedStringArray:
	var tokens: PackedStringArray = []
	for event: InputEvent in InputMap.action_get_events(action_id):
		if _get_device(event) == device:
			tokens.append(_get_token(event))
	if tokens.is_empty():
		push_error("ControlSettings: aksi '%s' tidak punya input %s bawaan." % [action_id, device])
	return tokens


func _get_device(event: InputEvent) -> String:
	if event is InputEventKey:
		return KEYBOARD
	if event is InputEventJoypadButton or event is InputEventJoypadMotion:
		return GAMEPAD
	return ""


func _get_token(event: InputEvent) -> String:
	if event is InputEventKey:
		var key: InputEventKey = event
		var code: Key = key.physical_keycode if key.physical_keycode != KEY_NONE else key.keycode
		return "" if code == KEY_NONE or code == KEY_UNKNOWN else "key:%d" % code
	if event is InputEventJoypadButton:
		return "button:%d" % (event as InputEventJoypadButton).button_index
	if event is InputEventJoypadMotion:
		var motion: InputEventJoypadMotion = event
		return "axis:%d:%d" % [motion.axis, 1 if motion.axis_value > 0.0 else -1]
	return ""


func _create_event(token: String) -> InputEvent:
	var parts: PackedStringArray = token.split(":")
	var code: int = parts[1].to_int()
	var event: InputEvent
	match parts[0]:
		"key":
			var key: InputEventKey = InputEventKey.new()
			key.physical_keycode = code as Key
			event = key
		"button":
			var button: InputEventJoypadButton = InputEventJoypadButton.new()
			button.button_index = code as JoyButton
			event = button
		_:
			var motion: InputEventJoypadMotion = InputEventJoypadMotion.new()
			motion.axis = code as JoyAxis
			motion.axis_value = parts[2].to_float()
			event = motion
	event.device = ALL_DEVICES
	return event


func _are_tokens_valid(value: Variant, device: String) -> bool:
	if not value is PackedStringArray:
		return false
	var tokens: PackedStringArray = value
	var pattern: RegEx = RegEx.create_from_string(
		"^key:[1-9]\\d*$" if device == KEYBOARD else "^(button:\\d{1,2}|axis:\\d:-?1)$")
	for token: String in tokens:
		if pattern.search(token) == null:
			return false
	return not tokens.is_empty()


## Huruf sesuai tata letak keyboard pemain (mis. AZERTY). Browser tidak memberi tahu tata letaknya,
## jadi di Web dipakai huruf QWERTY.
func _get_key_label(physical_keycode: int) -> String:
	if OS.has_feature("web"):
		return OS.get_keycode_string(physical_keycode as Key)
	var label: Key = DisplayServer.keyboard_get_label_from_physical(physical_keycode as Key)
	return OS.get_keycode_string(label if label != KEY_NONE else physical_keycode as Key)


func _get_slot_key(action_id: String, device: String) -> String:
	return "%s/%s" % [device, action_id]


func _get_action(action_id: String) -> Dictionary:
	return DataManager.read_dict(DataManager.get_entry("controls", "actions"), action_id)


func _get_menu_action(action_id: String) -> String:
	return DataManager.read_optional_string(_get_action(action_id), "menu_action")
