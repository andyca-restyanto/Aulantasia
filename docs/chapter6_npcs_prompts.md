# Prompt Visual: NPC Chapter 6

Yang tersisa hanya prompt sprite peta Sandera (`npc_ch6_hostage`). Gambar semua NPC Chapter 6 lainnya sudah jadi dan promptnya sudah dihapus dari sini. Berkas lain: [Rekrutan](chapter6_characters_prompts.md) · [NPC](chapter6_npcs_prompts.md) · [Monster](chapter6_monsters_prompts.md) · [Bos](chapter6_bosses_prompts.md).

- [Daftar NPC](#daftar-npc)
- [Cara pakai](#cara-pakai)
- [Prompt NPC](#prompt-npc)
- [Empat arah lain](#empat-arah-lain)
- [Potret NPC](#potret-npc)
- [Perbaikan](#perbaikan)
- [Memasang ke game](#memasang-ke-game)

## Daftar NPC

★ = berbicara di cerita, kerjakan lebih dulu.

| | Nama | ID | Tempat | Peran | Story | Bangsa |
|---|---|---|---|---|---|---|
|  | Sandera | `npc_ch6_hostage` | Vaelen dan Misstown | Warga yang disandera | 21, 29 | Manusia |

- Pasukan Hadrik memakai tanda yang sama: seragam ungu tua, baja hitam, dan lambang jangkar besi. Pertahankan di semua gambarnya.

## Cara pakai

1. Lampirkan gambar yang disebut, lalu jalankan prompt NPC-nya. Rasio 4:3, mis. 2304x1728, simpan `.jpeg`.
2. Untuk empat arah lain, lampirkan hasil langkah 1 dan pakai prompt umum di [Empat arah lain](#empat-arah-lain).

**Periksa sebelum menyimpan:** tepat 12 sel berukuran sama, telapak kaki sejajar di tiap baris, tidak ada hijau di badan, dan tidak ada teks maupun bayangan lantai.

Semua gambar di berkas ini juga bisa dibuat lewat OpenRouter. Tanpa `--dry-run`, tiap gambar memotong saldo (sekitar $0,042), dan yang sudah ada dilewati:

```
python tools/openrouter_ch6.py --group npcs --dry-run
```

## Prompt NPC

### Sandera (`npc_ch6_hostage`)

Warga yang disandera. Vaelen dan Misstown, story 21, 29.

Warna kunci: #C8B490 beige, #6A4A30 brown, #7E3A34 dark red, #8A7A6A grey-brown hair, #D8C8A8 rope.

Simpan → `assets/sprites/ch6/npc_ch6_hostage_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a tired human villager of about 50, plain round face, tanned skin, grey-brown hair, wearing a wrinkled beige shirt, a brown vest, a dark red blanket around the shoulders, a loose cut rope still hanging from one wrist, patched trousers and simple shoes. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #C8B490 beige, #6A4A30 brown, #7E3A34 dark red, #8A7A6A grey-brown hair, #D8C8A8 rope.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

## Empat arah lain

Berlaku untuk semua NPC di berkas ini. Lampirkan sprite peta arah depan yang sudah jadi. Ganti `{id}` dengan ID tokohnya; isi promptnya tidak perlu diubah. Buat keempat arah satu tokoh sekaligus: begitu ada satu gambar arah, arah yang belum ada hanya meminjam gambar terdekat. Arah kanan dicerminkan oleh game.

Periksa terutama baris lari: kalau ada sel yang kembali menghadap depan, buat ulang arah itu. Sel yang hanya terbalik ke kanan cukup didaftarkan di `MIRRORED_FRAMES` pada `tools/build_sprite_sheets.py`.

**frontleft**

Simpan → `assets/sprites/ch6/{id}_overworld_frontleft.jpeg`

Lampirkan → `assets/sprites/ch6/{id}_overworld_sheet.jpeg`

```text
Use the attached sprite sheet as the exact reference for the character. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout.
NEW FACING DIRECTION for all 12 cells: three-quarter front view turned 45 degrees to the LEFT: face and chest are visible, pointing to the lower-left of the image. In every one of the 12 cells, including the 4 running cells, head, chest, hips and both feet point to the LOWER-LEFT; no cell is a straight front view.
Row 1, IDLE, 4 frames: standing still, feet together.
Row 2, WALK, 4 frames in the same view: 1 long step with the near leg forward and the far leg back, 2 legs together passing, 3 long step with the far leg forward and the near leg back, 4 legs together passing; arms swing opposite to the legs.
Row 3, RUN, 4 frames in the same view: 1 near leg driving forward with the far leg kicked back, 2 both knees bent under the body, 3 far leg driving forward with the near leg kicked back, 4 both knees bent under the body; the torso leans in the running direction.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Items worn on one side of the body stay on that same side. Never turn toward the right.
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

**left**

Simpan → `assets/sprites/ch6/{id}_overworld_left.jpeg`

Lampirkan → `assets/sprites/ch6/{id}_overworld_sheet.jpeg`

```text
Use the attached sprite sheet as the exact reference for the character. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout.
NEW FACING DIRECTION for all 12 cells: exact side profile facing LEFT: only one side of the face is visible. In every one of the 12 cells, including the 4 running cells, head, chest, hips and both feet point to the LEFT EDGE of the image; the chest front and the second eye are never visible; no cell is a front view or a three-quarter view.
Row 1, IDLE, 4 frames: standing still, feet together.
Row 2, WALK, 4 frames in side view: 1 long step with the near leg forward and the far leg back, 2 legs together passing, 3 long step with the far leg forward and the near leg back, 4 legs together passing; arms swing opposite to the legs.
Row 3, RUN, 4 frames in side view: 1 near leg driving forward with the far leg kicked back, 2 both knees bent under the body, 3 far leg driving forward with the near leg kicked back, 4 both knees bent under the body; the torso leans in the running direction.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Items worn on one side of the body stay on that same side. Never turn toward the right.
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

**backleft**

Simpan → `assets/sprites/ch6/{id}_overworld_backleft.jpeg`

Lampirkan → `assets/sprites/ch6/{id}_overworld_sheet.jpeg`

```text
Use the attached sprite sheet as the exact reference for the character. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout.
NEW FACING DIRECTION for all 12 cells: three-quarter back view turned 45 degrees to the LEFT: mostly the back, with a sliver of the cheek on the left side, pointing to the upper-left of the image. In every one of the 12 cells, including the 4 running cells, head, back, hips and both feet point to the UPPER-LEFT; the chest is never visible and no cell turns to the right. Items worn on the CHEST must NOT appear on the back; a cape or long hair covers the back in all 12 cells.
Row 1, IDLE, 4 frames: standing still, feet together.
Row 2, WALK, 4 frames in the same view: 1 long step with the near leg forward and the far leg back, 2 legs together passing, 3 long step with the far leg forward and the near leg back, 4 legs together passing; arms swing opposite to the legs.
Row 3, RUN, 4 frames in the same view: 1 near leg driving forward with the far leg kicked back, 2 both knees bent under the body, 3 far leg driving forward with the near leg kicked back, 4 both knees bent under the body; the torso leans in the running direction.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Items worn on one side of the body stay on that same side. Never turn toward the right.
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

**back**

Simpan → `assets/sprites/ch6/{id}_overworld_back.jpeg`

Lampirkan → `assets/sprites/ch6/{id}_overworld_sheet.jpeg`

```text
Use the attached sprite sheet as the exact reference for the character. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout.
NEW FACING DIRECTION for all 12 cells: straight back view: the face is not visible at all. In every one of the 12 cells, including the 4 running cells, only the back of the head and the back of the body are visible. Items worn on the CHEST must NOT appear on the back; a cape or long hair covers the back in all 12 cells.
Row 1, IDLE, 4 frames: standing still, feet together.
Row 2, WALK, 4 frames in the same view: 1 long step with the near leg forward and the far leg back, 2 legs together passing, 3 long step with the far leg forward and the near leg back, 4 legs together passing; arms swing opposite to the legs.
Row 3, RUN, 4 frames in the same view: 1 near leg driving forward with the far leg kicked back, 2 both knees bent under the body, 3 far leg driving forward with the near leg kicked back, 4 both knees bent under the body; the torso leans in the running direction.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Items worn on one side of the body stay on that same side. Never turn toward the right.
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

## Potret NPC

Kotak dialog hanya menampilkan potret tokoh yang terdaftar di `characters.json`, jadi **potret NPC belum terlihat di game** dan tidak perlu dibuat sekarang. Bila nanti dibutuhkan, pakai prompt umum di bagian **Potret NPC** pada [chapter5_npcs_prompts.md](chapter5_npcs_prompts.md) dan simpan hasilnya di `assets/portraits/ch6/`.

## Perbaikan

### Bila kisi meleset

Lampirkan gambar yang meleset itu.

```text
Keep the exact same design, colors and pixel art style. Redraw it as a strict 4 columns x 3 rows grid of 12 equal square cells on a flat solid #00FF00 background, 4:3 landscape. Every cell shows the same figure at the same scale, facing the same direction as before, feet on the same baseline, with empty margin on every side. Keep the pose order of the 12 cells. Nothing crosses a cell border.
```

### Negative prompt

Untuk alat yang punya kolom negative prompt (Leonardo AI):

```text
text, letters, numbers, watermark, logo, grid lines, cell borders, frame, cast shadow, drop shadow, ground, floor, scenery, gradient background, checkerboard, glow on background, green clothing, green glow, facing right, extra limbs, extra fingers, duplicate character, cropped body, cropped weapon, inconsistent scale, detached particles, blurry, 3D render, photorealistic
```

## Memasang ke game

1. Simpan gambar mentahnya di alamat yang tertulis setelah **Simpan**, lalu potong dan bersihkan latarnya:

   ```
   python tools/build_sprite_sheets.py --only npc_ch6_
   ```

2. Arahkan data game dari gambar sementara ke gambar baru. Yang gambarnya belum ada dibiarkan, jadi aman dijalankan berulang:

   ```
   python tools/link_ch6_art.py
   ```

3. Lengkapi sisanya, lalu buka Godot supaya gambarnya diimpor. Langkah pertama sengaja dijalankan dua kali: letak wajah harus dicatat dulu sebelum arah yang belum digambar bisa dihitung dari gambar depannya.

   ```
   python tools/build_placeholder_sprites.py --only npc_ch6_
   python tools/build_sprite_faces.py
   python tools/build_placeholder_sprites.py --only npc_ch6_
   python tools/build_sprite_normals.py --only npc_ch6_
   python tools/build_pixel_sprites.py --only npc_ch6_
   ```
