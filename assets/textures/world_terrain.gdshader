shader_type spatial;
// Daratan World Map. Tinggi medan dibaca dari `height_map`, jenis tanahnya dari `ground_map`
// (R = jalan setapak, G = pasir, B = lantai hutan). Batas antarjenis bergerigi per piksel.

const float TEXELS_PER_UNIT = 32.0;
/// Pengodean `height_map`.R: 0 unit = nilai 25, tiap tingkat 0,04 unit.
const float HEIGHT_RANGE = 10.2;
const float HEIGHT_ZERO = 1.0;

uniform sampler2D height_map : repeat_disable, filter_linear;
uniform sampler2D ground_map : repeat_disable, filter_linear;
uniform sampler2D edge_noise : repeat_enable, filter_nearest;
uniform sampler2D grass_texture : source_color, repeat_enable, filter_nearest_mipmap;
uniform sampler2D forest_texture : source_color, repeat_enable, filter_nearest_mipmap;
uniform sampler2D road_texture : source_color, repeat_enable, filter_nearest_mipmap;
uniform sampler2D sand_texture : source_color, repeat_enable, filter_nearest_mipmap;
uniform sampler2D rock_texture : source_color, repeat_enable, filter_nearest_mipmap;
uniform sampler2D snow_texture : source_color, repeat_enable, filter_nearest_mipmap;
/// Sudut barat laut dan ukuran wilayah yang dicakup kedua peta (unit dunia).
uniform vec2 map_origin;
uniform vec2 map_size;
uniform float texture_scale = 0.25;
uniform float rock_height = 0.4;
uniform float snow_height = 2.0;

varying vec3 world_position;
varying vec3 world_normal;

float height_at(vec2 ground_position) {
	return textureLod(height_map, (ground_position - map_origin) / map_size, 0.0).r * HEIGHT_RANGE - HEIGHT_ZERO;
}

void vertex() {
	vec2 p = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xz;
	float height = height_at(p);
	VERTEX.y += height;
	float e = 0.4;
	world_normal = normalize(vec3(
		height_at(p - vec2(e, 0.0)) - height_at(p + vec2(e, 0.0)), 2.0 * e,
		height_at(p - vec2(0.0, e)) - height_at(p + vec2(0.0, e))));
	NORMAL = world_normal;
	world_position = vec3(p.x, height, p.y);
}

void fragment() {
	vec2 snapped = floor(world_position.xz * TEXELS_PER_UNIT) / TEXELS_PER_UNIT;
	float noise = texture(edge_noise, snapped * 0.35).r - 0.5;
	vec3 kind = texture(ground_map, (snapped - map_origin) / map_size).rgb + noise * 0.35;
	vec2 uv = world_position.xz * texture_scale;

	vec3 color = texture(grass_texture, uv).rgb;
	if (kind.b > 0.5) {
		color = texture(forest_texture, uv).rgb * 1.15;
	}
	if (kind.g > 0.5) {
		color = texture(sand_texture, uv).rgb;
	}
	if (kind.r > 0.5) {
		color = texture(road_texture, uv).rgb * mix(0.74, 1.0, step(0.58, kind.r));
	}
	if (world_position.y + noise * 0.5 > rock_height) {
		// Tebing curam memakai proyeksi dari samping agar teksturnya tidak tertarik.
		vec3 side = abs(normalize(world_normal));
		vec2 cliff_uv = side.y > 0.75 ? uv : (side.x > side.z ? world_position.zy : world_position.xy) * texture_scale;
		bool is_snowy = world_position.y + noise * 1.6 > snow_height && side.y > 0.3;
		color = is_snowy ? texture(snow_texture, cliff_uv).rgb : texture(rock_texture, cliff_uv).rgb;
		color *= mix(0.8, 1.12, clamp(world_position.y / 3.0, 0.0, 1.0));
	}
	ALBEDO = color;
	ROUGHNESS = 0.95;
	SPECULAR = 0.2;
}
