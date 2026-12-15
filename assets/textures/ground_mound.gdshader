shader_type spatial;
// Gundukan tanah rendah. Teksturnya diproyeksikan dari atas menurut posisi dunia, jadi menyambung
// dengan tanah mat_grass di sekitarnya. Triplanar tidak dipakai karena mesh-nya diperkecil jauh
// (normalnya bisa menjadi NaN dan tampil hitam menyala).

uniform sampler2D albedo_texture : source_color, repeat_enable, filter_nearest_mipmap;
uniform float texture_scale = 0.25;

varying vec2 ground_uv;

void vertex() {
	ground_uv = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xz * texture_scale;
}

void fragment() {
	ALBEDO = texture(albedo_texture, ground_uv).rgb;
	ROUGHNESS = 0.95;
}
