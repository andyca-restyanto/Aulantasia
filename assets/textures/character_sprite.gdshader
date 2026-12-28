shader_type spatial;
render_mode cull_disabled;
// Material sprite karakter: menghadap kamera (sumbu Y), alpha dipotong, terkena cahaya dan bayangan
// seperti material bawaan Sprite3D. Bedanya, tepi siluet dianggap melengkung ke belakang, jadi sisi
// yang menghadap matahari atau lampu menyala (cahaya tepi) dan sisi seberangnya meredup.
//
// Supaya tidak tampak setipis kertas, siluetnya punya sisi tebal gelap di kanan layar, badannya
// melengkung halus, dan bagian bawahnya sedikit lebih redup. Saat dialog, kepala bisa turun sedikit
// (mengangguk) dan mata bisa terpejam; letaknya dari `sprite_faces.json`.

uniform sampler2D albedo_texture : source_color, repeat_disable, filter_nearest;
/// Opsional; kosong = permukaan datar.
uniform sampler2D normal_texture : hint_normal, repeat_disable, filter_nearest;
uniform float normal_strength = 1.0;
/// Seberapa melengkung tepi siluetnya, dan lebarnya dalam piksel sprite.
uniform float edge_roundness = 0.85;
uniform float edge_width = 3.0;
/// Terangnya garis cahaya di tepi yang menghadap lampu.
uniform float rim_strength = 1.2;
/// Pengali per peta, diatur ExplorationDirector; 1 = biasa.
global uniform float character_rim_scale;
/// Permukaan sedikit menengadah, supaya matahari dari samping tidak membuat badannya gelap.
uniform float upward_tilt = 0.12;
/// `flip_h` hanya membalik UV, jadi arah mendatar normalnya ikut dibalik di sini.
uniform bool is_mirrored = false;

/// Jumlah kolom dan baris frame di sheet; nol = sisi tebal dan anggukan tidak dipakai.
uniform vec2 sheet_grid = vec2(0.0);
/// Piksel sheet untuk tiap piksel frame standar (128 px); 2 untuk frame 256 px. Semua ukuran "piksel
/// sprite" di file ini adalah piksel frame standar, jadi tampilannya sama di kedua ukuran.
uniform float pixel_ratio = 1.0;
/// Tebal sisi badan dalam piksel sprite (paling banyak 4).
uniform float side_thickness = 2.0;
/// Terangnya sisi tebal dibanding warna tepi yang disambungnya.
uniform float side_shade = 0.42;
/// Lengkung badan yang lebar dan lembut, beserta jaraknya dalam piksel sprite.
uniform float body_roundness = 0.22;
uniform float body_width = 9.0;
/// Redupnya kaki dibanding kepala.
uniform float foot_shade = 0.14;

/// Kepala turun sekian piksel sheet; `chin_row` = baris terbawah kepala di dalam frame.
uniform float head_drop = 0.0;
uniform float chin_row = 0.0;
/// Kotak kedua mata di sheet (x, y, lebar, tinggi dalam piksel); lebar 0 = tidak terpejam.
uniform vec4 closed_eye_a = vec4(0.0);
uniform vec4 closed_eye_b = vec4(0.0);
uniform vec3 eyelid_color : source_color = vec3(0.9, 0.7, 0.55);
uniform vec3 lash_color : source_color = vec3(0.2, 0.12, 0.08);
/// Tebal garis bulu mata dalam piksel sprite; 2 untuk sheet versi 64 px.
uniform float lash_size = 1.0;

/// Peta kain (`{sheet}_clothes.png`, putih = kain) untuk sprite yang bajunya berganti warna, warna rata-rata
/// kain aslinya, dan warna barunya. Tidak dipakai selama `has_clothes` mati.
uniform bool has_clothes = false;
uniform sampler2D clothes_mask : hint_default_black, repeat_disable, filter_nearest;
uniform vec3 clothes_base = vec3(0.5);
uniform vec3 clothes_color = vec3(0.5);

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

vec3 to_hsv(vec3 color) {
	float high = max(color.r, max(color.g, color.b));
	float span = high - min(color.r, min(color.g, color.b));
	float hue = 0.0;
	if (span > 0.0001) {
		if (high == color.r) {
			hue = (color.g - color.b) / span;
		} else if (high == color.g) {
			hue = 2.0 + (color.b - color.r) / span;
		} else {
			hue = 4.0 + (color.r - color.g) / span;
		}
	}
	return vec3(fract(hue / 6.0), span / max(high, 0.0001), high);
}

vec3 to_rgb(vec3 hsv) {
	vec3 ramp = clamp(abs(fract(hsv.x + vec3(0.0, 2.0, 1.0) / 3.0) * 6.0 - 3.0) - 1.0, 0.0, 1.0);
	return hsv.z * mix(vec3(1.0), ramp, hsv.y);
}

// Rona, saturasi, dan terang digeser sejauh selisih warna baru dari warna aslinya, jadi lipatan dan
// bayangan kainnya tetap ada. Dihitung di sRGB, sama seperti warnanya dipilih.
vec3 dye(vec3 linear_color) {
	vec3 cloth = to_hsv(pow(linear_color, vec3(1.0 / 2.2)));
	vec3 base = to_hsv(clothes_base);
	vec3 target = to_hsv(clothes_color);
	float offset = fract(cloth.x - base.x + 0.5) - 0.5;
	cloth.x = fract(target.x + clamp(offset * 0.25, -0.08, 0.08));
	cloth.y = clamp(cloth.y * target.y / max(base.y, 0.05), 0.0, 1.0);
	cloth.z = clamp(cloth.z * clamp(target.z / max(base.z, 0.05), 0.6, 1.5), 0.0, 1.0);
	return pow(to_rgb(cloth), vec3(2.2));
}

// Batas frame yang dimajukan setengah piksel: titik tepat di garis batas bisa terbaca sebagai telapak
// kaki frame di atasnya, yang tampil sebagai garis hitam di atas kepala.
vec4 get_inner(vec4 bounds) {
	vec2 half_texel = 0.5 / vec2(textureSize(albedo_texture, 0));
	return bounds + vec4(half_texel, -half_texel);
}

// Sheet beresolusi tinggi bisa tampil lebih kecil dari pikselnya. Satu titik contoh akan melompati
// sebagian piksel dan berkedip saat bergerak, jadi seluas satu piksel layar dirata-rata.
vec4 read_sheet(vec2 uv, vec2 footprint, vec4 bounds) {
	if (pixel_ratio <= 1.0) {
		return texture(albedo_texture, uv);
	}
	vec4 inner = get_inner(bounds);
	vec4 total = vec4(0.0);
	for (int index = 0; index < 4; index++) {
		vec2 corner = vec2(float(index & 1), float(index >> 1)) - 0.5;
		vec2 spot = clamp(uv + corner * 0.5 * footprint, inner.xy, inner.zw);
		vec4 texel = textureLod(albedo_texture, spot, 0.0);
		total += vec4(texel.rgb * texel.a, texel.a);
	}
	// Alpha tetap keras: tepat di ambangnya pembulatan bisa melubangi garis luar.
	return vec4(total.rgb / max(total.a, 0.001), step(1.9, total.a));
}

vec2 read_slope(vec2 uv, vec2 footprint, vec4 bounds) {
	if (pixel_ratio <= 1.0) {
		return texture(normal_texture, uv).rg * 2.0 - 1.0;
	}
	vec4 inner = get_inner(bounds);
	vec2 total = vec2(0.0);
	for (int index = 0; index < 4; index++) {
		vec2 corner = vec2(float(index & 1), float(index >> 1)) - 0.5;
		vec2 spot = clamp(uv + corner * 0.5 * footprint, inner.xy, inner.zw);
		total += textureLod(normal_texture, spot, 0.0).rg * 2.0 - 1.0;
	}
	return total / 4.0;
}

// Alpha di sheet tanpa melewati batas frame-nya, supaya frame di sebelahnya tidak ikut terbaca.
float read_alpha(vec2 uv, vec4 bounds) {
	if (any(lessThan(uv, bounds.xy)) || any(greaterThan(uv, bounds.zw))) {
		return 0.0;
	}
	return textureLod(albedo_texture, uv, 0.0).a;
}

bool is_inside(vec2 pixel, vec4 box) {
	return all(greaterThanEqual(pixel, box.xy)) && all(lessThan(pixel, box.xy + box.zw));
}

// Arah keluar siluet di ruang UV; nol di tengah badan. Sampel yang lebih jauh berpengaruh lebih
// kecil, sehingga lengkungnya memudar ke dalam.
vec2 get_edge(vec2 uv) {
	vec2 texel = pixel_ratio / vec2(textureSize(albedo_texture, 0));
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
	vec2 sheet_size = vec2(textureSize(albedo_texture, 0));
	vec2 texel_size = 1.0 / sheet_size;
	vec2 uv = UV;
	vec4 bounds = vec4(0.0, 0.0, 1.0, 1.0);
	float height_in_frame = 0.0;
	if (sheet_grid.x > 0.0) {
		vec2 cell = floor(UV * sheet_grid);
		bounds = vec4(cell, cell + 1.0) / sheet_grid.xyxy;
		height_in_frame = (UV.y - bounds.y) * sheet_grid.y;
		if (height_in_frame > 0.999) {
			// Pembulatan di tepi atas sprite bisa jatuh ke baris terakhir frame di atasnya.
			discard;
		}
		float row = (UV.y - bounds.y) * sheet_size.y;
		if (row < chin_row) {
			uv.y = UV.y - head_drop * texel_size.y;
		}
	}
	vec4 texel = read_sheet(uv, fwidth(UV), bounds);
	if (uv.y < bounds.y) {
		// Di atas frame-nya sendiri ada kaki frame sebelumnya.
		texel.a = 0.0;
	}
	float shade = 1.0 - foot_shade * smoothstep(0.35, 1.0, height_in_frame);
	bool is_side = false;
	vec2 cloth_uv = uv;
	if (texel.a < 0.5 && sheet_grid.x > 0.0) {
		// Sisi tebal: lanjutan tepi badan ke kanan layar, tidak ikut berbalik saat dicerminkan.
		float toward_body = is_mirrored ? 1.0 : -1.0;
		for (int index = 1; index <= 8; index++) {
			if (is_side || float(index) > side_thickness * pixel_ratio) {
				break;
			}
			vec2 source = uv + vec2(toward_body * float(index) * texel_size.x, 0.0);
			if (read_alpha(source, bounds) >= 0.5) {
				texel = textureLod(albedo_texture, source, 0.0);
				cloth_uv = source;
				shade *= side_shade;
				is_side = true;
			}
		}
	}
	if (has_clothes && texture(clothes_mask, cloth_uv).r > 0.5) {
		texel.rgb = dye(texel.rgb);
	}
	vec2 pixel = uv * sheet_size;
	vec4 eye = is_inside(pixel, closed_eye_a) ? closed_eye_a : closed_eye_b;
	if (!is_side && is_inside(pixel, eye)) {
		float from_bottom = (eye.y + eye.w - pixel.y) / (pixel_ratio * lash_size);
		texel.rgb = from_bottom > 1.0 && from_bottom <= 2.0 ? lash_color : eyelid_color;
	}
	texel *= COLOR;
	ALBEDO = texel.rgb * shade;
	ALPHA = texel.a;
	ALPHA_SCISSOR_THRESHOLD = 0.5;
	vec2 outline = is_side ? vec2(is_mirrored ? -1.0 : 1.0, 0.0) : get_edge(uv);
	vec2 edge = outline * edge_roundness;
	if (!is_side && sheet_grid.x > 0.0) {
		// Badan melengkung: yang dekat tepi kiri atau kanan menghadap ke samping.
		float bulge = 0.0;
		for (int index = 1; index <= 3; index++) {
			vec2 offset = vec2(body_width * pixel_ratio * texel_size.x * float(index) / 3.0, 0.0);
			bulge += step(read_alpha(uv + offset, bounds), 0.5);
			bulge -= step(read_alpha(uv - offset, bounds), 0.5);
		}
		edge.x += bulge * body_roundness;
	}
	// V tekstur ke bawah, sedangkan normal map ke atas.
	vec2 slope = read_slope(uv, fwidth(UV), bounds) * normal_strength + vec2(edge.x, -edge.y);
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
	SPECULAR_LIGHT += incoming * rim * rim_strength * character_rim_scale * mix(vec3(0.25), ALBEDO, 0.5);
}
