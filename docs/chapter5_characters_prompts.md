# Master Prompt Visual: Karakter Chapter 5

Prompt siap pakai untuk 16 karakter baru Chapter 5: potret dialog lima ekspresi, sprite peta, dan sprite pertarungan untuk tujuh petarung. NPC ada di [chapter5_npcs_prompts.md](chapter5_npcs_prompts.md), bos di [chapter5_bosses_prompts.md](chapter5_bosses_prompts.md).

Semua karakter ini sekarang memakai sprite warga yang diwarnai ulang, dan potretnya belum ada.

## Daftar isi

- [Cara pakai](#cara-pakai)
- [1. Ines Sorrel](#1-ines-sorrel)
- [2. Pippa](#2-pippa)
- [3. Hesta](#3-hesta)
- [4. Oswin](#4-oswin)
- [5. Odalys](#5-odalys)
- [6. Linnea](#6-linnea)
- [7. Zahra](#7-zahra)
- [8. Nahla](#8-nahla)
- [9. Sigrun](#9-sigrun)
- [10. Dagna](#10-dagna)
- [11. Hargrim](#11-hargrim)
- [12. Gimble](#12-gimble)
- [13. Rafe](#13-rafe)
- [14. Jossa](#14-jossa)
- [15. Maelis](#15-maelis)
- [16. Varek](#16-varek)
- [Empat arah lain](#empat-arah-lain)
- [Perbaikan](#perbaikan)
- [Memasang ke game](#memasang-ke-game)

## Cara pakai

Urutan kerja tiap karakter:

1. **Sprite peta, arah depan.** Lampirkan `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg` sebagai acuan gaya dan kisi.
2. **Empat arah lain.** Lampirkan hasil langkah 1, lalu pakai prompt di [Empat arah lain](#empat-arah-lain). Arah kanan dicerminkan oleh game, jadi tidak perlu digambar.
3. **Sprite pertarungan** (petarung saja). Lampirkan hasil langkah 1 sebagai gambar pertama dan `assets/sprites/char_ch2_bramwell_battle_sheet.jpeg` sebagai gambar kedua.
4. **Potret neutral.** Lampirkan hasil langkah 1 dan `assets/portraits/hero_01_neutral.jpg` untuk gaya lukisnya.
5. **Empat ekspresi lain.** Lampirkan potret neutral yang sudah jadi (Image-to-Image atau Reference).

| Jenis | Rasio | Format | Letak |
|---|---|---|---|
| Sprite peta dan pertarungan | 4:3, mis. 2304x1728 | `.jpeg` | `assets/sprites/` |
| Potret | 1:1, simpan 512x512 | `.jpg` | `assets/portraits/ch5/` (buat foldernya dulu) |

Tidak ada hijau terang di tubuh tokoh, karena hijau dihapus bersama latarnya. Warna Linnea dan Oswin karena itu diganti dari versi sementaranya.

Kurcaci (Dwarf) digambar sekitar 68% tinggi sel, manusia 85%. Perbedaan ini membuat tingginya benar di peta, jadi jangan disamakan.

| Karakter | ID | Peran | Sprite pertarungan |
|---|---|---|---|
| Ines Sorrel | `char_ch5_ines` | Gema 20, ahli peta, Meridian Gate | tidak perlu |
| Pippa | `char_ch5_pippa` | Gema 56, penjaga toko barang, Meridian Gate | tidak perlu |
| Hesta | `char_ch5_hesta` | Gema 16, pemimpin Barisan Sabit, Amberfield | ya |
| Oswin | `char_ch5_oswin` | Gema 57, petani, Amberfield | tidak perlu |
| Odalys | `char_ch5_odalys` | Gema 58, penyihir air, Willowmere | ya |
| Linnea | `char_ch5_linnea` | Gema 59, pencatat monster, Willowmere | tidak perlu |
| Zahra | `char_ch5_zahra` | Gema 60, pedang kembar, Dustmarch | ya |
| Nahla | `char_ch5_nahla` | Gema 19, penjaga Batu Jalan, Dustmarch | tidak perlu |
| Sigrun | `char_ch5_sigrun` | Gema 62, busur silang, Cinderhold | ya |
| Dagna | `char_ch5_dagna` | Gema 61, pemahat Rune, Cinderhold | tidak perlu |
| Hargrim | `char_ch5_hargrim` | Gema 17, tank, Deepanvil | ya |
| Gimble | `char_ch5_gimble` | Gema 63, pembuat lift, Deepanvil | tidak perlu |
| Rafe | `char_ch5_rafe` | Gema 64, bekas perompak, Palmreach | ya |
| Jossa | `char_ch5_jossa` | Gema 65, kepala dapur, Palmreach | tidak perlu |
| Maelis | `char_ch5_maelis` | guru desa Willowmere, belum punya nomor Gema | tidak perlu |
| Varek | `char_ch5_varek` | Gema 18, bekas ksatria Zepharion, Ravenholt | ya |

## 1. Ines Sorrel

Gema 20, ahli peta, Meridian Gate. Warna kunci: #2F6A80 petrol teal, #E8DEC8 cream, #C8963C brass, #5A4030 leather, #3A2A22 dark hair.

### Ines Sorrel: sprite peta

Simpan → `assets/sprites/char_ch5_ines_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 38-year-old human cartographer, slim and upright, warm light-brown skin, dark brown hair in a loose low knot held by a brass drawing pen, sharp hazel eyes, small ink stains on the fingers. Wearing a long petrol-teal travelling coat with many flat map pockets, cream shirt, a brown leather chest strap carrying two rolled maps on the back, a brass pair of dividers hanging at the belt, brown trousers and worn walking boots. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #2F6A80 petrol teal, #E8DEC8 cream, #C8963C brass, #5A4030 leather, #3A2A22 dark hair.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Ines Sorrel: potret

Simpan → `assets/portraits/ch5/char_ch5_ines_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
If a sprite sheet of this character is attached, keep the same face, hair, outfit and colors. If a second portrait is attached, use it ONLY for painting style, framing and background; nothing of the person in it remains.
CHARACTER: a 38-year-old human cartographer, slim and upright, warm light-brown skin, dark brown hair in a loose low knot held by a brass drawing pen, sharp hazel eyes, small ink stains on the fingers. Wearing a long petrol-teal travelling coat with many flat map pockets, cream shirt, a brown leather chest strap carrying two rolled maps on the back, a brass pair of dividers hanging at the belt, brown trousers and worn walking boots. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #2F6A80 petrol teal, #E8DEC8 cream, #C8963C brass, #5A4030 leather, #3A2A22 dark hair.
EXPRESSION: dry and observant, one eyebrow slightly higher. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry** → `assets/portraits/ch5/char_ch5_ines_angry.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: offended precision, lips pressed thin.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad** → `assets/portraits/ch5/char_ch5_ines_sad.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: looking down as if at a lost map, tired eyes.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised** → `assets/portraits/ch5/char_ch5_ines_surprised.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: eyebrows up, lips parted, caught by a new idea.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy** → `assets/portraits/ch5/char_ch5_ines_happy.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a small satisfied crooked smile.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 2. Pippa

Gema 56, penjaga toko barang, Meridian Gate. Warna kunci: #C0522E rust orange, #C89A3C mustard, #E8DEC8 cream, #6A4A30 brown, #D8703C coral hair.

### Pippa: sprite peta

Simpan → `assets/sprites/char_ch5_pippa_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 22-year-old human peddler woman, short and energetic, freckled fair skin, coral-orange hair in two short messy buns, big bright brown eyes. Wearing a rust-orange short jacket with mismatched buttons, a mustard scarf, a cream skirt over brown leggings and sturdy boots, and an enormous patched backpack taller than her shoulders, with a rolled umbrella, a pan and small pouches strapped to it. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #C0522E rust orange, #C89A3C mustard, #E8DEC8 cream, #6A4A30 brown, #D8703C coral hair.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pippa: potret

Simpan → `assets/portraits/ch5/char_ch5_pippa_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
If a sprite sheet of this character is attached, keep the same face, hair, outfit and colors. If a second portrait is attached, use it ONLY for painting style, framing and background; nothing of the person in it remains.
CHARACTER: a 22-year-old human peddler woman, short and energetic, freckled fair skin, coral-orange hair in two short messy buns, big bright brown eyes. Wearing a rust-orange short jacket with mismatched buttons, a mustard scarf, a cream skirt over brown leggings and sturdy boots, and an enormous patched backpack taller than her shoulders, with a rolled umbrella, a pan and small pouches strapped to it. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #C0522E rust orange, #C89A3C mustard, #E8DEC8 cream, #6A4A30 brown, #D8703C coral hair.
EXPRESSION: cheerful sales face, chin up, bright eyes. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry** → `assets/portraits/ch5/char_ch5_pippa_angry.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: cheeks puffed, brows down, a merchant who was cheated.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad** → `assets/portraits/ch5/char_ch5_pippa_sad.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: lower lip pushed out, eyes on the floor.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised** → `assets/portraits/ch5/char_ch5_pippa_surprised.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: mouth a small round o, eyes sparkling.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy** → `assets/portraits/ch5/char_ch5_pippa_happy.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a huge toothy grin, eyes almost closed.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 3. Hesta

Gema 16, pemimpin Barisan Sabit, Amberfield. Warna kunci: #C8952E wheat gold, #5A3C28 dark leather, #A83A2A red cloth, #E4D8B8 linen, #B8883C honey hair.

### Hesta: sprite peta

Simpan → `assets/sprites/char_ch5_hesta_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 33-year-old human farm captain, tall, broad-shouldered and sinewy, sun-browned skin, thick dark honey-blond hair in one rough braid over the shoulder, steady amber eyes, a pale scar across the nose bridge. Wearing a sleeveless wheat-gold work tunic, a wide dark leather harvest belt, one hardened leather shoulder guard on her left shoulder, forearm wraps, dark brown trousers, tall mud-stained boots, and a singed red cloth strip tied around the upper right arm. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #C8952E wheat gold, #5A3C28 dark leather, #A83A2A red cloth, #E4D8B8 linen, #B8883C honey hair.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Hesta: sprite pertarungan

Simpan → `assets/sprites/char_ch5_hesta_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
The FIRST attached sheet is the character: keep the same face, hair, outfit, colors, proportions and pixel size. The SECOND attached sheet shows ONLY the battle layout, camera angle and pixel art style; nothing of the person in it remains.
CHARACTER: a 33-year-old human farm captain, tall, broad-shouldered and sinewy, sun-browned skin, thick dark honey-blond hair in one rough braid over the shoulder, steady amber eyes, a pale scar across the nose bridge. Wearing a sleeveless wheat-gold work tunic, a wide dark leather harvest belt, one hardened leather shoulder guard on her left shoulder, forearm wraps, dark brown trousers, tall mud-stained boots, and a singed red cloth strip tied around the upper right arm. No bright or saturated green anywhere on the figure.
WEAPON: one long two-handed harvest scythe re-forged for war: a straight dark ash pole, one wide curved polished steel blade with a small wheat-ear engraving. The pole is no longer than she is tall. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #C8952E wheat gold, #5A3C28 dark leather, #A83A2A red cloth, #E4D8B8 linen, #B8883C honey hair.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: standing sideways with bent knees, facing left, the scythe held diagonally across the body with both hands, blade behind her near the right hip. Only a small breathing movement from cell to cell, the feet never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: turns her hips to the right, the blade drops behind her.
Cell 6: weight sinks onto the back leg, both hands low on the pole.
Cell 7: steps forward with the left foot, blade starts to come round.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: the scythe sweeps level at waist height, arms reaching out.
Cell 10: HIT: full reach to the left, the blade extended in front of her, body stretched low.
Cell 11: follow-through, the blade passes in front and rises.
Cell 12: pulls the pole back with both hands, straightens up, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Hesta: potret

Simpan → `assets/portraits/ch5/char_ch5_hesta_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
If a sprite sheet of this character is attached, keep the same face, hair, outfit and colors. If a second portrait is attached, use it ONLY for painting style, framing and background; nothing of the person in it remains.
CHARACTER: a 33-year-old human farm captain, tall, broad-shouldered and sinewy, sun-browned skin, thick dark honey-blond hair in one rough braid over the shoulder, steady amber eyes, a pale scar across the nose bridge. Wearing a sleeveless wheat-gold work tunic, a wide dark leather harvest belt, one hardened leather shoulder guard on her left shoulder, forearm wraps, dark brown trousers, tall mud-stained boots, and a singed red cloth strip tied around the upper right arm. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #C8952E wheat gold, #5A3C28 dark leather, #A83A2A red cloth, #E4D8B8 linen, #B8883C honey hair.
EXPRESSION: guarded and stern, chin slightly raised. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry** → `assets/portraits/ch5/char_ch5_hesta_angry.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: furious but controlled, teeth clenched.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad** → `assets/portraits/ch5/char_ch5_hesta_sad.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: jaw tight, eyes wet and turned away, refusing to cry.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised** → `assets/portraits/ch5/char_ch5_hesta_surprised.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: eyes wide, mouth just open, guard dropped.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy** → `assets/portraits/ch5/char_ch5_hesta_happy.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a rare tired half smile.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 4. Oswin

Gema 57, petani, Amberfield. Warna kunci: #7A6A38 olive brown, #E8DEC4 cream, #C89A4A ochre, #D8BC74 straw, #ECE8E0 white hair.

### Oswin: sprite peta

Simpan → `assets/sprites/char_ch5_oswin_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 68-year-old human farmer, lean and slightly bent, deeply tanned wrinkled skin, thin white hair, a short white beard, laughing pale blue eyes. Wearing an olive-brown vest with bulging seed pockets over a cream linen shirt, a soft wide straw hat hanging on his back by a cord, patched ochre trousers with earthy knees, and old clogs. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #7A6A38 olive brown, #E8DEC4 cream, #C89A4A ochre, #D8BC74 straw, #ECE8E0 white hair.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Oswin: potret

Simpan → `assets/portraits/ch5/char_ch5_oswin_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
If a sprite sheet of this character is attached, keep the same face, hair, outfit and colors. If a second portrait is attached, use it ONLY for painting style, framing and background; nothing of the person in it remains.
CHARACTER: a 68-year-old human farmer, lean and slightly bent, deeply tanned wrinkled skin, thin white hair, a short white beard, laughing pale blue eyes. Wearing an olive-brown vest with bulging seed pockets over a cream linen shirt, a soft wide straw hat hanging on his back by a cord, patched ochre trousers with earthy knees, and old clogs. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #7A6A38 olive brown, #E8DEC4 cream, #C89A4A ochre, #D8BC74 straw, #ECE8E0 white hair.
EXPRESSION: gentle and patient, soft crinkled eyes. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry** → `assets/portraits/ch5/char_ch5_oswin_angry.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: stubborn frown, white brows pulled together.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad** → `assets/portraits/ch5/char_ch5_oswin_sad.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: eyes lowered to his palm, mouth trembling slightly.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised** → `assets/portraits/ch5/char_ch5_oswin_surprised.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: blinking, white brows high.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy** → `assets/portraits/ch5/char_ch5_oswin_happy.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a warm wrinkled laugh, eyes closed to slits.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 5. Odalys

Gema 58, penyihir air, Willowmere. Warna kunci: #2F6E92 lake blue, #E8EEF2 mist white, #A8B4C0 silver grey, #1E2638 blue-black hair, #7A6450 willow wood.

### Odalys: sprite peta

Simpan → `assets/sprites/char_ch5_odalys_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 27-year-old human water mage, slender, pale cool skin, very long straight blue-black hair damp at the ends, heavy-lidded pale grey eyes with faint shadows of tiredness. Wearing a layered lake-blue robe whose hem fades to white like mist, a silver-grey sash, a short translucent white shoulder shawl, a silver drop-shaped hairpin and bare forearms with thin silver bracelets, soft grey shoes. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #2F6E92 lake blue, #E8EEF2 mist white, #A8B4C0 silver grey, #1E2638 blue-black hair, #7A6450 willow wood.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Odalys: sprite pertarungan

Simpan → `assets/sprites/char_ch5_odalys_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
The FIRST attached sheet is the character: keep the same face, hair, outfit, colors, proportions and pixel size. The SECOND attached sheet shows ONLY the battle layout, camera angle and pixel art style; nothing of the person in it remains.
CHARACTER: a 27-year-old human water mage, slender, pale cool skin, very long straight blue-black hair damp at the ends, heavy-lidded pale grey eyes with faint shadows of tiredness. Wearing a layered lake-blue robe whose hem fades to white like mist, a silver-grey sash, a short translucent white shoulder shawl, a silver drop-shaped hairpin and bare forearms with thin silver bracelets, soft grey shoes. No bright or saturated green anywhere on the figure.
WEAPON: one slim staff of pale twisted willow wood, as tall as she is, the top curling into a hook that holds one clear blue water stone. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #2F6E92 lake blue, #E8EEF2 mist white, #A8B4C0 silver grey, #1E2638 blue-black hair, #7A6450 willow wood.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: standing sideways facing left, the staff upright in her right hand, left palm open in front of her. Only a small breathing movement from cell to cell, the feet never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: draws the staff close to her chest, eyes closing.
Cell 6: raises the staff with both hands, sleeves falling back.
Cell 7: tilts the staff back over her shoulder, the stone brightens.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: begins to swing the staff forward.
Cell 10: HIT: the staff points straight to the left, arm stretched, the stone at its brightest.
Cell 11: holds the pose, hair and shawl blown backward to the right.
Cell 12: lowers the staff, breathing out, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Odalys: potret

Simpan → `assets/portraits/ch5/char_ch5_odalys_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
If a sprite sheet of this character is attached, keep the same face, hair, outfit and colors. If a second portrait is attached, use it ONLY for painting style, framing and background; nothing of the person in it remains.
CHARACTER: a 27-year-old human water mage, slender, pale cool skin, very long straight blue-black hair damp at the ends, heavy-lidded pale grey eyes with faint shadows of tiredness. Wearing a layered lake-blue robe whose hem fades to white like mist, a silver-grey sash, a short translucent white shoulder shawl, a silver drop-shaped hairpin and bare forearms with thin silver bracelets, soft grey shoes. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #2F6E92 lake blue, #E8EEF2 mist white, #A8B4C0 silver grey, #1E2638 blue-black hair, #7A6450 willow wood.
EXPRESSION: quiet and sleepy calm, distant look. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry** → `assets/portraits/ch5/char_ch5_odalys_angry.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: cold stare, brows low, chin down.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad** → `assets/portraits/ch5/char_ch5_odalys_sad.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: eyes half closed, exhausted sorrow.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised** → `assets/portraits/ch5/char_ch5_odalys_surprised.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: eyes open wide for once, lips parted.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy** → `assets/portraits/ch5/char_ch5_odalys_happy.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a faint soft smile like after rain.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 6. Linnea

Gema 59, pencatat monster, Willowmere. Warna kunci: #3E4A78 indigo, #C0943C mustard, #ECE6DA white, #6A4630 book leather, #8A7462 ash-brown hair.

### Linnea: sprite peta

Simpan → `assets/sprites/char_ch5_linnea_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 24-year-old human monster chronicler, thin and quick, light skin with a small old bite scar on the left hand, wavy ash-brown hair cut to the jaw with a quill stuck in it, large round glasses, excited blue-violet eyes. Wearing a dark indigo cape over a mustard waistcoat and a white shirt with ink spots, knee-length brown breeches, long striped socks, boots, and a thick leather-bound book chained to her belt with small monster fangs on the cover. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #3E4A78 indigo, #C0943C mustard, #ECE6DA white, #6A4630 book leather, #8A7462 ash-brown hair.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Linnea: potret

Simpan → `assets/portraits/ch5/char_ch5_linnea_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
If a sprite sheet of this character is attached, keep the same face, hair, outfit and colors. If a second portrait is attached, use it ONLY for painting style, framing and background; nothing of the person in it remains.
CHARACTER: a 24-year-old human monster chronicler, thin and quick, light skin with a small old bite scar on the left hand, wavy ash-brown hair cut to the jaw with a quill stuck in it, large round glasses, excited blue-violet eyes. Wearing a dark indigo cape over a mustard waistcoat and a white shirt with ink spots, knee-length brown breeches, long striped socks, boots, and a thick leather-bound book chained to her belt with small monster fangs on the cover. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #3E4A78 indigo, #C0943C mustard, #ECE6DA white, #6A4630 book leather, #8A7462 ash-brown hair.
EXPRESSION: curious stare through the glasses, pen-ready look. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry** → `assets/portraits/ch5/char_ch5_linnea_angry.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: glasses slightly slipped, brows down, indignant.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad** → `assets/portraits/ch5/char_ch5_linnea_sad.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: shoulders low, glasses hiding half of the wet eyes.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised** → `assets/portraits/ch5/char_ch5_linnea_surprised.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: eyes enormous behind the glasses, delighted shock.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy** → `assets/portraits/ch5/char_ch5_linnea_happy.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a wide breathless smile, cheeks pink.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 7. Zahra

Gema 60, pedang kembar, Dustmarch. Warna kunci: #B8442E rust crimson, #2A2226 black, #D8B888 sand, #C07A44 copper, #E08A3C orange cloth.

> Sprite yang sama dipakai untuk duelnya (`enemy_ch5_zahra_duel`), jadi tidak ada gambar musuh tersendiri.

### Zahra: sprite peta

Simpan → `assets/sprites/char_ch5_zahra_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 23-year-old human desert fighter, lithe and fast, dark brown skin, long black hair in many thin braids tied high with a red cord, fierce golden-brown eyes with black kohl. Wearing a short crimson-rust wrap jacket closed over the chest, a black high-necked top, a wide sash of torn caravan cloth in sand and orange, loose dark trousers tucked into tall soft boots, copper arm rings, and a sand-coloured scarf around the neck. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #B8442E rust crimson, #2A2226 black, #D8B888 sand, #C07A44 copper, #E08A3C orange cloth.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Zahra: sprite pertarungan

Simpan → `assets/sprites/char_ch5_zahra_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
The FIRST attached sheet is the character: keep the same face, hair, outfit, colors, proportions and pixel size. The SECOND attached sheet shows ONLY the battle layout, camera angle and pixel art style; nothing of the person in it remains.
CHARACTER: a 23-year-old human desert fighter, lithe and fast, dark brown skin, long black hair in many thin braids tied high with a red cord, fierce golden-brown eyes with black kohl. Wearing a short crimson-rust wrap jacket closed over the chest, a black high-necked top, a wide sash of torn caravan cloth in sand and orange, loose dark trousers tucked into tall soft boots, copper arm rings, and a sand-coloured scarf around the neck. No bright or saturated green anywhere on the figure.
WEAPON: two matching short curved sabres, slim bright steel, copper guards, red cord on the grips, one in each hand, each blade as long as her forearm and hand. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #B8442E rust crimson, #2A2226 black, #D8B888 sand, #C07A44 copper, #E08A3C orange cloth.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: low sideways crouch facing left, one blade forward at chest height, the other held back beside the hip. Only a small breathing movement from cell to cell, the feet never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: crosses both blades in front of her chest.
Cell 6: coils back on the right leg, both blades behind.
Cell 7: dashes forward, body almost horizontal, blades trailing.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: first blade begins to cut upward.
Cell 10: HIT: both blades cross in an X in front of her at full reach to the left.
Cell 11: second blade carries through, body half turned but still facing left.
Cell 12: slides to a stop, one hand near the ground, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Zahra: potret

Simpan → `assets/portraits/ch5/char_ch5_zahra_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
If a sprite sheet of this character is attached, keep the same face, hair, outfit and colors. If a second portrait is attached, use it ONLY for painting style, framing and background; nothing of the person in it remains.
CHARACTER: a 23-year-old human desert fighter, lithe and fast, dark brown skin, long black hair in many thin braids tied high with a red cord, fierce golden-brown eyes with black kohl. Wearing a short crimson-rust wrap jacket closed over the chest, a black high-necked top, a wide sash of torn caravan cloth in sand and orange, loose dark trousers tucked into tall soft boots, copper arm rings, and a sand-coloured scarf around the neck. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #B8442E rust crimson, #2A2226 black, #D8B888 sand, #C07A44 copper, #E08A3C orange cloth.
EXPRESSION: wary sideways look, chin down behind the scarf. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry** → `assets/portraits/ch5/char_ch5_zahra_angry.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: burning glare, teeth showing slightly.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad** → `assets/portraits/ch5/char_ch5_zahra_sad.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: eyes on an old memory, lips pressed.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised** → `assets/portraits/ch5/char_ch5_zahra_surprised.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: brows shot up, scarf slipping.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy** → `assets/portraits/ch5/char_ch5_zahra_happy.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a quick cocky grin with one raised corner.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 8. Nahla

Gema 19, penjaga Batu Jalan, Dustmarch. Warna kunci: #5A3E8E violet, #C8CCDC silver, #D0B48A sand, #8AA8E0 stone light, #241E2A black hair.

### Nahla: sprite peta

Simpan → `assets/sprites/char_ch5_nahla_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 46-year-old human waystone keeper, tall and calm, deep brown skin, black hair with one broad silver streak wrapped in a violet head cloth, piercing dark eyes, thin silver markings like star lines on the temples. Wearing a deep violet desert robe with a silver constellation hem, a sand-coloured mantle, many small stone charms on cords around the neck, and sandals. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #5A3E8E violet, #C8CCDC silver, #D0B48A sand, #8AA8E0 stone light, #241E2A black hair.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Nahla: potret

Simpan → `assets/portraits/ch5/char_ch5_nahla_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
If a sprite sheet of this character is attached, keep the same face, hair, outfit and colors. If a second portrait is attached, use it ONLY for painting style, framing and background; nothing of the person in it remains.
CHARACTER: a 46-year-old human waystone keeper, tall and calm, deep brown skin, black hair with one broad silver streak wrapped in a violet head cloth, piercing dark eyes, thin silver markings like star lines on the temples. Wearing a deep violet desert robe with a silver constellation hem, a sand-coloured mantle, many small stone charms on cords around the neck, and sandals. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #5A3E8E violet, #C8CCDC silver, #D0B48A sand, #8AA8E0 stone light, #241E2A black hair.
EXPRESSION: unreadable calm, eyes half lowered. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry** → `assets/portraits/ch5/char_ch5_nahla_angry.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: short hard look, as if about to throw a stone.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad** → `assets/portraits/ch5/char_ch5_nahla_sad.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: eyes closed, head bowed a little.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised** → `assets/portraits/ch5/char_ch5_nahla_surprised.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: one eyebrow up, eyes wide at a light.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy** → `assets/portraits/ch5/char_ch5_nahla_happy.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a small knowing smile.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 9. Sigrun

Gema 62, busur silang, Cinderhold. Warna kunci: #8E3432 wine red, #4A4C54 blackened steel, #6A4630 leather, #C0602E copper hair, #C8963C brass.

### Sigrun: sprite peta

Simpan → `assets/sprites/char_ch5_sigrun_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 41-year-old female dwarf siege archer, copper-red hair in one very thick braid wrapped around the neck like a scarf, light freckled skin, narrow steel-blue eyes, a strong jaw and no beard. Wearing a dark wine-red quilted jacket, a blackened steel chest plate with a hammer emblem, a leather quiver of short heavy bolts on the right hip, fingerless gloves, thick trousers and iron-toed boots. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #8E3432 wine red, #4A4C54 blackened steel, #6A4630 leather, #C0602E copper hair, #C8963C brass.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Sigrun: sprite pertarungan

Simpan → `assets/sprites/char_ch5_sigrun_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
The FIRST attached sheet is the character: keep the same face, hair, outfit, colors, proportions and pixel size. The SECOND attached sheet shows ONLY the battle layout, camera angle and pixel art style; nothing of the person in it remains.
CHARACTER: a 41-year-old female dwarf siege archer, copper-red hair in one very thick braid wrapped around the neck like a scarf, light freckled skin, narrow steel-blue eyes, a strong jaw and no beard. Wearing a dark wine-red quilted jacket, a blackened steel chest plate with a hammer emblem, a leather quiver of short heavy bolts on the right hip, fingerless gloves, thick trousers and iron-toed boots. No bright or saturated green anywhere on the figure.
WEAPON: one heavy clan crossbow of dark oak and black iron with brass rivets, short thick steel bow arms, small rows of engraved names on the stock, held with both hands. A bolt lies loaded in it. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #8E3432 wine red, #4A4C54 blackened steel, #6A4630 leather, #C0602E copper hair, #C8963C brass.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: feet wide, facing left, the crossbow held at chest height with both hands, pointing left. Only a small breathing movement from cell to cell, the feet never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: raises the crossbow to her shoulder.
Cell 6: closes one eye, leans into the stock, breath held.
Cell 7: plants the back foot, finger on the trigger.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: the bow arms tremble at full tension.
Cell 10: HIT: the string has just released, the bow arms spring forward, her shoulder jolts back, the bolt is already gone from the weapon.
Cell 11: recoil, the crossbow tilts slightly upward.
Cell 12: pulls the string back with a lever, loading a new bolt from the quiver, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 66% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Sigrun: potret

Simpan → `assets/portraits/ch5/char_ch5_sigrun_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
If a sprite sheet of this character is attached, keep the same face, hair, outfit and colors. If a second portrait is attached, use it ONLY for painting style, framing and background; nothing of the person in it remains.
CHARACTER: a 41-year-old female dwarf siege archer, copper-red hair in one very thick braid wrapped around the neck like a scarf, light freckled skin, narrow steel-blue eyes, a strong jaw and no beard. Wearing a dark wine-red quilted jacket, a blackened steel chest plate with a hammer emblem, a leather quiver of short heavy bolts on the right hip, fingerless gloves, thick trousers and iron-toed boots. Clearly a DWARF: broad face, strong nose, thick neck and very wide shoulders. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #8E3432 wine red, #4A4C54 blackened steel, #6A4630 leather, #C0602E copper hair, #C8963C brass.
EXPRESSION: silent focused stare, as if aiming. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry** → `assets/portraits/ch5/char_ch5_sigrun_angry.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: brows like a wall, nostrils flared.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad** → `assets/portraits/ch5/char_ch5_sigrun_sad.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: looking away, jaw working, a sister's guilt.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised** → `assets/portraits/ch5/char_ch5_sigrun_surprised.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: eyes suddenly round, mouth shut tight.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy** → `assets/portraits/ch5/char_ch5_sigrun_happy.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: the corner of the mouth lifts, eyes soften.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 10. Dagna

Gema 61, pemahat Rune, Cinderhold. Warna kunci: #6E4A86 muted purple, #7A7680 grey leather, #C8963C brass, #C8C4BC stone dust, #4A2E3A plum-brown hair.

### Dagna: sprite peta

Simpan → `assets/sprites/char_ch5_dagna_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 52-year-old female dwarf runesmith, dark plum-brown hair in a braided crown with a few stone beads, round tan face, attentive violet-grey eyes, a stone-listening horn made of brass hanging on the chest, no beard. Wearing a muted purple smock with rolled sleeves, a heavy grey leather apron with loops for fine chisels, pale stone dust on the arms, and thick boots. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #6E4A86 muted purple, #7A7680 grey leather, #C8963C brass, #C8C4BC stone dust, #4A2E3A plum-brown hair.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Dagna: potret

Simpan → `assets/portraits/ch5/char_ch5_dagna_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
If a sprite sheet of this character is attached, keep the same face, hair, outfit and colors. If a second portrait is attached, use it ONLY for painting style, framing and background; nothing of the person in it remains.
CHARACTER: a 52-year-old female dwarf runesmith, dark plum-brown hair in a braided crown with a few stone beads, round tan face, attentive violet-grey eyes, a stone-listening horn made of brass hanging on the chest, no beard. Wearing a muted purple smock with rolled sleeves, a heavy grey leather apron with loops for fine chisels, pale stone dust on the arms, and thick boots. Clearly a DWARF: broad face, strong nose, thick neck and very wide shoulders. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #6E4A86 muted purple, #7A7680 grey leather, #C8963C brass, #C8C4BC stone dust, #4A2E3A plum-brown hair.
EXPRESSION: head slightly tilted as if listening. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry** → `assets/portraits/ch5/char_ch5_dagna_angry.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: lips tight, brows low, a craftswoman insulted.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad** → `assets/portraits/ch5/char_ch5_dagna_sad.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: eyes lowered to a broken stone, soft frown.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised** → `assets/portraits/ch5/char_ch5_dagna_surprised.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: ears and brows up, hearing something impossible.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy** → `assets/portraits/ch5/char_ch5_dagna_happy.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a deep warm smile with round cheeks.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 11. Hargrim

Gema 17, tank, Deepanvil. Warna kunci: #4A5C78 steel blue, #8E929C worn steel, #8A8078 grey fur, #6A6E78 iron-grey beard, #5A4030 leather.

### Hargrim: sprite peta

Simpan → `assets/sprites/char_ch5_hargrim_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 58-year-old male dwarf oath keeper, massive and scarred, bald crown with long iron-grey hair at the sides, a huge iron-grey beard in one thick braid with eleven small iron rings, deep-set grey-blue eyes. Wearing dark steel-blue plate armour with worn edges, a grey fur collar, a broad belt with a cracked stone oath tablet, heavy gauntlets and iron boots. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #4A5C78 steel blue, #8E929C worn steel, #8A8078 grey fur, #6A6E78 iron-grey beard, #5A4030 leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Hargrim: sprite pertarungan

Simpan → `assets/sprites/char_ch5_hargrim_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
The FIRST attached sheet is the character: keep the same face, hair, outfit, colors, proportions and pixel size. The SECOND attached sheet shows ONLY the battle layout, camera angle and pixel art style; nothing of the person in it remains.
CHARACTER: a 58-year-old male dwarf oath keeper, massive and scarred, bald crown with long iron-grey hair at the sides, a huge iron-grey beard in one thick braid with eleven small iron rings, deep-set grey-blue eyes. Wearing dark steel-blue plate armour with worn edges, a grey fur collar, a broad belt with a cracked stone oath tablet, heavy gauntlets and iron boots. No bright or saturated green anywhere on the figure.
WEAPON: one huge two-handed war hammer, a square block head of dark steel with eleven tiny carved names and a brass band, a thick leather-wrapped shaft as long as his body height. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #4A5C78 steel blue, #8E929C worn steel, #8A8078 grey fur, #6A6E78 iron-grey beard, #5A4030 leather.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: wide planted feet facing left, the hammer held across the body with both hands, head of the hammer on the right side near the hip. Only a small breathing movement from cell to cell, the feet never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: drags the hammer head back to the right.
Cell 6: lifts the hammer with both arms over the right shoulder, chest open.
Cell 7: highest point, the hammer above and behind the head, one foot raised.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: steps forward heavily, the hammer starts to fall.
Cell 10: HIT: the hammer head is down in front of him on the left at foot level, body bent over it.
Cell 11: the body still pressed down, beard swinging forward.
Cell 12: levers the hammer up again with a grunt, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 66% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Hargrim: potret

Simpan → `assets/portraits/ch5/char_ch5_hargrim_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
If a sprite sheet of this character is attached, keep the same face, hair, outfit and colors. If a second portrait is attached, use it ONLY for painting style, framing and background; nothing of the person in it remains.
CHARACTER: a 58-year-old male dwarf oath keeper, massive and scarred, bald crown with long iron-grey hair at the sides, a huge iron-grey beard in one thick braid with eleven small iron rings, deep-set grey-blue eyes. Wearing dark steel-blue plate armour with worn edges, a grey fur collar, a broad belt with a cracked stone oath tablet, heavy gauntlets and iron boots. Clearly a DWARF: broad face, strong nose, thick neck and very wide shoulders. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #4A5C78 steel blue, #8E929C worn steel, #8A8078 grey fur, #6A6E78 iron-grey beard, #5A4030 leather.
EXPRESSION: heavy silent calm, eyes under deep brows. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry** → `assets/portraits/ch5/char_ch5_hargrim_angry.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: thunderous frown, beard bristling.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad** → `assets/portraits/ch5/char_ch5_hargrim_sad.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: eyes closed, head lowered over the beard.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised** → `assets/portraits/ch5/char_ch5_hargrim_surprised.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: heavy brows lifted, eyes visible for the first time.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy** → `assets/portraits/ch5/char_ch5_hargrim_happy.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a very small smile almost hidden in the beard.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 12. Gimble

Gema 63, pembuat lift, Deepanvil. Warna kunci: #B8702C copper brown, #D8B04A yellow, #C8963C brass, #7A7E88 chain iron, #D88A3C orange-blond hair.

### Gimble: sprite peta

Simpan → `assets/sprites/char_ch5_gimble_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 37-year-old male dwarf lift builder, wiry for a dwarf, wild orange-blond hair standing up, a short singed beard, soot on one cheek, over-confident bright hazel eyes, brass goggles on the forehead. Wearing a copper-brown work overall with many tool loops, a rolled yellow shirt, a coil of small chain over one shoulder, a brass gear pinned as a badge, one boot patched with a metal plate. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #B8702C copper brown, #D8B04A yellow, #C8963C brass, #7A7E88 chain iron, #D88A3C orange-blond hair.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Gimble: potret

Simpan → `assets/portraits/ch5/char_ch5_gimble_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
If a sprite sheet of this character is attached, keep the same face, hair, outfit and colors. If a second portrait is attached, use it ONLY for painting style, framing and background; nothing of the person in it remains.
CHARACTER: a 37-year-old male dwarf lift builder, wiry for a dwarf, wild orange-blond hair standing up, a short singed beard, soot on one cheek, over-confident bright hazel eyes, brass goggles on the forehead. Wearing a copper-brown work overall with many tool loops, a rolled yellow shirt, a coil of small chain over one shoulder, a brass gear pinned as a badge, one boot patched with a metal plate. Clearly a DWARF: broad face, strong nose, thick neck and very wide shoulders. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #B8702C copper brown, #D8B04A yellow, #C8963C brass, #7A7E88 chain iron, #D88A3C orange-blond hair.
EXPRESSION: proud grin of a man who is almost sure it will hold. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry** → `assets/portraits/ch5/char_ch5_gimble_angry.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: brows down, pointing chin, professional pride hurt.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad** → `assets/portraits/ch5/char_ch5_gimble_sad.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: goggles slipped low, shoulders sunk.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised** → `assets/portraits/ch5/char_ch5_gimble_surprised.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: hair even higher, eyes popping, frozen grin.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy** → `assets/portraits/ch5/char_ch5_gimble_happy.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a loud open laugh, one eye closed.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 13. Rafe

Gema 64, bekas perompak, Palmreach. Warna kunci: #96283A faded crimson, #ECE0C8 cream, #2E3A5A navy, #C8963C gold, #5A3E2C brown hair.

### Rafe: sprite peta

Simpan → `assets/sprites/char_ch5_rafe_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 36-year-old human former pirate captain, tall and loose-limbed, tanned skin, shoulder-length dark brown wavy hair with sun-bleached ends and one shell bead, stubble, laughing sea-grey eyes, a small gold ring in the left ear. Wearing an open faded crimson long coat with rolled sleeves over a cream shirt buttoned to the chest, a wide navy sash, rope bracelets, dark trousers and folded-down boots. He wears no hat. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #96283A faded crimson, #ECE0C8 cream, #2E3A5A navy, #C8963C gold, #5A3E2C brown hair.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Rafe: sprite pertarungan

Simpan → `assets/sprites/char_ch5_rafe_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
The FIRST attached sheet is the character: keep the same face, hair, outfit, colors, proportions and pixel size. The SECOND attached sheet shows ONLY the battle layout, camera angle and pixel art style; nothing of the person in it remains.
CHARACTER: a 36-year-old human former pirate captain, tall and loose-limbed, tanned skin, shoulder-length dark brown wavy hair with sun-bleached ends and one shell bead, stubble, laughing sea-grey eyes, a small gold ring in the left ear. Wearing an open faded crimson long coat with rolled sleeves over a cream shirt buttoned to the chest, a wide navy sash, rope bracelets, dark trousers and folded-down boots. He wears no hat. No bright or saturated green anywhere on the figure.
WEAPON: one long spear with a boat-hook head: a straight steel point and one backward curving hook, a sea-worn dark wooden shaft wrapped with rope, no longer than he is tall. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #96283A faded crimson, #ECE0C8 cream, #2E3A5A navy, #C8963C gold, #5A3E2C brown hair.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: loose sideways stance facing left, the spear held low with both hands, the point toward the left at waist height. Only a small breathing movement from cell to cell, the feet never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: twirls the shaft back under his right arm.
Cell 6: leans back on the rear foot, the hook drawn behind the hip.
Cell 7: skips forward on the left foot.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: both arms start to thrust.
Cell 10: HIT: full thrust to the left, the spear point at the farthest reach, coat flying back.
Cell 11: turns the wrist, the hook catches.
Cell 12: yanks the spear back sharply with both hands, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Rafe: potret

Simpan → `assets/portraits/ch5/char_ch5_rafe_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
If a sprite sheet of this character is attached, keep the same face, hair, outfit and colors. If a second portrait is attached, use it ONLY for painting style, framing and background; nothing of the person in it remains.
CHARACTER: a 36-year-old human former pirate captain, tall and loose-limbed, tanned skin, shoulder-length dark brown wavy hair with sun-bleached ends and one shell bead, stubble, laughing sea-grey eyes, a small gold ring in the left ear. Wearing an open faded crimson long coat with rolled sleeves over a cream shirt buttoned to the chest, a wide navy sash, rope bracelets, dark trousers and folded-down boots. He wears no hat. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #96283A faded crimson, #ECE0C8 cream, #2E3A5A navy, #C8963C gold, #5A3E2C brown hair.
EXPRESSION: relaxed half smile, one brow raised. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry** → `assets/portraits/ch5/char_ch5_rafe_angry.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: the smile gone, hard level eyes.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad** → `assets/portraits/ch5/char_ch5_rafe_sad.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: gaze out to sea, tired grin fading.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised** → `assets/portraits/ch5/char_ch5_rafe_surprised.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: eyebrows high, caught with a lie.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy** → `assets/portraits/ch5/char_ch5_rafe_happy.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a full careless pirate grin.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 14. Jossa

Gema 65, kepala dapur, Palmreach. Warna kunci: #CC662A orange terracotta, #ECE0C8 cream, #A83226 chilli red, #8A6240 wood, #2E2624 dark hair.

### Jossa: sprite peta

Simpan → `assets/sprites/char_ch5_jossa_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 49-year-old human head cook, big, strong and motherly, dark tanned skin, greying black curls under an orange head cloth, warm deep brown eyes, a burn mark on one forearm. Wearing an orange-terracotta dress with rolled sleeves, a large cream apron with honest sauce stains, a rope belt with a huge wooden ladle hanging from it, a string of dried chillies, and flat sandals. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #CC662A orange terracotta, #ECE0C8 cream, #A83226 chilli red, #8A6240 wood, #2E2624 dark hair.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Jossa: potret

Simpan → `assets/portraits/ch5/char_ch5_jossa_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
If a sprite sheet of this character is attached, keep the same face, hair, outfit and colors. If a second portrait is attached, use it ONLY for painting style, framing and background; nothing of the person in it remains.
CHARACTER: a 49-year-old human head cook, big, strong and motherly, dark tanned skin, greying black curls under an orange head cloth, warm deep brown eyes, a burn mark on one forearm. Wearing an orange-terracotta dress with rolled sleeves, a large cream apron with honest sauce stains, a rope belt with a huge wooden ladle hanging from it, a string of dried chillies, and flat sandals. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #CC662A orange terracotta, #ECE0C8 cream, #A83226 chilli red, #8A6240 wood, #2E2624 dark hair.
EXPRESSION: hands-on-hips confidence, kind firm eyes. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry** → `assets/portraits/ch5/char_ch5_jossa_angry.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: the kitchen boss glare, chin forward.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad** → `assets/portraits/ch5/char_ch5_jossa_sad.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: soft wet eyes, lips pressed together.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised** → `assets/portraits/ch5/char_ch5_jossa_surprised.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: mouth open, brows up, somebody refused soup.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy** → `assets/portraits/ch5/char_ch5_jossa_happy.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a big generous laugh.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 15. Maelis

Guru desa Willowmere, belum punya nomor Gema. Warna kunci: #4A6C76 grey teal, #2E3A5E dark blue, #F0ECE4 white, #8A6A4A ruler wood, #232A48 ink-blue hair.

> ID sprite dan potretnya berbeda: spritenya `npc_ch5_willow_maelis`, potretnya `char_ch5_maelis`. Jangan menggambar cincin, mahkota, atau lambang kerajaan, karena jati dirinya baru terbuka di Palmreach.

### Maelis: sprite peta

Simpan → `assets/sprites/npc_ch5_willow_maelis_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 24-year-old human village schoolteacher, graceful upright posture, fair skin, long dark ink-blue hair tied low with a plain ribbon, thoughtful deep violet eyes, chalk dust on the fingertips. Wearing a simple grey-teal wool dress with a white collar, a dark blue short cape, a thin plain cord around the neck that disappears under the collar, a wooden ruler tucked in the belt, and simple grey shoes. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #4A6C76 grey teal, #2E3A5E dark blue, #F0ECE4 white, #8A6A4A ruler wood, #232A48 ink-blue hair.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Maelis: potret

Simpan → `assets/portraits/ch5/char_ch5_maelis_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
If a sprite sheet of this character is attached, keep the same face, hair, outfit and colors. If a second portrait is attached, use it ONLY for painting style, framing and background; nothing of the person in it remains.
CHARACTER: a 24-year-old human village schoolteacher, graceful upright posture, fair skin, long dark ink-blue hair tied low with a plain ribbon, thoughtful deep violet eyes, chalk dust on the fingertips. Wearing a simple grey-teal wool dress with a white collar, a dark blue short cape, a thin plain cord around the neck that disappears under the collar, a wooden ruler tucked in the belt, and simple grey shoes. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #4A6C76 grey teal, #2E3A5E dark blue, #F0ECE4 white, #8A6A4A ruler wood, #232A48 ink-blue hair.
EXPRESSION: composed and gentle, a teacher's patient eyes. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry** → `assets/portraits/ch5/char_ch5_maelis_angry.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: quiet authority, chin raised, cold clear stare.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad** → `assets/portraits/ch5/char_ch5_maelis_sad.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: eyes lowered, holding back a confession.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised** → `assets/portraits/ch5/char_ch5_maelis_surprised.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: breath caught, eyes wide, one step from fleeing.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy** → `assets/portraits/ch5/char_ch5_maelis_happy.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a bright unguarded smile.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 16. Varek

Gema 18, bekas ksatria Zepharion, Ravenholt. Warna kunci: #2C465E slate blue, #7E8896 worn steel, #2E2E36 charcoal, #5A4030 leather, #1E1C22 near-black hair.

### Varek: sprite peta

Simpan → `assets/sprites/char_ch5_varek_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 33-year-old human turncoat knight, athletic, light olive skin, short messy near-black hair, dark stubble, tired steel-blue eyes, a thin fresh scar on the left cheek, faint prison pallor. Wearing dark slate-blue knight armour with the insignia scraped off the breastplate leaving a bright scratched patch, a torn charcoal half cape on the right shoulder, dark gloves, plain sword belt, black trousers and steel-capped boots. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #2C465E slate blue, #7E8896 worn steel, #2E2E36 charcoal, #5A4030 leather, #1E1C22 near-black hair.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Varek: sprite pertarungan

Simpan → `assets/sprites/char_ch5_varek_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
The FIRST attached sheet is the character: keep the same face, hair, outfit, colors, proportions and pixel size. The SECOND attached sheet shows ONLY the battle layout, camera angle and pixel art style; nothing of the person in it remains.
CHARACTER: a 33-year-old human turncoat knight, athletic, light olive skin, short messy near-black hair, dark stubble, tired steel-blue eyes, a thin fresh scar on the left cheek, faint prison pallor. Wearing dark slate-blue knight armour with the insignia scraped off the breastplate leaving a bright scratched patch, a torn charcoal half cape on the right shoulder, dark gloves, plain sword belt, black trousers and steel-capped boots. No bright or saturated green anywhere on the figure.
WEAPON: one plain one-handed barracks sword, straight double-edged grey steel, simple cross guard, dark leather grip, blade as long as his leg; the other hand is empty. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #2C465E slate blue, #7E8896 worn steel, #2E2E36 charcoal, #5A4030 leather, #1E1C22 near-black hair.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: disciplined sideways guard facing left, sword held forward at chest height, empty left hand behind the hip. Only a small breathing movement from cell to cell, the feet never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: draws the sword back beside the right ear.
Cell 6: weight on the back foot, shoulders turned.
Cell 7: quick lunge step with the leading foot.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: the arm uncoils, the blade starts forward.
Cell 10: HIT: a clean cut at full arm's length to the left, front knee deeply bent.
Cell 11: blade passes low in front, half cape swinging.
Cell 12: brings the sword up into guard while stepping back, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Varek: potret

Simpan → `assets/portraits/ch5/char_ch5_varek_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
If a sprite sheet of this character is attached, keep the same face, hair, outfit and colors. If a second portrait is attached, use it ONLY for painting style, framing and background; nothing of the person in it remains.
CHARACTER: a 33-year-old human turncoat knight, athletic, light olive skin, short messy near-black hair, dark stubble, tired steel-blue eyes, a thin fresh scar on the left cheek, faint prison pallor. Wearing dark slate-blue knight armour with the insignia scraped off the breastplate leaving a bright scratched patch, a torn charcoal half cape on the right shoulder, dark gloves, plain sword belt, black trousers and steel-capped boots. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #2C465E slate blue, #7E8896 worn steel, #2E2E36 charcoal, #5A4030 leather, #1E1C22 near-black hair.
EXPRESSION: dry, tired, slightly ironic look. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry** → `assets/portraits/ch5/char_ch5_varek_angry.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: cold anger, eyes narrowed, jaw set.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad** → `assets/portraits/ch5/char_ch5_varek_sad.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: eyes down, old shame.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised** → `assets/portraits/ch5/char_ch5_varek_surprised.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: brows raised, guard down for one second.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy** → `assets/portraits/ch5/char_ch5_varek_happy.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a short crooked smile, one side only.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## Empat arah lain

Berlaku untuk semua karakter. Lampirkan `{id}_overworld_sheet.jpeg` yang sudah jadi; tidak ada yang perlu diganti di dalam promptnya.

**frontleft** → simpan `{id}_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter front view turned 45 degrees to the LEFT: face and chest are visible, pointing to the lower-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

**left** → simpan `{id}_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: exact side profile facing LEFT: only one side of the face is visible.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

**backleft** → simpan `{id}_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter back view turned 45 degrees to the LEFT: mostly the back, with a sliver of the cheek on the left side, pointing to the upper-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

**back** → simpan `{id}_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: straight back view: the face is not visible at all.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

## Perbaikan

### Bila kisi meleset

```text
Keep the exact same design, colors and pixel art style. Redraw it as a strict 4 columns x 3 rows grid of 12 equal square cells on a flat solid #00FF00 background, 4:3 landscape. Every cell shows the same figure at the same scale, facing the same direction as before, feet on the same baseline, with empty margin on every side. Keep the pose order of the 12 cells. Nothing crosses a cell border.
```

### Negative prompt

Untuk alat yang punya kolom negative prompt (Leonardo AI):

```text
text, letters, numbers, watermark, logo, grid lines, cell borders, frame, cast shadow, drop shadow, ground, floor, scenery, gradient background, checkerboard, glow on background, green clothing, green glow, facing right, extra limbs, extra fingers, duplicate character, cropped body, cropped weapon, inconsistent scale, detached particles, blurry, 3D render, photorealistic
```

## Memasang ke game

1. Simpan semua gambar mentah `.jpeg` langsung di `assets/sprites/`. Folder `assets/sprites/ch5/` tidak dibaca skripnya.
2. Potong dan bersihkan latarnya:

   ```
   python tools/build_sprite_sheets.py --only char_ch5_ npc_ch5_willow_maelis
   ```

3. Data game masih menunjuk ke gambar pengganti di `assets/sprites/ch5/npc/`. Arahkan ke gambar baru dengan skrip ini, yang aman dijalankan berulang kali:

```python
# Jalankan dari folder proyek. Hanya mengubah tokoh yang gambar mentahnya sudah ada.
import json
import re
from pathlib import Path
S = Path("assets/sprites")
RES = "res://assets/sprites/"
# ID data yang nama gambarnya berbeda.
ART = {"char_ch5_maelis": "npc_ch5_willow_maelis"}
ENTRY = re.compile(r'("id": "(\w+_ch5_\w+)"(?:(?!"id":).)*?\n( *)"assets": )(\{.*?\})', re.S)

def switch(match):
    head, who, indent, block = match.groups()
    assets = json.loads(block)
    art = ART.get(who, who)
    if (S / f"{art}_overworld_sheet.jpeg").exists():
        assets["overworld_sprite"] = f"{RES}{art}_overworld_sheet.png"
        assets["sprite_sheet"] = f"{RES}{art}_sheet.png"
    if (S / f"{art}_battle_sheet.jpeg").exists():
        assets["battle_sheet"] = f"{RES}{art}_battle_sheet.png"
    if assets == json.loads(block):
        return match.group(0)
    return head + json.dumps(assets, ensure_ascii=False, indent=2).replace("\n", "\n" + indent)

for name in ("characters", "npcs", "monsters"):
    path = Path(f"data/json/{name}.json")
    old = path.read_bytes().decode("utf-8")
    if name == "monsters":  # musuh duel Zahra memakai gambar Zahra
        new = old
        for tail, raw in (("sheet", "overworld_sheet"), ("battle_sheet", "battle_sheet")):
            if (S / f"char_ch5_zahra_{raw}.jpeg").exists():
                new = new.replace(f"{RES}ch5/npc/char_ch5_zahra_{tail}.png", f"{RES}char_ch5_zahra_{tail}.png")
    else:
        new = ENTRY.sub(switch, old)
    json.loads(new)
    if new != old:
        path.write_bytes(new.encode("utf-8"))
        print("diubah:", path)
```

4. Lengkapi sisanya, lalu buka Godot supaya gambarnya diimpor:

   ```
   python tools/build_placeholder_sprites.py
   python tools/build_sprite_faces.py
   ```

   Bila arah lain belum dibuat, langkah ini meminjam arah terdekat, jadi tokoh yang baru punya gambar depan sudah bisa dipakai.
5. Potret langsung terbaca dari `assets/portraits/ch5/` tanpa mengubah data. Ekspresi yang belum ada memakai `neutral`.
