shader_type spatial;
render_mode unshaded, blend_mix, cull_disabled, depth_draw_never, shadows_disabled;
// Dinding kabut Sylvanveil: dua lapis noise yang mengalir berlawanan arah, memudar di semua tepi.

uniform sampler2D noise_texture : repeat_enable;
uniform vec3 fog_color : source_color = vec3(0.78, 0.9, 0.9);
uniform float strength = 0.75;
/// Kabut menipis bila kamera sudah sedekat ini (sumbu Z), yaitu saat pemain berada di baliknya.
uniform float fade_near = 10.2;
uniform float fade_far = 12.0;

void fragment() {
	float edge = smoothstep(0.0, 0.22, UV.x) * smoothstep(1.0, 0.78, UV.x)
			* smoothstep(0.0, 0.35, UV.y) * smoothstep(1.0, 0.9, UV.y);
	float offset = NODE_POSITION_WORLD.z * 0.31;
	float slow = texture(noise_texture, UV * vec2(0.9, 0.5) + vec2(TIME * 0.012 + offset, 0.0)).r;
	float fast = texture(noise_texture, UV * vec2(1.6, 0.9) - vec2(TIME * 0.02, offset)).r;
	float passed = smoothstep(fade_near, fade_far, CAMERA_POSITION_WORLD.z - NODE_POSITION_WORLD.z);
	ALBEDO = fog_color;
	ALPHA = edge * smoothstep(0.15, 0.85, (slow + fast) * 0.6) * strength * passed;
}
