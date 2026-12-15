shader_type spatial;
render_mode cull_disabled;
// Material sprite karakter: menghadap kamera (sumbu Y), alpha dipotong, terkena cahaya dan bayangan
// seperti material bawaan Sprite3D. Bedanya, tepi siluet dianggap melengkung ke belakang, jadi sisi
// yang menghadap matahari atau lampu menyala (cahaya tepi) dan sisi seberangnya meredup.

uniform sampler2D albedo_texture : source_color, repeat_disable, filter_nearest;
/// Opsional; kosong = permukaan datar.
uniform sampler2D normal_texture : hint_normal, repeat_disable, filter_nearest;
uniform float normal_strength = 1.0;
/// Seberapa melengkung tepi siluetnya, dan lebarnya dalam piksel sprite.
uniform float edge_roundness = 0.85;
uniform float edge_width = 3.0;
/// Terangnya garis cahaya di tepi yang menghadap lampu.
uniform float rim_strength = 1.2;
/// Permukaan sedikit menengadah, supaya matahari dari samping tidak membuat badannya gelap.
uniform float upward_tilt = 0.12;
/// `flip_h` hanya membalik UV, jadi arah mendatar normalnya ikut dibalik di sini.
uniform bool is_mirrored = false;

/// Arah keluar siluet di ruang kamera; panjangnya 0 di tengah badan sampai 1 di tepi.
varying vec3 rim_direction;

void vertex() {
	// Warna `modulate` sprite dikirim sebagai sRGB.
	if (!OUTPUT_IS_SRGB) {
		COLOR.rgb = mix(
			pow((COLOR.rgb + vec3(0.055)) / 1.055, vec3(2.4)),
			COLOR.rgb / 12.92, lessThan(COLOR.rgb, vec3(0.04045)));
	}
	vec3 up = vec3(0.0, 1.0, 0.0);
	mat4 facing = mat4(
		vec4(normalize(cross(up, MAIN_CAM_INV_VIEW_MATRIX[2].xyz)), 0.0),
		vec4(up, 0.0),
		vec4(normalize(cross(MAIN_CAM_INV_VIEW_MATRIX[0].xyz, up)), 0.0),
		MODEL_MATRIX[3]);
	mat4 size = mat4(
		vec4(length(MODEL_MATRIX[0].xyz), 0.0, 0.0, 0.0),
		vec4(0.0, length(MODEL_MATRIX[1].xyz), 0.0, 0.0),
		vec4(0.0, 0.0, length(MODEL_MATRIX[2].xyz), 0.0),
		vec4(0.0, 0.0, 0.0, 1.0));
	MODELVIEW_MATRIX = VIEW_MATRIX * facing * size;
	MODELVIEW_NORMAL_MATRIX = mat3(VIEW_MATRIX * facing);
}

// Arah keluar siluet di ruang UV; nol di tengah badan. Sampel yang lebih jauh berpengaruh lebih
// kecil, sehingga lengkungnya memudar ke dalam.
vec2 get_edge(vec2 uv) {
	vec2 texel = 1.0 / vec2(textureSize(albedo_texture, 0));
	vec2 edge = vec2(0.0);
	for (int index = 0; index < 8; index++) {
		float angle = float(index) * TAU / 8.0;
		vec2 direction = vec2(cos(angle), sin(angle));
		float near = textureLod(albedo_texture, uv + direction * texel, 0.0).a;
		float far = textureLod(albedo_texture, uv + direction * texel * edge_width, 0.0).a;
		edge += direction * (step(near, 0.5) * 0.6 + step(far, 0.5) * 0.4);
	}
	return edge / 2.4;
}

void fragment() {
	vec4 texel = texture(albedo_texture, UV) * COLOR;
	ALBEDO = texel.rgb;
	ALPHA = texel.a;
	ALPHA_SCISSOR_THRESHOLD = 0.5;
	vec2 outline = get_edge(UV);
	vec2 edge = outline * edge_roundness;
	// V tekstur ke bawah, sedangkan normal map ke atas.
	vec2 slope = (texture(normal_texture, UV).rg * 2.0 - 1.0) * normal_strength + vec2(edge.x, -edge.y);
	if (is_mirrored) {
		slope.x = -slope.x;
	}
	slope.y += upward_tilt;
	rim_direction = TANGENT * (is_mirrored ? -outline.x : outline.x) - BINORMAL * outline.y;
	NORMAL = normalize(TANGENT * slope.x + BINORMAL * slope.y + NORMAL);
	ROUGHNESS = 1.0;
}

void light() {
	vec3 incoming = LIGHT_COLOR * ATTENUATION / PI;
	// Burley, sama seperti material bawaan.
	float facing_light = clamp(dot(NORMAL, LIGHT), 0.0, 1.0);
	float facing_view = clamp(abs(dot(NORMAL, VIEW)), 0.0, 1.0);
	float halfway = clamp(dot(LIGHT, normalize(VIEW + LIGHT)), 0.0, 1.0);
	float grazing = 2.0 * halfway * halfway * ROUGHNESS - 0.5;
	float diffuse = (1.0 + grazing * pow(1.0 - facing_view, 5.0))
		* (1.0 + grazing * pow(1.0 - facing_light, 5.0)) * facing_light;
	DIFFUSE_LIGHT += incoming * diffuse;
	// Cahaya tepi tidak dikalikan warna sprite, supaya garis luarnya yang gelap ikut menyala.
	float rim = clamp(dot(rim_direction, LIGHT), 0.0, 1.0);
	SPECULAR_LIGHT += incoming * rim * rim_strength * mix(vec3(0.25), ALBEDO, 0.5);
}
