shader_type spatial;
// Lava bergaya piksel: kerak gelap yang bergerak pelan dengan retakan menyala. Parameter instance-nya sama
// dengan water.gdshader supaya kedua bahan bisa saling menggantikan.

const float TEXELS_PER_UNIT = 32.0;

uniform sampler2D noise_texture : repeat_enable, filter_nearest;
uniform vec3 crust_color : source_color = vec3(0.24, 0.07, 0.05);
uniform vec3 flow_color : source_color = vec3(0.86, 0.24, 0.05);
uniform vec3 hot_color : source_color = vec3(1.0, 0.72, 0.24);
uniform float flow_speed = 0.012;
uniform float glow = 1.1;

/// Setengah ukuran permukaan lava.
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
	vec2 uv = floor(world_position.xz * TEXELS_PER_UNIT) / TEXELS_PER_UNIT * 0.2;
	float a = texture(noise_texture, uv + vec2(TIME * flow_speed, 0.0)).r;
	float b = texture(noise_texture, uv * 1.9 - vec2(TIME * flow_speed * 0.6, TIME * flow_speed * 0.4)).r;
	// Retakan: tempat kedua lapis noise hampir sama tinggi.
	float crack = 1.0 - smoothstep(0.0, 0.16, abs(a - b));
	crack = floor(crack * 5.0) / 5.0;
	vec4 border = vec4(half_size + local_position, half_size - local_position).xzyw;
	vec4 shore = mix(vec4(100.0), border, shore_sides);
	float shore_distance = min(min(shore.x, shore.y), min(shore.z, shore.w));
	float cooled = step(shore_distance + a * 0.4, 0.34);
	vec3 color = mix(crust_color, flow_color, smoothstep(0.0, 0.5, crack));
	color = mix(color, hot_color, smoothstep(0.6, 1.0, crack));
	color = mix(color, crust_color, cooled * 0.8);
	ALBEDO = color * 0.5;
	EMISSION = color * glow * mix(0.35 + crack, 0.15, cooled);
	ROUGHNESS = 0.8;
}
