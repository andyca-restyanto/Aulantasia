shader_type spatial;
render_mode unshaded, blend_add, cull_disabled, depth_draw_never, fog_disabled;
// Berkas cahaya yang menembus kanopi: memudar di tepi dan di ujung bawah, dengan garis-garis halus
// yang bergerak pelan seperti celah daun.

uniform sampler2D noise_texture : repeat_enable;
uniform vec3 light_color : source_color = vec3(0.85, 0.92, 0.85);
uniform float strength = 0.35;

void fragment() {
	float edge = smoothstep(0.0, 0.45, UV.x) * smoothstep(1.0, 0.55, UV.x);
	float length_fade = smoothstep(0.0, 0.25, UV.y) * smoothstep(1.0, 0.45, UV.y);
	float offset = NODE_POSITION_WORLD.x * 0.37 + NODE_POSITION_WORLD.z * 0.11;
	float streak = texture(noise_texture, vec2(UV.x * 0.35 + offset + TIME * 0.006, 0.5)).r;
	float breathe = 0.85 + 0.15 * sin(TIME * 0.5 + offset * 9.0);
	ALBEDO = light_color * edge * length_fade * smoothstep(0.3, 0.75, streak) * strength * breathe;
}
