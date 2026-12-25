shader_type spatial;
// Air bergaya piksel, senada dengan laut World Map (world_sea.gdshader): dangkal dan terang di tepi,
// biru tua di tengah, dengan jaring riak tipis yang bergerak, kilau kecil, dan buih di tepi daratan.

const float TEXELS_PER_UNIT = 32.0;

uniform sampler2D noise_texture : repeat_enable, filter_nearest;
/// Noise seluler: gelap di garis pertemuan selnya, yaitu jaring riaknya.
uniform sampler2D ripple_texture : repeat_enable, filter_nearest;
uniform vec3 deep_color : source_color = vec3(0.05, 0.24, 0.42);
uniform vec3 shallow_color : source_color = vec3(0.16, 0.5, 0.62);
uniform vec3 ripple_color : source_color = vec3(0.46, 0.8, 0.88);
uniform vec3 foam_color : source_color = vec3(0.86, 0.95, 0.97);
uniform float flow_speed = 0.03;
uniform float foam_width = 0.16;
/// Jarak dari tepi sampai airnya sedalam bagian tengah.
uniform float shallow_width = 1.6;
/// Cahaya sendiri, supaya airnya tetap biru di bawah matahari jingga atau obor.
uniform float glow = 0.1;

/// Setengah ukuran permukaan air.
instance uniform vec2 half_size = vec2(1.0);
/// 1 = sisi berbatasan dengan daratan, urut: -x, +x, -z, +z.
instance uniform vec4 shore_sides = vec4(0.0);
/// Jari-jari permukaan bundar (sumur); 0 = persegi menurut `half_size`.
instance uniform float round_radius = 0.0;

varying vec3 world_position;
varying vec2 local_position;

void vertex() {
	world_position = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	local_position = VERTEX.xz;
}

void fragment() {
	vec2 snapped = floor(world_position.xz * TEXELS_PER_UNIT) / TEXELS_PER_UNIT;
	vec2 drift = vec2(TIME * flow_speed, TIME * flow_speed * 0.3);
	float a = texture(noise_texture, snapped * 0.16 + drift * 0.6).r;
	float b = texture(noise_texture, snapped * 0.27 - drift.yx).r;

	vec4 border = vec4(half_size + local_position, half_size - local_position).xzyw;
	vec4 shore = mix(vec4(100.0), border, shore_sides);
	float shore_distance = min(min(shore.x, shore.y), min(shore.z, shore.w));
	if (round_radius > 0.0) {
		shore_distance = round_radius - length(local_position);
	}

	// Air sempit (parit) mendapat buih yang ikut menipis.
	shore_distance /= clamp(min(half_size.x, half_size.y), 0.2, 1.0);

	float depth = clamp(shore_distance / shallow_width, 0.0, 1.0) * 0.75 + (a - 0.5) * 0.7;
	depth = floor(clamp(depth, 0.0, 1.0) * 5.0) / 5.0;
	vec3 color = mix(shallow_color, deep_color, depth);

	// Riaknya melebar ke samping dan bergoyang mengikuti noise, jadi tidak tampak seperti ubin.
	vec2 wave_uv = snapped * vec2(0.2, 0.34) + drift + vec2(b, a) * 0.05;
	float cell = texture(ripple_texture, wave_uv).r;
	float line = step(cell, 0.13) * step(0.36, b);
	float soft_line = step(cell, 0.24);
	color = mix(color, ripple_color, max(line * 0.6, soft_line * 0.18));

	float swash = sin(TIME * 1.1 + b * 6.0) * 0.05;
	float foam = step(shore_distance + (a - 0.5) * 0.3, foam_width + swash);
	float sparkle = step(cell, 0.05) * step(0.62, a);
	ALBEDO = mix(color, foam_color, max(foam * 0.75, sparkle * 0.8));
	EMISSION = color * glow;
	ROUGHNESS = mix(0.25, 0.8, foam);
	SPECULAR = 0.35;
}
