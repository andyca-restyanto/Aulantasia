shader_type canvas_item;
// Gambar peta di WorldMapUI: wilayah yang belum dijelajahi tertutup kertas tua yang polos.

/// Putih = sudah dijelajahi; dibuat WorldMapUI.gd.
uniform sampler2D reveal_map : repeat_disable, filter_linear, hint_default_black;
uniform sampler2D paper_noise : repeat_enable, filter_linear;
uniform vec3 paper_color : source_color = vec3(0.42, 0.34, 0.24);
uniform vec3 edge_color : source_color = vec3(0.24, 0.17, 0.11);

void fragment() {
	float grain = texture(paper_noise, UV * vec2(3.1, 2.0)).r;
	float reveal = texture(reveal_map, UV).r + (grain - 0.5) * 0.35;
	float clear = smoothstep(0.38, 0.52, reveal);
	vec3 paper = paper_color * (0.82 + grain * 0.36);
	// Tepi kertas yang menghitam di batas wilayah.
	paper = mix(paper, edge_color, smoothstep(0.12, 0.4, reveal) * 0.75);
	COLOR = vec4(mix(paper, texture(TEXTURE, UV).rgb, clear), 1.0);
}
