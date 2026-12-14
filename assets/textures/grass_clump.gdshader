shader_type spatial;
render_mode cull_disabled;
// Rumpun rumput dan gandum untuk MultiMesh. Teksturnya berisi beberapa bentuk berjajar; tiap rumpun
// memakai salah satunya menurut nomornya, jadi tidak tampak kembar.

uniform sampler2D albedo_texture : source_color, filter_nearest;
uniform int variants = 4;
uniform float sway = 0.035;

void vertex() {
	vec3 origin = MODEL_MATRIX[3].xyz;
	// Hanya bagian atas yang bergerak.
	VERTEX.x += sin(TIME * 1.5 + origin.x * 0.7 + origin.z) * sway * (1.0 - UV.y);
	UV.x = (UV.x + float(INSTANCE_ID % variants)) / float(variants);
	// Disinari seperti tanah di bawahnya, bukan seperti bidang tegak.
	NORMAL = vec3(0.0, 1.0, 0.0);
}

void fragment() {
	vec4 texel = texture(albedo_texture, UV);
	if (texel.a < 0.5) {
		discard;
	}
	ALBEDO = texel.rgb;
	NORMAL = normalize((VIEW_MATRIX * vec4(0.0, 1.0, 0.0, 0.0)).xyz);
	ROUGHNESS = 1.0;
}
