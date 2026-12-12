class_name BattleEffect
extends Node3D
## Efek visual sekali putar (tebasan, aura, ledakan, pemulihan): memutar animasi `play` lalu
## menghapus dirinya sendiri.

const ANIMATION_NAME: StringName = &"play"

@onready var _animation_player: AnimationPlayer = %AnimationPlayer


## Membuat efek di `world_position` dengan sprite, partikel, dan cahaya berwarna `color`.
static func spawn(
		scene: PackedScene, parent: Node, world_position: Vector3, color: Color,
		is_flipped: bool = false) -> BattleEffect:
	var effect: BattleEffect = scene.instantiate()
	parent.add_child(effect)
	effect.global_position = world_position
	effect._tint(color, is_flipped)
	return effect


## Warna dari `battle_effects.json`; putih bila kuncinya tidak ada (mis. rune tanpa elemen).
static func get_color(section: String, key: String) -> Color:
	var colors: Dictionary = DataManager.get_entry("battle_effects", section)
	return DataManager.read_color(colors, key, Color.WHITE) if colors.has(key) else Color.WHITE


func _ready() -> void:
	_animation_player.animation_finished.connect(_on_animation_player_animation_finished)
	_animation_player.play(ANIMATION_NAME)


func _tint(color: Color, is_flipped: bool) -> void:
	for child: Node in get_children():
		if child is Sprite3D:
			var sprite: Sprite3D = child
			# Transparansi milik animasi.
			sprite.modulate = Color(color, sprite.modulate.a)
			sprite.flip_h = is_flipped
		elif child is CPUParticles3D:
			var particles: CPUParticles3D = child
			particles.color = color
		elif child is OmniLight3D:
			var light: OmniLight3D = child
			light.light_color = color


func _on_animation_player_animation_finished(_animation_name: StringName) -> void:
	queue_free()
