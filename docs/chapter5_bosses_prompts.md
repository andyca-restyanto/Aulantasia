# Master Prompt Visual: Bos dan Musuh Chapter 5

Yang tersisa hanya potret opsional empat bos yang berbicara. Semua sprite pertarungannya sudah jadi, jadi promptnya dihapus. Karakter ada di [chapter5_characters_prompts.md](chapter5_characters_prompts.md), NPC di [chapter5_npcs_prompts.md](chapter5_npcs_prompts.md).

## Daftar isi

- [Status](#status)
- [Cara pakai](#cara-pakai)
- [1. Komandan Brusk](#1-komandan-brusk)
- [2. Thane Morgrund](#2-thane-morgrund)
- [3. Laksamana Drusk](#3-laksamana-drusk)
- [4. Marsekal Oriane Drace](#4-marsekal-oriane-drace)
- [Perbaikan](#perbaikan)
- [Memasang ke game](#memasang-ke-game)

## Status

| Bos atau musuh | ID | Tempat | Skala di arena | Gambar |
|---|---|---|---|---|
| Komandan Brusk | `boss_ch5_brusk` | Bendungan Kayu Hanyut (5.1.7) | 1,0 | sudah jadi |
| Penuai Besi | `boss_ch5_iron_reaper` | Lumbung Bawah Tanah (5.2.7) | 1,7 | sudah jadi |
| Induk Akar Busuk | `boss_ch5_rotroot` | Akar Willow Tua (5.3.7) | 2,6 | sudah jadi |
| Penjaga Bara | `boss_ch5_ember_warden` | Tungku Purba (5.5.7) | 1,8 | sudah jadi |
| Thane Morgrund | `boss_ch5_morgrund` | Lorong Seribu Palu (5.6.7) | 1,15 | sudah jadi |
| Laksamana Drusk | `boss_ch5_drusk` | Galangan Karang (5.7.7) | 1,15 | sudah jadi |
| Marsekal Oriane Drace | `boss_ch5_drace` | Benteng Gagak (5.8.7) | 1,15 | sudah jadi |
| Gagak Perang | `mon_ch5_war_raven` | musuh biasa, Ravenholt dan Benteng Gagak | 1,1 | sudah jadi |
| Penjaga Benteng | `mon_ch5_keep_guard` | musuh biasa, Benteng Gagak | 1,0 | sudah jadi |
| Inkuisitor Malakor | `boss_ch5_malakor` | Reruntuhan Batu Jalan (5.4.7) | 1,0 | sudah ada, memakai `enemy_inquisitor_malakor_sheet.png` |
| Zahra (duel) | `enemy_ch5_zahra_duel` | Dustmarch (5.4.5) | 1,0 | ikut sprite Zahra di berkas karakter |

## Cara pakai

Lampirkan sprite pertarungan bosnya sebagai acuan wajah, lalu pakai prompt potretnya. Untuk ekspresi lain, lampirkan potret neutral yang sudah jadi.

## 1. Komandan Brusk

Mengaku sungainya mampet karena badai, padahal ia yang menebang kayunya. Ia memanggil penjaga gerbang di tengah pertarungan.

Warna kunci: #6E5432 mud brown, #7E8490 dented iron, #A83A2E dark red trim, #C8963C brass key, #8A7A66 grey-brown hair.

### Komandan Brusk: potret (opsional)

Simpan → `assets/portraits/ch5/boss_ch5_brusk_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
If a sprite sheet of this character is attached, keep the same face, hair, outfit and colors. If a second portrait is attached, use it ONLY for painting style, framing and background; nothing of the person in it remains.
CHARACTER: a 48-year-old human gate commander, thick-necked and heavy, a red weathered face, short grey-brown hair, a big drooping moustache, small restless eyes, no helmet. Wearing a mud-brown officer coat over a dented iron breastplate, a wide belt with one oversized iron gate key, tall boots wet and splashed with river mud, wood chips caught on the sleeves. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #6E5432 mud brown, #7E8490 dented iron, #A83A2E dark red trim, #C8963C brass key, #8A7A66 grey-brown hair.
EXPRESSION: false official calm, eyes sliding to the side. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry** → `assets/portraits/ch5/boss_ch5_brusk_angry.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: shouting, face dark red, moustache bristling.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad** → `assets/portraits/ch5/boss_ch5_brusk_sad.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: defeated, sweaty, eyes on the ground.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised** → `assets/portraits/ch5/boss_ch5_brusk_surprised.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: caught lying, eyes wide, moustache lifted.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy** → `assets/portraits/ch5/boss_ch5_brusk_happy.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a smug narrow smile.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 2. Thane Morgrund

Orang yang sama dengan `npc_ch5_deep_morgrund` di berkas NPC, sekarang di dalam baju uap leluhur. Buat NPC-nya dulu, lalu lampirkan sebagai acuan wajah. Baju uapnya pecah di tengah pertarungan, tetapi game tidak butuh gambar versi pecah.

Warna kunci: #4A4C58 dark iron, #C8963C brass, #6A4E96 royal violet, #ECE8E4 white beard, #C8A03C gold.

### Thane Morgrund: potret (opsional)

Simpan → `assets/portraits/ch5/boss_ch5_morgrund_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
If a sprite sheet of this character is attached, keep the same face, hair, outfit and colors. If a second portrait is attached, use it ONLY for painting style, framing and background; nothing of the person in it remains.
CHARACTER: a 91-year-old male dwarf Thane inside ancestral steam armour, short and extremely broad, his bare head visible above the collar: very long white beard with gold rings lying over the chest plate, heavy white brows, hard pale eyes, iron crown band. The armour is massive dark iron and brass with a round pressure gauge on the chest, two short steam pipes on the back, thick piston joints and torn royal violet cloth hanging from the belt. Clearly a DWARF: broad face, strong nose, thick neck and very wide shoulders. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #4A4C58 dark iron, #C8963C brass, #6A4E96 royal violet, #ECE8E4 white beard, #C8A03C gold.
EXPRESSION: false hospitality, a smile that never reaches the eyes. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry** → `assets/portraits/ch5/boss_ch5_morgrund_angry.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: ancient fury, teeth bared in the white beard.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad** → `assets/portraits/ch5/boss_ch5_morgrund_sad.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: the pride has broken, eyes on eleven names.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised** → `assets/portraits/ch5/boss_ch5_morgrund_surprised.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: brows high, he did not expect to be found out.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy** → `assets/portraits/ch5/boss_ch5_morgrund_happy.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a warm host's smile, a little too wide.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 3. Laksamana Drusk

Laksamana enam kapal hitam. Jangan disamakan dengan Drace: ia lebih tua, berkulit terbakar matahari, dan bersenjata jangkar.

Warna kunci: #6E1E30 dark wine red, #24222A black, #A8AEB8 tarnished silver, #6E7682 shark grey, #8E9098 steel-grey hair.

### Laksamana Drusk: potret (opsional)

Simpan → `assets/portraits/ch5/boss_ch5_drusk_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
If a sprite sheet of this character is attached, keep the same face, hair, outfit and colors. If a second portrait is attached, use it ONLY for painting style, framing and background; nothing of the person in it remains.
CHARACTER: a 55-year-old human male fleet admiral, tall and iron-hard, wind-burnt skin, close-cropped steel-grey hair, a short square grey beard, a black eyepatch over the right eye and one cold pale eye. Wearing a long dark wine-red admiral coat with black lapels and tarnished silver braid, a sharkskin-grey sash, a steel gorget with a small anchor, black gloves and tall sea boots crusted with salt. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #6E1E30 dark wine red, #24222A black, #A8AEB8 tarnished silver, #6E7682 shark grey, #8E9098 steel-grey hair.
EXPRESSION: frozen discipline, one pale eye staring. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry** → `assets/portraits/ch5/boss_ch5_drusk_angry.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: a quiet deadly anger, lips barely moving.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad** → `assets/portraits/ch5/boss_ch5_drusk_sad.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: looking away at his lost ships.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised** → `assets/portraits/ch5/boss_ch5_drusk_surprised.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: the single eye wide, mouth tight.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy** → `assets/portraits/ch5/boss_ch5_drusk_happy.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a thin humourless smile.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 4. Marsekal Oriane Drace

Bos utama Chapter 5 dan yang paling banyak berbicara, jadi kerjakan paling dulu. Di fase kedua pola serangannya berubah, tetapi gambarnya tetap satu.

Warna kunci: #8E2438 deep crimson, #1E1C24 black steel, #C8CCD4 silver, #F0ECE8 white, #2A2630 ash-black hair.

### Marsekal Oriane Drace: potret (opsional)

Simpan → `assets/portraits/ch5/boss_ch5_drace_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
If a sprite sheet of this character is attached, keep the same face, hair, outfit and colors. If a second portrait is attached, use it ONLY for painting style, framing and background; nothing of the person in it remains.
CHARACTER: a 42-year-old human woman, supreme marshal of an occupation army, tall, straight-backed and severe, pale skin, ash-black hair pulled into a tight low knot with one white streak at the left temple, sharp dark red-brown eyes, a thin scar through the left eyebrow. Bare head, no helmet. Wearing a fitted deep crimson marshal coat with a high black collar and silver raven clasps, a polished black steel breastplate and shoulder guards shaped like folded raven wings, a long black half cape lined with crimson, white gloves and black riding boots. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #8E2438 deep crimson, #1E1C24 black steel, #C8CCD4 silver, #F0ECE8 white, #2A2630 ash-black hair.
EXPRESSION: absolute composure, measuring eyes. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry** → `assets/portraits/ch5/boss_ch5_drace_angry.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: controlled fury, brows sharply down, lips tight.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad** → `assets/portraits/ch5/boss_ch5_drace_sad.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: for the first time tired, eyes lowered, chin still high.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised** → `assets/portraits/ch5/boss_ch5_drace_surprised.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: one brow up, lips just parted.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy** → `assets/portraits/ch5/boss_ch5_drace_happy.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a cold, elegant, superior smile.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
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

1. Simpan gambar mentah `.jpeg` di `assets/sprites/`, lalu jalankan:

   ```
   python tools/build_sprite_sheets.py --only boss_ch5_ mon_ch5_
   python tools/build_placeholder_sprites.py
   ```

2. Buka Godot supaya gambarnya diimpor. Data game sudah menunjuk ke nama file ini, jadi tidak ada JSON yang perlu diubah.

**Jangan menjalankan `tools/recolor_ch5_npcs.py` untuk bos yang gambarnya sudah asli.** Skrip itu menulis ke nama file yang sama dan akan menimpanya. Bila terlanjur, jalankan lagi langkah 1.

Potret bos **belum akan terlihat di game**: kotak dialog hanya menampilkan potret tokoh yang terdaftar di `characters.json`, sedangkan bos ada di `monsters.json`. Kerjakan potretnya hanya bila tampilan itu nanti ditambahkan.
