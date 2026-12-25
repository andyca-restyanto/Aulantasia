class_name FocusScroll
extends ScrollContainer
## Daftar tombol yang sorotannya selalu terlihat. `follow_focus` hanya menggulir daftar saat fokus
## berpindah; di sini sebaliknya juga berlaku: saat daftar digulir dengan roda mouse atau batang
## gulirnya, fokus pindah ke tombol terdekat yang masih terlihat utuh.

## Kelonggaran (piksel) saat memeriksa apakah tombol terlihat utuh.
const EDGE_TOLERANCE: float = 1.0

## Tombol yang terakhir difokuskan di daftar ini.
var _last_focused: Control
var _is_check_queued: bool = false


func _ready() -> void:
	get_viewport().gui_focus_changed.connect(_on_viewport_gui_focus_changed)
	get_v_scroll_bar().value_changed.connect(_on_v_scroll_bar_value_changed)


func _on_viewport_gui_focus_changed(control: Control) -> void:
	if is_ancestor_of(control):
		_last_focused = control


## Ditunda supaya guliran dari `follow_focus` selesai dulu; setelah itu tombolnya sudah terlihat.
func _on_v_scroll_bar_value_changed(_value: float) -> void:
	if _is_check_queued:
		return
	_is_check_queued = true
	_keep_focus_visible.call_deferred()


func _keep_focus_visible() -> void:
	_is_check_queued = false
	if not is_inside_tree() or not is_visible_in_tree():
		return
	if not is_instance_valid(_last_focused) or not is_ancestor_of(_last_focused):
		return
	# Fokus yang sedang di luar daftar (mis. tombol Beli) hanya ditarik kembali bila pemain
	# menggulir daftar ini dengan mouse.
	if not _last_focused.has_focus() and not get_global_rect().has_point(get_global_mouse_position()):
		return
	if _is_fully_visible(_last_focused):
		return
	var nearest: Control = _find_nearest_visible(_last_focused)
	if nearest != null:
		nearest.grab_focus()


func _is_fully_visible(control: Control) -> bool:
	var view: Rect2 = get_global_rect()
	var rect: Rect2 = control.get_global_rect()
	return (
		rect.position.y >= view.position.y - EDGE_TOLERANCE
		and rect.end.y <= view.end.y + EDGE_TOLERANCE)


func _find_nearest_visible(origin: Control) -> Control:
	var center: Vector2 = origin.get_global_rect().get_center()
	var nearest: Control = null
	var nearest_distance: float = INF
	for node: Node in find_children("*", "Control", true, false):
		var control: Control = node
		if control.focus_mode != Control.FOCUS_ALL or not control.is_visible_in_tree():
			continue
		if not _is_fully_visible(control):
			continue
		var distance: float = center.distance_squared_to(control.get_global_rect().get_center())
		if distance < nearest_distance:
			nearest = control
			nearest_distance = distance
	return nearest
