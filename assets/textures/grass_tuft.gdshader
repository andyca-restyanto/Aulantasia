shader_type spatial;
render_mode cull_disabled;
// Rumpun rumput dan bunga kecil yang bergoyang tertiup angin.

uniform sampler2D albedo_texture : source_color, filter_nearest;
uniform vec3 tint : source_color = vec3(1.0);
uniform float sway = 0.05;

void vertex() {
	vec3 origin = MODEL_MATRIX[3].xyz;
	// Hanya bagian atas yang bergerak.
	VERTEX.x += sin(TIME * 1.6 + origin.x * 0.7 + origin.z) * sway * (1.0 - UV.y);
	// Disinari seperti tanah di bawahnya, bukan seperti bidang tegak.
	NORMAL = vec3(0.0, 1.0, 0.0);
}

void fragment() {
	vec4 texel = texture(albedo_texture, UV);
	if (texel.a < 0.5) {
		discard;
	}
	ALBEDO = texel.rgb * tint;
	NORMAL = normalize((VIEW_MATRIX * vec4(0.0, 1.0, 0.0, 0.0)).xyz);
	ROUGHNESS = 1.0;
}
