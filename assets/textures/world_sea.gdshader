shader_type spatial;
// Laut World Map: riak bergaya piksel seperti water.gdshader, dengan air dangkal dan buih yang
// mengikuti garis pantai dari `height_map` (G = jarak ke pantai).

const float TEXELS_PER_UNIT = 32.0;
/// Pengodean `height_map`.G: -6 sampai 6 unit; negatif = di laut.
const float SHORE_RANGE = 12.0;
const float SHORE_ZERO = 6.0;

uniform sampler2D height_map : repeat_disable, filter_linear;
uniform sampler2D noise_texture : repeat_enable, filter_nearest;
uniform vec2 map_origin;
uniform vec2 map_size;
uniform vec3 deep_color : source_color = vec3(0.06, 0.2, 0.36);
uniform vec3 shallow_color : source_color = vec3(0.2, 0.5, 0.58);
uniform vec3 foam_color : source_color = vec3(0.82, 0.93, 0.94);
uniform float flow_speed = 0.02;
uniform float foam_width = 0.3;

varying vec3 world_position;

void vertex() {
	world_position = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	vec2 snapped = floor(world_position.xz * TEXELS_PER_UNIT) / TEXELS_PER_UNIT;
	vec2 uv = snapped * 0.22;
	float a = texture(noise_texture, uv + vec2(TIME * flow_speed, 0.0)).r;
	float b = texture(noise_texture, uv * 1.7 - vec2(0.0, TIME * flow_speed * 0.7)).r;
	float ripple = clamp((a + b) * 0.5, 0.0, 1.0);
	float shore_distance = SHORE_ZERO - texture(height_map, (snapped - map_origin) / map_size).g * SHORE_RANGE;

	float depth = floor(clamp(shore_distance / 4.0 + (a - 0.5) * 0.5, 0.0, 1.0) * 5.0) / 5.0;
	vec3 color = mix(shallow_color, deep_color, depth);
	color = mix(color, shallow_color, floor(smoothstep(0.45, 0.8, ripple) * 4.0) / 4.0 * 0.3);
	float edge = shore_distance + (a - 0.5) * 0.5;
	float swash = sin(TIME * 1.1 + b * 5.0) * 0.08;
	float foam = step(edge, foam_width + swash);
	// Garis ombak kedua yang putus-putus, agak jauh dari pantai.
	foam = max(foam, step(abs(edge - 0.95 - swash), 0.05) * step(0.5, b) * 0.6);
	ALBEDO = mix(color, foam_color, max(foam * 0.7, step(0.74, ripple) * 0.2));
	ROUGHNESS = mix(0.2, 0.7, foam);
	SPECULAR = 0.5;
}
