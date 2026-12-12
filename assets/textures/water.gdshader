shader_type spatial;
// Air bergaya piksel: dua lapis noise bergerak yang dibulatkan ke beberapa tingkat warna,
// kilau di puncak riak, dan buih di sisi yang menyentuh daratan.

const float TEXELS_PER_UNIT = 32.0;

uniform sampler2D noise_texture : repeat_enable, filter_nearest;
uniform vec3 deep_color : source_color = vec3(0.1, 0.22, 0.34);
uniform vec3 shallow_color : source_color = vec3(0.3, 0.52, 0.6);
uniform vec3 foam_color : source_color = vec3(0.78, 0.9, 0.92);
uniform float flow_speed = 0.03;
uniform float foam_width = 0.32;

/// Setengah ukuran permukaan air.
instance uniform vec2 half_size = vec2(1.0);
/// 1 = sisi berbatasan dengan daratan, urut: -x, +x, -z, +z.
instance uniform vec4 shore_sides = vec4(0.0);

varying vec3 world_position;
varying vec2 local_position;

void vertex() {
	world_position = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	local_position = VERTEX.xz;
}

void fragment() {
	vec2 uv = floor(world_position.xz * TEXELS_PER_UNIT) / TEXELS_PER_UNIT * 0.22;
	float a = texture(noise_texture, uv + vec2(TIME * flow_speed, 0.0)).r;
	float b = texture(noise_texture, uv * 1.7 - vec2(0.0, TIME * flow_speed * 0.7)).r;
	float ripple = clamp((a + b) * 0.5, 0.0, 1.0);
	float level = floor(ripple * 6.0) / 6.0;
	vec3 color = mix(deep_color, shallow_color, smoothstep(0.3, 0.75, level));

	vec4 border = vec4(half_size + local_position, half_size - local_position).xzyw;
	vec4 shore = mix(vec4(100.0), border, shore_sides);
	float shore_distance = min(min(shore.x, shore.y), min(shore.z, shore.w));
	float foam = step(shore_distance + a * 0.5, foam_width + sin(TIME * 1.2 + b * 6.0) * 0.05);
	float sparkle = step(0.66, ripple);
	ALBEDO = mix(color, foam_color, max(foam * 0.55, sparkle * 0.25));
	ROUGHNESS = mix(0.2, 0.7, foam);
	SPECULAR = 0.5;
}
