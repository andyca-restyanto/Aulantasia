shader_type spatial;
// Daratan World Map. Tinggi medan dibaca dari `height_map`, jenis tanahnya dari `ground_map`
// (R = jalan setapak, G = pasir, B = lantai hutan,
// A = jalan tersembunyi, makin kecil makin jelas). Batas antarjenis bergerigi per piksel.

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
/// Kedalaman lekuk permukaan yang tampak saat terkena cahaya.
uniform float relief_strength = 2.0;
uniform float rock_relief_strength = 3.0;

/// 1 = jalan tersembunyi di petak ini tampil (diatur FlagTrail.gd).
instance uniform float trail_visibility = 0.0;

varying vec3 world_position;
varying vec3 world_normal;

float height_at(vec2 ground_position) {
	return textureLod(height_map, (ground_position - map_origin) / map_size, 0.0).r * HEIGHT_RANGE - HEIGHT_ZERO;
}

// Kemiringan permukaan menurut terang gelap teksturnya: celah yang gelap dianggap lebih rendah.
// Normal map terpisah akan melewati batas 16 tekstur per material di versi Web.
vec2 get_slope(sampler2D surface, vec2 uv) {
	const vec3 LUMA = vec3(0.299, 0.587, 0.114);
	vec2 texel = 1.0 / vec2(textureSize(surface, 0));
	float center = dot(texture(surface, uv).rgb, LUMA);
	return vec2(
		dot(texture(surface, uv + vec2(texel.x, 0.0)).rgb, LUMA) - center,
		dot(texture(surface, uv + vec2(0.0, texel.y)).rgb, LUMA) - center);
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
	vec4 ground = texture(ground_map, (snapped - map_origin) / map_size);
	ground.r = max(ground.r, (1.0 - ground.a) * 1.18 * trail_visibility);
	vec3 kind = ground.rgb + noise * 0.35;
	vec2 uv = world_position.xz * texture_scale;

	// Arah dunia dari sumbu U dan V, untuk mengubah kemiringan tekstur menjadi normal.
	vec3 u_axis = vec3(1.0, 0.0, 0.0);
	vec3 v_axis = vec3(0.0, 0.0, 1.0);
	float strength = relief_strength;

	vec3 color = texture(grass_texture, uv).rgb;
	vec2 slope = get_slope(grass_texture, uv);
	if (kind.b > 0.5) {
		color = texture(forest_texture, uv).rgb * 1.15;
		slope = get_slope(forest_texture, uv);
	}
	if (kind.g > 0.5) {
		color = texture(sand_texture, uv).rgb;
		slope = get_slope(sand_texture, uv);
	}
	if (kind.r > 0.5) {
		color = texture(road_texture, uv).rgb * mix(0.74, 1.0, step(0.58, kind.r));
		slope = get_slope(road_texture, uv);
	}
	if (world_position.y + noise * 0.5 > rock_height) {
		// Tebing curam memakai proyeksi dari samping agar teksturnya tidak tertarik.
		vec3 side = abs(normalize(world_normal));
		vec2 cliff_uv = uv;
		if (side.y <= 0.75) {
			bool faces_x = side.x > side.z;
			cliff_uv = (faces_x ? world_position.zy : world_position.xy) * texture_scale;
			u_axis = faces_x ? vec3(0.0, 0.0, 1.0) : vec3(1.0, 0.0, 0.0);
			v_axis = vec3(0.0, 1.0, 0.0);
		}
		bool is_snowy = world_position.y + noise * 1.6 > snow_height && side.y > 0.3;
		color = is_snowy ? texture(snow_texture, cliff_uv).rgb : texture(rock_texture, cliff_uv).rgb;
		slope = is_snowy ? get_slope(snow_texture, cliff_uv) : get_slope(rock_texture, cliff_uv);
		strength = is_snowy ? relief_strength : rock_relief_strength;
		color *= mix(0.8, 1.12, clamp(world_position.y / 3.0, 0.0, 1.0));
	}
	ALBEDO = color;
	vec3 relief = normalize(normalize(world_normal) - (u_axis * slope.x + v_axis * slope.y) * strength);
	NORMAL = normalize((VIEW_MATRIX * vec4(relief, 0.0)).xyz);
	ROUGHNESS = 0.95;
	SPECULAR = 0.2;
}
