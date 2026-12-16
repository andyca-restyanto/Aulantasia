# Prompt Chapter 3 yang belum digenerate

33 gambar ini tersisa dari batch OpenRouter. Semuanya arah hadap NPC; karakter dan acuan kuda sudah selesai. Potret dialog ada di [ch3_dialogue_portrait_prompts.md](ch3_dialogue_portrait_prompts.md).

## Cara memakai

1. Lampirkan sheet arah depan NPC itu. Tanpa lampiran, wajah dan bajunya akan berubah.
2. Salin prompt di bawah arah yang dibuat. Pilih rasio **4:3**, ukuran **1K** atau lebih.
3. Simpan sebagai `.jpeg` dengan nama yang tertulis. Nama yang berbeda tidak terbaca.
4. Setelah selesai, jalankan:

   ```powershell
   python tools/build_sprite_sheets.py
   python tools/build_placeholder_sprites.py
   ```

   Lalu buka Godot supaya gambarnya diimpor. NPC yang arahnya belum lengkap tetap tampil dengan arah pinjaman.

Periksa tiap gambar: 12 tokoh dalam 4 kolom x 3 baris, semuanya menghadap kiri atau membelakangi, tinggi badan sama, dan latarnya hijau rata `#00FF00`.

Bila saldo OpenRouter sudah diisi (minimal $2), semuanya bisa dibuat sekaligus tanpa menyalin prompt:

```powershell
python tools/openrouter_nanobanana3.py --batch --skip-existing
```

## Daftar

| NPC | Kota | Yang belum ada |
|---|---|---|
| Pak Jarek (penjaga penginapan) | Solis-Acre | belakang |
| Bu Magda (penjaga asrama) | Ironhollow | serong depan kiri, samping kiri, serong belakang kiri, belakang |
| Orla (pengurus kamar tamu) | Caelum-Spire | serong depan kiri, samping kiri, serong belakang kiri, belakang |
| Tuan Lucan (pelayan hotel) | Gildencross | serong depan kiri, samping kiri, serong belakang kiri, belakang |
| Pak Emil (apoteker) | Valenport | serong depan kiri, samping kiri, serong belakang kiri, belakang |
| Bu Tilda (penjaga toko) | Solis-Acre | serong depan kiri, samping kiri, serong belakang kiri, belakang |
| Brann (penjual baju besi) | Ironhollow | serong depan kiri, samping kiri, serong belakang kiri, belakang |
| Ceren (penjaga etalase rune) | Caelum-Spire | serong depan kiri, samping kiri, serong belakang kiri, belakang |
| Si Tanpa Nama (pedagang pasar gelap) | Gildencross | serong depan kiri, samping kiri, serong belakang kiri, belakang |

## Pak Jarek (`npc_ch3_solis_innkeeper`)

**Lampirkan:** `assets/sprites/ch3/npc_ch3_solis_innkeeper_overworld_sheet.jpeg`

### Belakang

**Simpan ke:** `assets/sprites/ch3/npc_ch3_solis_innkeeper_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: straight back view: the face is not visible at all.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

## Bu Magda (`npc_ch3_ironhollow_innkeeper`)

**Lampirkan:** `assets/sprites/ch3/npc_ch3_ironhollow_innkeeper_overworld_sheet.jpeg`

### Serong depan kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_ironhollow_innkeeper_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter front view turned 45 degrees to the LEFT: face and chest are visible, pointing to the lower-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Samping kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_ironhollow_innkeeper_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: exact side profile facing LEFT: only one side of the face is visible.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Serong belakang kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_ironhollow_innkeeper_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter back view turned 45 degrees to the LEFT: mostly the back, with a sliver of the cheek on the left side, pointing to the upper-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Belakang

**Simpan ke:** `assets/sprites/ch3/npc_ch3_ironhollow_innkeeper_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: straight back view: the face is not visible at all.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

## Orla (`npc_ch3_spire_innkeeper`)

**Lampirkan:** `assets/sprites/ch3/npc_ch3_spire_innkeeper_overworld_sheet.jpeg`

### Serong depan kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_spire_innkeeper_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter front view turned 45 degrees to the LEFT: face and chest are visible, pointing to the lower-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Samping kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_spire_innkeeper_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: exact side profile facing LEFT: only one side of the face is visible.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Serong belakang kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_spire_innkeeper_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter back view turned 45 degrees to the LEFT: mostly the back, with a sliver of the cheek on the left side, pointing to the upper-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Belakang

**Simpan ke:** `assets/sprites/ch3/npc_ch3_spire_innkeeper_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: straight back view: the face is not visible at all.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

## Tuan Lucan (`npc_ch3_gildencross_innkeeper`)

**Lampirkan:** `assets/sprites/ch3/npc_ch3_gildencross_innkeeper_overworld_sheet.jpeg`

### Serong depan kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_gildencross_innkeeper_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter front view turned 45 degrees to the LEFT: face and chest are visible, pointing to the lower-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Samping kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_gildencross_innkeeper_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: exact side profile facing LEFT: only one side of the face is visible.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Serong belakang kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_gildencross_innkeeper_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter back view turned 45 degrees to the LEFT: mostly the back, with a sliver of the cheek on the left side, pointing to the upper-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Belakang

**Simpan ke:** `assets/sprites/ch3/npc_ch3_gildencross_innkeeper_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: straight back view: the face is not visible at all.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

## Pak Emil (`npc_ch3_valenport_grocer`)

**Lampirkan:** `assets/sprites/ch3/npc_ch3_valenport_grocer_overworld_sheet.jpeg`

### Serong depan kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_valenport_grocer_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter front view turned 45 degrees to the LEFT: face and chest are visible, pointing to the lower-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Samping kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_valenport_grocer_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: exact side profile facing LEFT: only one side of the face is visible.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Serong belakang kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_valenport_grocer_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter back view turned 45 degrees to the LEFT: mostly the back, with a sliver of the cheek on the left side, pointing to the upper-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Belakang

**Simpan ke:** `assets/sprites/ch3/npc_ch3_valenport_grocer_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: straight back view: the face is not visible at all.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

## Bu Tilda (`npc_ch3_solis_grocer`)

**Lampirkan:** `assets/sprites/ch3/npc_ch3_solis_grocer_overworld_sheet.jpeg`

### Serong depan kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_solis_grocer_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter front view turned 45 degrees to the LEFT: face and chest are visible, pointing to the lower-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Samping kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_solis_grocer_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: exact side profile facing LEFT: only one side of the face is visible.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Serong belakang kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_solis_grocer_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter back view turned 45 degrees to the LEFT: mostly the back, with a sliver of the cheek on the left side, pointing to the upper-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Belakang

**Simpan ke:** `assets/sprites/ch3/npc_ch3_solis_grocer_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: straight back view: the face is not visible at all.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

## Brann (`npc_ch3_ironhollow_armorer`)

**Lampirkan:** `assets/sprites/ch3/npc_ch3_ironhollow_armorer_overworld_sheet.jpeg`

### Serong depan kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_ironhollow_armorer_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter front view turned 45 degrees to the LEFT: face and chest are visible, pointing to the lower-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Samping kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_ironhollow_armorer_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: exact side profile facing LEFT: only one side of the face is visible.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Serong belakang kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_ironhollow_armorer_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter back view turned 45 degrees to the LEFT: mostly the back, with a sliver of the cheek on the left side, pointing to the upper-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Belakang

**Simpan ke:** `assets/sprites/ch3/npc_ch3_ironhollow_armorer_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: straight back view: the face is not visible at all.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

## Ceren (`npc_ch3_spire_rune_seller`)

**Lampirkan:** `assets/sprites/ch3/npc_ch3_spire_rune_seller_overworld_sheet.jpeg`

### Serong depan kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_spire_rune_seller_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter front view turned 45 degrees to the LEFT: face and chest are visible, pointing to the lower-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Samping kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_spire_rune_seller_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: exact side profile facing LEFT: only one side of the face is visible.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Serong belakang kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_spire_rune_seller_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter back view turned 45 degrees to the LEFT: mostly the back, with a sliver of the cheek on the left side, pointing to the upper-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Belakang

**Simpan ke:** `assets/sprites/ch3/npc_ch3_spire_rune_seller_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: straight back view: the face is not visible at all.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

## Si Tanpa Nama (`npc_ch3_gildencross_dealer`)

**Lampirkan:** `assets/sprites/ch3/npc_ch3_gildencross_dealer_overworld_sheet.jpeg`

### Serong depan kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_gildencross_dealer_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter front view turned 45 degrees to the LEFT: face and chest are visible, pointing to the lower-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Samping kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_gildencross_dealer_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: exact side profile facing LEFT: only one side of the face is visible.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Serong belakang kiri

**Simpan ke:** `assets/sprites/ch3/npc_ch3_gildencross_dealer_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter back view turned 45 degrees to the LEFT: mostly the back, with a sliver of the cheek on the left side, pointing to the upper-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Belakang

**Simpan ke:** `assets/sprites/ch3/npc_ch3_gildencross_dealer_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: straight back view: the face is not visible at all.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```
