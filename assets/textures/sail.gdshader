shader_type spatial;
render_mode cull_disabled;
// Kain layar: jahitan antar lembar kain dan riak kecil seperti tertiup angin.

uniform sampler2D cloth_texture : source_color, repeat_enable, filter_nearest_mipmap;
uniform vec3 tint : source_color = vec3(1.0);
uniform float panels = 5.0;
uniform float flutter = 0.05;
uniform float flutter_speed = 2.2;

void vertex() {
	// Tepi yang terikat di tiang (UV.x = 0) tidak ikut bergerak.
	VERTEX.z += sin(TIME * flutter_speed + UV.x * 5.0 + UV.y * 3.0) * flutter * UV.x;
}

void fragment() {
	vec3 cloth = texture(cloth_texture, UV * 1.5).rgb;
	float seam = step(0.96, fract(UV.x * panels + 0.02));
	float hem = step(UV.y, 0.015) + step(0.985, UV.y) + step(0.985, UV.x);
	ALBEDO = mix(vec3(0.94), cloth, 0.35) * tint * (1.0 - 0.22 * max(seam, min(hem, 1.0)));
	NORMAL = FRONT_FACING ? NORMAL : -NORMAL;
	BACKLIGHT = vec3(0.22, 0.2, 0.17);
	ROUGHNESS = 0.95;
	SPECULAR = 0.1;
}
