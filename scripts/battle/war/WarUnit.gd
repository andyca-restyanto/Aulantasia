class_name WarUnit
extends Node3D
## Satu pasukan di War Battle: pemimpin dan beberapa prajurit di satu petak, dengan bar jumlah
## pasukan. Datanya dari `units` dan `classes` di `war_rules.json`.

enum Team { ALLY, ENEMY }

const SPRITE_SCALE: float = 1.5
const SOLDIER_SCALE: float = 1.0
## Letak prajurit di belakang pemimpinnya.
const SOLDIER_SPOTS: Array[Vector3] = [
	Vector3(-0.42, 0.0, -0.22), Vector3(0.42, 0.0, -0.22), Vector3(0.0, 0.0, -0.46)]
const BAR_WIDTH: float = 1.1
const STEP_SECONDS: float = 0.14
const LUNGE_SECONDS: float = 0.13
const DONE_TINT: Color = Color(0.5, 0.5, 0.56)
const HIT_TINT: Color = Color(1.0, 0.45, 0.4)
const TEAM_COLORS: Dictionary[Team, Color] = {
	Team.ALLY: Color(0.35, 0.72, 1.0), Team.ENEMY: Color(1.0, 0.36, 0.3)}

var unit_key: String = ""
var side: Team = Team.ALLY
var display_name: String = ""
var class_key: String = ""
var cell: Vector2i = Vector2i.ZERO
var troops: int = 0
var max_troops: int = 1
var attack: float = 0.0
var defense: float = 0.0
var move: int = 0
var attack_range: Vector2i = Vector2i.ONE
var skill_key: String = ""
var skill_uses: int = 0
## Pertempuran kalah bila pasukan ini habis.
var is_commander: bool = false
## Mengincar mulut lorong lebih dulu daripada bertarung.
var is_rushing: bool = false
var is_guarding: bool = false
## Pilihan menu Atur Unit yang dipasang (`setup.options` di `war_rules.json`); `none` = tanpa tambahan.
var setup_key: String = "none"
## Tambahan kekuatan skill dari Rune Khusus (0,2 = 20% lebih kuat).
var skill_power_bonus: float = 0.0
var has_acted: bool = false:
	set(value):
		has_acted = value
		_refresh_tint()

var _style: WeaponStyle
var _facing: CharacterSprite3D.Facing = CharacterSprite3D.Facing.UP
var _tint_tween: Tween

@onready var _leader: CharacterSprite3D = %Leader
@onready var _soldiers: Node3D = %Soldiers
@onready var _bar_fill: MeshInstance3D = %BarFill
@onready var _troops_label: Label3D = %TroopsLabel
@onready var _ring: MeshInstance3D = %Ring


## Memasang pilihan Atur Unit sebelum pertempuran. Pilihan yang tidak dikenal atau tidak cocok
## (Rune Khusus tanpa skill) diabaikan.
func apply_setup(option_key: String) -> void:
	if option_key == setup_key or not WarRules.can_use_setup(option_key, skill_key):
		return
	_remove_setup()
	var option: Dictionary = WarRules.get_setup_option(option_key)
	setup_key = option_key
	attack += DataManager.read_float(option, "attack_bonus", 0.0) if option.has("attack_bonus") else 0.0
	defense += DataManager.read_float(option, "defense_bonus", 0.0) if option.has("defense_bonus") else 0.0
	if option.has("extra_skill_uses"):
		skill_uses += DataManager.read_int(option, "extra_skill_uses", 0)
	if option.has("skill_power_bonus"):
		skill_power_bonus = DataManager.read_float(option, "skill_power_bonus", 0.0)


func _remove_setup() -> void:
	var option: Dictionary = WarRules.get_setup_option(setup_key)
	if option.has("attack_bonus"):
		attack -= DataManager.read_float(option, "attack_bonus", 0.0)
	if option.has("defense_bonus"):
		defense -= DataManager.read_float(option, "defense_bonus", 0.0)
	if option.has("extra_skill_uses"):
		skill_uses = maxi(0, skill_uses - DataManager.read_int(option, "extra_skill_uses", 0))
	skill_power_bonus = 0.0
	setup_key = "none"


## Panggil setelah node masuk scene tree.
func setup(new_unit_key: String, new_side: Team, new_cell: Vector2i) -> void:
	unit_key = new_unit_key
	side = new_side
	cell = new_cell
	var data: Dictionary = WarRules.get_unit_data(unit_key)
	display_name = DataManager.read_string(data, "name", unit_key)
	class_key = DataManager.read_string(data, "class", "infantry")
	var class_data: Dictionary = WarRules.get_class_data(class_key)
	max_troops = maxi(1, DataManager.read_int(class_data, "troops", 100))
	troops = max_troops
	attack = DataManager.read_float(data, "attack", 10.0)
	defense = DataManager.read_float(data, "defense", 10.0)
	move = DataManager.read_int(data if data.has("move") else class_data, "move", 3)
	attack_range = WarRules.read_range(class_data)
	is_commander = data.has("is_commander") and DataManager.read_bool(data, "is_commander", false)
	is_rushing = DataManager.read_optional_string(data, "ai") == "rush"
	skill_key = DataManager.read_optional_string(data, "skill")
	if not skill_key.is_empty():
		skill_uses = DataManager.read_int(WarRules.get_skill(skill_key), "uses", 1)
	_style = WeaponStyle.load_for(data)

	_leader.display_scale = SPRITE_SCALE
	_leader.setup(DataManager.get_actor(DataManager.read_string(data, "actor_id", "")))
	var soldier: Dictionary = DataManager.get_actor(DataManager.read_string(data, "soldier_id", ""))
	for spot: Vector3 in SOLDIER_SPOTS:
		var sprite: CharacterSprite3D = CharacterSprite3D.new()
		sprite.display_scale = SOLDIER_SCALE
		sprite.position = spot
		_soldiers.add_child(sprite)
		sprite.setup(soldier)
	_tint_material(_bar_fill, TEAM_COLORS[side])
	_tint_material(_ring, Color(TEAM_COLORS[side], 0.5))
	face(Vector2i.UP if side == Team.ALLY else Vector2i.DOWN)
	_refresh_troops()


func is_alive() -> bool:
	return troops > 0


func get_icon() -> Texture2D:
	var atlas: AtlasTexture = AtlasTexture.new()
	atlas.atlas = _leader.texture
	atlas.region = Rect2(
		0, 0, _leader.texture.get_width() / float(_leader.hframes),
		_leader.texture.get_height() / float(_leader.vframes))
	return atlas


func face(direction: Vector2i) -> void:
	if direction == Vector2i.ZERO:
		return
	_facing = CharacterSprite3D.get_facing(Vector2(direction))
	for sprite: CharacterSprite3D in _get_sprites():
		sprite.show_idle(_facing)


## Berjalan melewati titik-titik dunia `path`.
func walk(path: Array[Vector3]) -> void:
	for point: Vector3 in path:
		var step: Vector3 = point - position
		_facing = CharacterSprite3D.get_facing(Vector2(step.x, step.z))
		var start: Vector3 = position
		var elapsed: float = 0.0
		while elapsed < STEP_SECONDS:
			await get_tree().process_frame
			var delta: float = get_process_delta_time()
			elapsed += delta
			position = start.lerp(point, minf(1.0, elapsed / STEP_SECONDS))
			for sprite: CharacterSprite3D in _get_sprites():
				sprite.advance_walk(_facing, delta, true)
	face_current()


func face_current() -> void:
	for sprite: CharacterSprite3D in _get_sprites():
		sprite.show_idle(_facing)


## Menerjang atau menembak ke `target`; selesai tepat saat serangannya mengenai.
func strike(target: WarUnit, projectile_scene: PackedScene, slash_scene: PackedScene) -> void:
	var offset: Vector3 = target.position - position
	face(target.cell - cell)
	if _style.is_projectile and WarRules.get_distance(cell, target.cell) > 1:
		var lift: Vector3 = Vector3.UP * 0.7
		var seconds: float = WeaponProjectile.launch(
			projectile_scene, get_parent(), global_position + lift,
			target.global_position + lift, _style)
		await get_tree().create_timer(seconds, false).timeout
		return
	var home: Vector3 = position
	var tween: Tween = create_tween()
	tween.tween_property(self, "position", home + offset * 0.45, LUNGE_SECONDS).set_ease(
		Tween.EASE_OUT)
	tween.tween_callback(
		func() -> void:
			BattleEffect.spawn(
				slash_scene, get_parent(), target.global_position + Vector3.UP * 0.7,
				_style.color, offset.x < 0.0))
	tween.tween_property(self, "position", home, LUNGE_SECONDS * 1.6)
	await get_tree().create_timer(LUNGE_SECONDS, false).timeout


## Mengubah jumlah pasukan; nilai negatif = berkurang.
func change_troops(amount: int) -> void:
	troops = clampi(troops + amount, 0, max_troops)
	_refresh_troops()
	if amount < 0:
		if _tint_tween != null:
			_tint_tween.kill()
		_set_tint(HIT_TINT)
		_tint_tween = create_tween()
		_tint_tween.tween_interval(0.16)
		_tint_tween.tween_callback(_refresh_tint)


func play_defeat() -> void:
	var tween: Tween = create_tween().set_parallel()
	tween.tween_property(self, "scale", Vector3(1.0, 0.05, 1.0), 0.35)
	tween.tween_property(self, "position:y", -0.05, 0.35)
	await tween.finished
	queue_free()


func _get_sprites() -> Array[CharacterSprite3D]:
	var sprites: Array[CharacterSprite3D] = [_leader]
	for child: Node in _soldiers.get_children():
		sprites.append(child as CharacterSprite3D)
	return sprites


## Prajurit yang tampil berkurang mengikuti sisa pasukan.
func _refresh_troops() -> void:
	var ratio: float = troops / float(max_troops)
	_bar_fill.scale.x = maxf(0.001, ratio)
	_bar_fill.position.x = -BAR_WIDTH * 0.5 * (1.0 - ratio)
	_troops_label.text = str(troops)
	var shown: int = ceili(ratio * SOLDIER_SPOTS.size())
	for index: int in _soldiers.get_child_count():
		(_soldiers.get_child(index) as CharacterSprite3D).visible = index < shown


func _refresh_tint() -> void:
	if is_node_ready():
		_set_tint(DONE_TINT if has_acted else Color.WHITE)


func _set_tint(color: Color) -> void:
	for sprite: CharacterSprite3D in _get_sprites():
		sprite.modulate = color


func _tint_material(mesh: MeshInstance3D, color: Color) -> void:
	var material: StandardMaterial3D = mesh.material_override.duplicate()
	material.albedo_color = color
	mesh.material_override = material
