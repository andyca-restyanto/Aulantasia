shader_type spatial;
// Air bergaya piksel: dua lapis noise bergerak, dibulatkan ke beberapa tingkat warna.

uniform sampler2D noise_texture : repeat_enable, filter_nearest;
uniform vec3 deep_color : source_color = vec3(0.1, 0.22, 0.34);
uniform vec3 shallow_color : source_color = vec3(0.3, 0.52, 0.6);
uniform float flow_speed = 0.03;

varying vec3 world_position;

void vertex() {
	world_position = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	vec2 uv = floor(world_position.xz * 32.0) / 32.0 * 0.22;
	float a = texture(noise_texture, uv + vec2(TIME * flow_speed, 0.0)).r;
	float b = texture(noise_texture, uv * 1.7 - vec2(0.0, TIME * flow_speed * 0.7)).r;
	float level = floor(clamp((a + b) * 0.5, 0.0, 1.0) * 6.0) / 6.0;
	ALBEDO = mix(deep_color, shallow_color, smoothstep(0.3, 0.75, level));
	ROUGHNESS = 0.25;
	SPECULAR = 0.4;
}
