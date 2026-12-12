shader_type spatial;
// Petak tanah (jalan, alun-alun) di atas tanah dasar: pinggirnya bergerigi per piksel dan sedikit
// lebih gelap, sehingga menyatu dengan rumput di sekitarnya.

const float TEXELS_PER_UNIT = 64.0;

uniform sampler2D albedo_texture : source_color, repeat_enable, filter_nearest_mipmap;
uniform sampler2D normal_texture : hint_normal, repeat_enable, filter_nearest_mipmap;
uniform sampler2D edge_noise : repeat_enable, filter_nearest;
uniform float texture_scale = 0.25;
/// Lebar pinggir bergerigi (unit dunia).
uniform float edge_width = 0.28;

/// Setengah ukuran petak, agar jarak ke pinggir bisa dihitung.
instance uniform vec2 half_size = vec2(1.0);

varying vec3 world_position;
varying vec2 local_position;

void vertex() {
	world_position = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	local_position = VERTEX.xz;
}

void fragment() {
	vec2 snapped = floor(world_position.xz * TEXELS_PER_UNIT / 2.0) * 2.0 / TEXELS_PER_UNIT;
	vec2 border = half_size - abs(local_position);
	float bite = texture(edge_noise, snapped * 0.35).r * edge_width;
	float depth = min(border.x, border.y) - bite;
	if (depth < 0.0) {
		discard;
	}
	vec2 uv = world_position.xz * texture_scale;
	ALBEDO = texture(albedo_texture, uv).rgb * mix(0.72, 1.0, step(0.05, depth));
	NORMAL_MAP = texture(normal_texture, uv).rgb;
	ROUGHNESS = 0.95;
}
