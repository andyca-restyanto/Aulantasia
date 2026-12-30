# Prompt Visual: NPC Chapter 6

Prompt sprite peta untuk 25 NPC Chapter 6. Semuanya sekarang memakai gambar pinjaman atau warna ulang warga lain. Berkas lain: [Rekrutan](chapter6_characters_prompts.md) · [NPC](chapter6_npcs_prompts.md) · [Monster](chapter6_monsters_prompts.md) · [Bos](chapter6_bosses_prompts.md).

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
| ★ | Pak Ruben | `npc_ch6_ruben` | Valenport dan Solis-Acre | Petani yang tanahnya diambil | 2 | Manusia |
| ★ | Notaris Kemp | `npc_ch6_kemp` | Solis-Acre | Bekas notaris Corvus, pemalsu surat tanah | 2 | Manusia |
|  | Tukang Pukul | `npc_ch6_thug` | Solis-Acre | Orang bayaran Kemp | 2 | Manusia |
| ★ | Lutz | `npc_ch6_lutz` | Gildencross | Mata-mata Zepharion yang menyamar sebagai pedagang kain | 5 | Manusia |
| ★ | Hroald | `npc_ch6_hroald` | Howlfen | Penjaga malam yang menuduh Vargha | 6 | Lycanthrope |
| ★ | Egon | `npc_ch6_egon` | Howlfen | Pedagang kulit, pelaku serangan yang sebenarnya | 6 | Manusia |
| ★ | Pak Olin | `npc_ch6_olin` | Oakhaven Hollow | Penebang kayu yang menolong Seraphine | 7 | Manusia |
| ★ | Pemburu Rune | `npc_ch6_rune_hunter` | Oakhaven Hollow dan Ravenholt | Orang suruhan Gubernur Hadrik | 7, 13 | Manusia |
|  | Pembelot | `npc_ch6_deserter` | Dawnspire | Bekas pasukan Regent yang menguasai gudang | 8 | Manusia |
| ★ | Kapten Rurik | `npc_ch6_rurik` | Dustmarch | Perwira yang membakar kafilah Samir | 10 | Manusia |
| ★ | Yrsa | `npc_ch6_yrsa` | Deepanvil | Penjaga buku tempa | 11 | Dwarf |
| ★ | Bu Marlena | `npc_ch6_marlena` | Dawnspire | Pemilik rumah sewa Leoric (jalur Kursi Kosong) | 8 | Manusia |
| ★ | Zayn | `npc_ch6_zayn` | Dustmarch | Teman Samir (jalur Kursi Kosong) | 10 | Manusia |
| ★ | Teun | `npc_ch6_teun` | Ravenholt | Penjaga malam penjara (jalur Kursi Kosong) | 13 | Manusia |
| ★ | Prajurit Hadrik | `npc_ch6_west_soldier` | Semua kota Barat | Pasukan Zepharion di Barat | 21, 23, 27 | Manusia |
| ★ | Wyll | `npc_ch6_wyll` | Persembunyian Sylvanveil | Penjaga persembunyian, melayani tempat tidur dan simpan | 15 | Elf |
| ★ | Orin | `npc_ch6_orin` | Persembunyian Sylvanveil | Bekas penjaga gerbang | 15, 18 | Elf |
| ★ | Nessa | `npc_ch6_nessa` | Sylvanveil | Ibu yang dipaksa menanam bunga kelabu | 16, 18 | Elf |
| ★ | Pengawas Varnok | `npc_ch6_varnok` | Rumah Kaca Kelabu | Peracik racun Zepharion | 17 | Manusia |
|  | Penanam Bunga | `npc_ch6_grower` | Sylvanveil | Warga yang dipaksa menanam | 16 | Elf |
| ★ | Komandan Ulrich | `npc_ch6_ulrich` | Vaelen | Perwira Gubernur Hadrik, musuh di War Battle | 21, 22 | Manusia |
| ★ | Tibo | `npc_ch6_tibo` | Vaelen | Adik Pengawas Varnok, sandera | 21 | Manusia |
|  | Sandera | `npc_ch6_hostage` | Vaelen dan Misstown | Warga yang disandera | 21, 29 | Manusia |
| ★ | Insinyur Falk | `npc_ch6_falk` | Bengkel Dalam Aethelgard | Kepala bengkel meriam, saingan lama Bramwell | 25, 26 | Manusia |
| ★ | Komandan Straub | `npc_ch6_straub` | Aethelgard | Perwira Gubernur Hadrik yang menahan Isolde | 26 | Manusia |

- Prajurit Hadrik, Pemburu Rune, Tukang Pukul, Rurik, dan Straub juga bertarung, dan sprite pertarungannya sudah jadi (`assets/sprites/ch6/enemy_ch6_{west_soldier,rune_hunter,thug,rurik,straub}_battle_sheet`). Cocokkan wajah, rambut, dan bajunya dengan gambar itu.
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

### Pak Ruben (`npc_ch6_ruben`) ★

Petani yang tanahnya diambil. Valenport dan Solis-Acre, story 2.

Warna kunci: #C49A52 ochre, #6A4A30 brown, #A83A34 red, #EFE2C4 straw, #E4E0D8 white hair.

Simpan → `assets/sprites/ch6/npc_ch6_ruben_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 61-year-old human farmer man, short and sturdy, sun-browned wrinkled skin, thin white hair, a drooping white moustache, a straw hat hanging on his back, wearing a faded ochre work shirt with rolled sleeves, a brown vest, a red neck cloth, patched trousers and muddy boots, a crumpled land deed tucked in the belt. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #C49A52 ochre, #6A4A30 brown, #A83A34 red, #EFE2C4 straw, #E4E0D8 white hair.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Notaris Kemp (`npc_ch6_kemp`) ★

Bekas notaris Corvus, pemalsu surat tanah. Solis-Acre, story 2.

Warna kunci: #4A2C48 plum, #C8963C gold, #F0EDE4 white, #26242E black, #8E2438 wax red.

Simpan → `assets/sprites/ch6/npc_ch6_kemp_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 48-year-old human notary man, soft-bodied with sloping shoulders, pale oily skin, thinning black hair combed flat over the head, small suspicious eyes, a pointed nose, wearing a dark plum formal coat with worn gold trim, a white ruffled collar, a chain with a wax seal stamp, a leather document tube on a shoulder strap, black trousers and buckled shoes. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #4A2C48 plum, #C8963C gold, #F0EDE4 white, #26242E black, #8E2438 wax red.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Tukang Pukul (`npc_ch6_thug`)

Orang bayaran Kemp. Solis-Acre, story 2.

Warna kunci: #34506E dark blue, #8A8078 grey scarf, #6A4A30 leather, #C89A7A skin, #26242E black.

Simpan → `assets/sprites/ch6/npc_ch6_thug_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a burly human hired thug man about 30, thick neck, tanned skin, a flat broken nose, a shaved head with a dark cloth band, the lower face covered by a grey scarf, wearing a sleeveless dark-blue vest, leather arm wraps, a wide belt, brown trousers and heavy boots. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #34506E dark blue, #8A8078 grey scarf, #6A4A30 leather, #C89A7A skin, #26242E black.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Lutz (`npc_ch6_lutz`) ★

Mata-mata Zepharion yang menyamar sebagai pedagang kain. Gildencross, story 5.

Warna kunci: #2E6A8A peacock blue, #EFE2C4 cream, #B4703C orange cloth, #7E2C38 wine cloth, #26242E black.

Simpan → `assets/sprites/ch6/npc_ch6_lutz_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 36-year-old human man pretending to be a cloth merchant, lean, light skin, slicked dark-blond hair, narrow pale eyes, an insincere smile, wearing a peacock-blue merchant coat, three rolls of coloured cloth strapped on the back, a cream shirt, a thin black dagger sheath barely visible at the boot, dark trousers. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #2E6A8A peacock blue, #EFE2C4 cream, #B4703C orange cloth, #7E2C38 wine cloth, #26242E black.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Hroald (`npc_ch6_hroald`) ★

Penjaga malam yang menuduh Vargha. Howlfen, story 6.

Warna kunci: #4A5060 slate, #7A6A58 grey-brown fur, #D8C8A8 bone, #C8A03A yellow eyes, #5A4030 leather.

Simpan → `assets/sprites/ch6/npc_ch6_hroald_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`, `assets/references/ch4/race_lycanthrope.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall, half-wolf body plan with a human face and upright walk.
Use the FIRST attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
The SECOND attached image shows ONLY the LYCANTHROPE half-wolf body plan (human face, upright wolf ears, fur ruff on neck and forearms, clawed fingers, a bushy wolf tail): copy the anatomy, ignore its layout, clothes and colors.
CHARACTER: a 45-year-old male lycanthrope night guard, heavy build, weathered skin, upright grey-brown wolf ears, a thick grey-brown beard and mane, yellow eyes, a grey-brown fur ruff, wearing a dark slate leather coat with bone toggles, a horn hanging at the hip, a small unlit night lantern at the belt, fur-wrapped shins, bare clawed feet. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #4A5060 slate, #7A6A58 grey-brown fur, #D8C8A8 bone, #C8A03A yellow eyes, #5A4030 leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Egon (`npc_ch6_egon`) ★

Pedagang kulit, pelaku serangan yang sebenarnya. Howlfen, story 6.

Warna kunci: #A8845A tan hide, #6A3E2A reddish brown, #8E929C grey, #1E1C22 polished black boots, #C8B48C fur.

Simpan → `assets/sprites/ch6/npc_ch6_egon_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 40-year-old human hide trader man, wiry, pale freckled skin, greasy reddish-brown hair under a flat fur cap, a patchy beard, restless eyes, wearing a coat of stitched tan hides, two rolled pelts tied on the back, a grey shirt, dark trousers, and conspicuous polished black military boots that do not match his clothes. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #A8845A tan hide, #6A3E2A reddish brown, #8E929C grey, #1E1C22 polished black boots, #C8B48C fur.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pak Olin (`npc_ch6_olin`) ★

Penebang kayu yang menolong Seraphine. Oakhaven Hollow, story 7.

Warna kunci: #A84A34 rust red, #8A8690 grey, #6A4A30 brown, #E8E4DC white beard, #EFE2C4 bandage.

Simpan → `assets/sprites/ch6/npc_ch6_olin_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 64-year-old human woodcutter man, tall but bent, leathery skin, long white side whiskers and a white beard, kind pale eyes, a bandage around the forehead, wearing a rust-red checked wool shirt, brown suspenders, a grey blanket over the shoulders, thick trousers and old boots. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #A84A34 rust red, #8A8690 grey, #6A4A30 brown, #E8E4DC white beard, #EFE2C4 bandage.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pemburu Rune (`npc_ch6_rune_hunter`) ★

Orang suruhan Gubernur Hadrik. Oakhaven Hollow dan Ravenholt, story 7, 13.

Warna kunci: #8A2F3A crimson, #26242E black leather, #8E929C iron, #A8C4D8 glass, #C89A7A skin.

Simpan → `assets/sprites/ch6/npc_ch6_rune_hunter_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a lean human rune hunter about 32, the face half hidden by a black leather mask over nose and mouth, cold light eyes, a deep crimson hood, wearing a black leather coat with iron studs, a chest strap with three empty glass rune capsules, a small iron anchor badge, dark gloves, black trousers and soft boots. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #8A2F3A crimson, #26242E black leather, #8E929C iron, #A8C4D8 glass, #C89A7A skin.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pembelot (`npc_ch6_deserter`)

Bekas pasukan Regent yang menguasai gudang. Dawnspire, story 8.

Warna kunci: #7A3038 maroon, #8A8078 rusty steel, #6A4A30 leather, #C8C0AE dirty linen, #3A302A stubble.

Simpan → `assets/sprites/ch6/npc_ch6_deserter_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 35-year-old human army deserter man, unshaven with dark stubble, dirty skin, a dented open steel helmet, wearing a torn maroon soldier tabard with the emblem scratched off, a rusty chain-mail shirt, mismatched shoulder plates, a sack of loot tied at the belt, wrapped trousers and worn boots. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #7A3038 maroon, #8A8078 rusty steel, #6A4A30 leather, #C8C0AE dirty linen, #3A302A stubble.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Kapten Rurik (`npc_ch6_rurik`) ★

Perwira yang membakar kafilah Samir. Dustmarch, story 10.

Warna kunci: #8C1C2B crimson, #C8A878 sand, #26242E black steel, #A8AEB8 steel, #6E7078 grey hair.

Simpan → `assets/sprites/ch6/npc_ch6_rurik_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 46-year-old human army captain man, hard and gaunt, sunburnt skin, cropped iron-grey hair, a burn scar on the left jaw, cold hazel eyes, wearing a crimson officer coat bleached by sand, a black steel chest plate, a sand-coloured desert cape, a medal bar with one medal missing, a steel leg brace on his LEFT leg from an old wound, black trousers and dusty boots. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #8C1C2B crimson, #C8A878 sand, #26242E black steel, #A8AEB8 steel, #6E7078 grey hair.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Yrsa (`npc_ch6_yrsa`) ★

Penjaga buku tempa. Deepanvil, story 11.

Warna kunci: #5A4E78 slate violet, #8A6A44 leather, #6A6E78 iron, #E8E4DC white hair, #C8863C bronze keys.

Simpan → `assets/sprites/ch6/npc_ch6_yrsa_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 72-year-old female dwarf record keeper, broad and slow, wrinkled rosy skin, white hair in a crown braid, tiny square spectacles, no beard, wearing a slate-violet long robe, a leather apron with stone tablets in the pockets, an enormous iron-bound book strapped on her back, a ring of keys at the belt, felt boots. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #5A4E78 slate violet, #8A6A44 leather, #6A6E78 iron, #E8E4DC white hair, #C8863C bronze keys.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Bu Marlena (`npc_ch6_marlena`) ★

Pemilik rumah sewa Leoric (jalur Kursi Kosong). Dawnspire, story 8.

Warna kunci: #B87A84 dusty rose, #EFE6D4 cream, #2E3E62 dark blue, #C8B48C grey blonde, #B4843C brass keys.

Simpan → `assets/sprites/ch6/npc_ch6_marlena_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 55-year-old human landlady, plump and neat, fair skin, grey-blonde hair in a round bun under a white lace cap, worried blue eyes, wearing a dusty-rose dress, a cream apron, a dark blue shawl, a ring of room keys at the belt, plain brown shoes. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #B87A84 dusty rose, #EFE6D4 cream, #2E3E62 dark blue, #C8B48C grey blonde, #B4843C brass keys.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Zayn (`npc_ch6_zayn`) ★

Teman Samir (jalur Kursi Kosong). Dustmarch, story 10.

Warna kunci: #B4603C terracotta, #EFE2C4 cream, #3E6A9A blue, #6A4A30 leather, #C8963C brass.

Simpan → `assets/sprites/ch6/npc_ch6_zayn_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 27-year-old human caravan guide man, slim, brown skin, short curly dark hair, a light beard, sad dark eyes, wearing a terracotta desert robe, a cream turban with a loose tail, a woven striped sash of blue and white, a small caravan bell on a cord around the neck, loose trousers and sandals. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #B4603C terracotta, #EFE2C4 cream, #3E6A9A blue, #6A4A30 leather, #C8963C brass.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Teun (`npc_ch6_teun`) ★

Penjaga malam penjara (jalur Kursi Kosong). Ravenholt, story 13.

Warna kunci: #4E4460 violet grey, #26242E black, #8E929C iron, #A8845A light-brown hair, #D8C8A8 pale skin.

Simpan → `assets/sprites/ch6/npc_ch6_teun_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 23-year-old human prison night guard man, thin and nervous, very pale skin, messy light-brown hair, big worried eyes, wearing a violet-grey guard coat that is one size too large, a crooked black cap, a big iron key ring at the belt, a small unlit lantern on the other side of the belt, dark trousers and boots. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #4E4460 violet grey, #26242E black, #8E929C iron, #A8845A light-brown hair, #D8C8A8 pale skin.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Prajurit Hadrik (`npc_ch6_west_soldier`) ★

Pasukan Zepharion di Barat. Semua kota Barat, story 21, 23, 27.

Warna kunci: #4D3A66 violet navy, #26242E black steel, #8C1C2B crimson, #A8AEB8 steel, #6A4A30 leather.

Simpan → `assets/sprites/ch6/npc_ch6_west_soldier_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a human garrison soldier of the western governor, medium build, a steel kettle helmet and a dark scarf covering the lower face so only the eyes show, wearing a violet-navy uniform coat, a black steel breastplate with a small iron anchor emblem, a crimson sash, leather gloves, dark trousers and black boots. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #4D3A66 violet navy, #26242E black steel, #8C1C2B crimson, #A8AEB8 steel, #6A4A30 leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Wyll (`npc_ch6_wyll`) ★

Penjaga persembunyian, melayani tempat tidur dan simpan. Persembunyian Sylvanveil, story 15.

Warna kunci: #8A4E2E russet, #EFE2C4 cream, #6A4A34 bark brown, #B4703C copper hair, #C8A878 straw.

Simpan → `assets/sprites/ch6/npc_ch6_wyll_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall, slender elf build with long pointed ears.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a young male elf lookout who looks about 20, slim, long pointed ears, short messy copper-brown hair, light brown eyes, a smudge of soil on the cheek, wearing a russet hooded cloak with leaf-shaped edges, a cream tunic, a small bark-brown bag, wrapped shins and soft boots. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #8A4E2E russet, #EFE2C4 cream, #6A4A34 bark brown, #B4703C copper hair, #C8A878 straw.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Orin (`npc_ch6_orin`) ★

Bekas penjaga gerbang. Persembunyian Sylvanveil, story 15, 18.

Warna kunci: #4A5E7A slate blue, #7A5A3E bark, #6E7078 grey hair, #E4DCCC sling cloth, #2E2A2C burn black.

Simpan → `assets/sprites/ch6/npc_ch6_orin_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall, slender elf build with long pointed ears.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a middle-aged male elf gatekeeper, tall, long pointed ears, long straight dark-grey hair tied back, a calm scarred face, silver eyes, wearing a scorched slate-blue guard mantle, a carved bark breastplate with old burn marks, one arm in a cloth sling, brown trousers and tall soft boots. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #4A5E7A slate blue, #7A5A3E bark, #6E7078 grey hair, #E4DCCC sling cloth, #2E2A2C burn black.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Nessa (`npc_ch6_nessa`) ★

Ibu yang dipaksa menanam bunga kelabu. Sylvanveil, story 16, 18.

Warna kunci: #A89AB4 lavender grey, #C8C0AE ash apron, #6A4A34 brown, #E0C08C honey hair, #8A8690 dust grey.

Simpan → `assets/sprites/ch6/npc_ch6_nessa_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall, slender elf build with long pointed ears.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: an elf mother who looks about 35, thin and tired, long pointed ears, pale honey hair in a loose braid, soft violet eyes, wearing a plain lavender-grey dress, an ash-stained work apron with white pollen dust, a brown head scarf, thick garden gloves tucked in the belt, bare feet in wooden clogs. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #A89AB4 lavender grey, #C8C0AE ash apron, #6A4A34 brown, #E0C08C honey hair, #8A8690 dust grey.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pengawas Varnok (`npc_ch6_varnok`) ★

Peracik racun Zepharion. Rumah Kaca Kelabu, story 17.

Warna kunci: #3A2C4A black violet, #C8963C brass, #8E8A98 grey liquid, #7A4A8A violet liquid, #26242E black.

Simpan → `assets/sprites/ch6/npc_ch6_varnok_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 42-year-old human poison maker man, narrow shoulders, sickly pale skin, long thin black hair, sunken eyes, a brass breathing mask hanging loose under the chin, wearing a long black-violet rubberized overcoat, a chest rack of glass flasks with grey and violet liquid, long gloves to the elbow, dark trousers and tall boots. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #3A2C4A black violet, #C8963C brass, #8E8A98 grey liquid, #7A4A8A violet liquid, #26242E black.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Penanam Bunga (`npc_ch6_grower`)

Warga yang dipaksa menanam. Sylvanveil, story 16.

Warna kunci: #C8B490 beige, #5A7A9A faded blue, #8A8690 grey, #6A4A34 basket brown, #E4E0D8 pale flower.

Simpan → `assets/sprites/ch6/npc_ch6_grower_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall, slender elf build with long pointed ears.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: an elf villager woman who looks about 40, slim, long pointed ears, light-brown hair under a faded blue head cloth, eyes lowered, a cloth tied over nose and mouth against pollen, wearing a patched beige dress, a grey work apron, a woven basket on the back with white-grey flowers, bare feet in clogs. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #C8B490 beige, #5A7A9A faded blue, #8A8690 grey, #6A4A34 basket brown, #E4E0D8 pale flower.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Komandan Ulrich (`npc_ch6_ulrich`) ★

Perwira Gubernur Hadrik, musuh di War Battle. Vaelen, story 21, 22.

Warna kunci: #4D3A66 violet navy, #C8CCD4 silver, #8C1C2B crimson, #26242E black, #F0EDE4 white.

Simpan → `assets/sprites/ch6/npc_ch6_ulrich_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 44-year-old human cavalry commander man, tall and arrogant, pale skin, a waxed black moustache, slick black hair, cold grey eyes, wearing a violet-navy officer coat with silver braid, a black steel breastplate with an iron anchor emblem, a crimson half-cape, white gloves, riding breeches and tall spurred boots. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #4D3A66 violet navy, #C8CCD4 silver, #8C1C2B crimson, #26242E black, #F0EDE4 white.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Tibo (`npc_ch6_tibo`) ★

Adik Pengawas Varnok, sandera. Vaelen, story 21.

Warna kunci: #5A7A9A dusty blue, #8A8690 grey, #26242E black hair, #6A4A30 brown, #E4D4C4 pale skin.

Simpan → `assets/sprites/ch6/npc_ch6_tibo_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 17-year-old human teenage boy, skinny, pale skin, tangled black hair to the jaw, large dark eyes with shadows under them, wearing a too-large dusty blue sweater with a frayed collar, rope marks on the wrists, a grey blanket over the shoulders, short trousers and worn shoes. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #5A7A9A dusty blue, #8A8690 grey, #26242E black hair, #6A4A30 brown, #E4D4C4 pale skin.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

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

### Insinyur Falk (`npc_ch6_falk`) ★

Kepala bengkel meriam, saingan lama Bramwell. Bengkel Dalam Aethelgard, story 25, 26.

Warna kunci: #A85A2E orange brown, #C8963C brass, #EFEAE0 white, #5A5C68 oil grey, #C8683C ginger.

Simpan → `assets/sprites/ch6/npc_ch6_falk_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 49-year-old human engineer man, thin and stiff, pale skin, ginger hair receding at the temples and tied in a short tail, brass magnifying goggles on the forehead, a singed eyebrow, wearing an orange-brown leather engineer coat with rows of small tools, a white shirt with oil stains, a rolled blueprint in the belt, rubber gloves, grey trousers and boots. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #A85A2E orange brown, #C8963C brass, #EFEAE0 white, #5A5C68 oil grey, #C8683C ginger.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Komandan Straub (`npc_ch6_straub`) ★

Perwira Gubernur Hadrik yang menahan Isolde. Aethelgard, story 26.

Warna kunci: #26242E black steel, #4D3A66 violet navy, #7A1620 dark red, #A8AEB8 steel, #C8B48C blond grey.

Simpan → `assets/sprites/ch6/npc_ch6_straub_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 50-year-old human fortress commander man, thickset with a heavy jaw, ruddy skin, a short blond-grey beard, a bald head, small blue eyes, wearing heavy black steel half-plate over a violet-navy coat, an iron anchor emblem on the chest, a dark red fur-trimmed cape, thick gauntlets and greaves. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #26242E black steel, #4D3A66 violet navy, #7A1620 dark red, #A8AEB8 steel, #C8B48C blond grey.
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

**frontleft**

Simpan → `assets/sprites/ch6/{id}_overworld_frontleft.jpeg`

Lampirkan → `assets/sprites/ch6/{id}_overworld_sheet.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter front view turned 45 degrees to the LEFT: face and chest are visible, pointing to the lower-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Items worn on one side of the body stay on that same side. Never turn toward the right.
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

**left**

Simpan → `assets/sprites/ch6/{id}_overworld_left.jpeg`

Lampirkan → `assets/sprites/ch6/{id}_overworld_sheet.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: exact side profile facing LEFT: only one side of the face is visible.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Items worn on one side of the body stay on that same side. Never turn toward the right.
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

**backleft**

Simpan → `assets/sprites/ch6/{id}_overworld_backleft.jpeg`

Lampirkan → `assets/sprites/ch6/{id}_overworld_sheet.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter back view turned 45 degrees to the LEFT: mostly the back, with a sliver of the cheek on the left side, pointing to the upper-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Items worn on one side of the body stay on that same side. Never turn toward the right.
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

**back**

Simpan → `assets/sprites/ch6/{id}_overworld_back.jpeg`

Lampirkan → `assets/sprites/ch6/{id}_overworld_sheet.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: straight back view: the face is not visible at all.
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
