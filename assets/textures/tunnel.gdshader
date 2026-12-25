shader_type spatial;
render_mode cull_front;
// Bagian dalam terowongan: sisi dalam sebuah kotak, makin gelap ke belakang sampai hitam.

uniform sampler2D rock_texture : source_color, repeat_enable, filter_nearest_mipmap;
/// Setengah kedalaman kotaknya (sumbu Z).
uniform float half_depth = 1.6;
/// Terang di mulutnya.
uniform float mouth_light = 1.3;

varying vec3 local_position;
varying vec3 local_normal;
varying vec3 world_position;

void vertex() {
	local_position = VERTEX;
	local_normal = NORMAL;
	world_position = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	vec3 side = abs(local_normal);
	vec2 uv = side.y > 0.5 ? world_position.xz : (side.x > 0.5 ? world_position.zy : world_position.xy);
	// 0 di mulut, 1 di ujung belakang; bertingkat supaya senada dengan gaya pikselnya.
	float depth = (half_depth - local_position.z) / (2.0 * half_depth);
	float light = floor((1.0 - smoothstep(0.0, 0.85, depth)) * 8.0) / 8.0;
	ALBEDO = texture(rock_texture, uv * 0.25).rgb * light * mouth_light;
	// Sisi dalamnya menghadap berlawanan dengan normal kotak.
	NORMAL = -NORMAL;
	// Sedikit cahaya sendiri, supaya lantai mulutnya tetap terbaca di dungeon yang gelap.
	EMISSION = ALBEDO * 0.12;
	ROUGHNESS = 1.0;
	SPECULAR = 0.0;
}
