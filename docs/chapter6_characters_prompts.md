# Prompt Visual: Rekrutan Baru Chapter 6

Prompt siap pakai untuk 10 rekrutan Chapter 6 yang gambarnya belum ada: sprite peta, sprite pertarungan (Isolde), dan potret lima ekspresi. Aveline, Bjarke, Cyrille, Vargha, Seraphine, Leoric, Samir, Thyra, Evander, dan Brenna sudah selesai dan terpasang, jadi promptnya dihapus dari sini. Tiap blok sudah lengkap: lampirkan gambarnya, salin, jalankan. Berkas lain: [Rekrutan](chapter6_characters_prompts.md) · [NPC](chapter6_npcs_prompts.md) · [Monster](chapter6_monsters_prompts.md) · [Bos](chapter6_bosses_prompts.md).

- [Daftar rekrutan](#daftar-rekrutan)
- [Ciri pembeda](#ciri-pembeda)
- [Cara pakai](#cara-pakai)
- [Empat arah lain](#empat-arah-lain)
- [Perbaikan](#perbaikan)
- [Memasang ke game](#memasang-ke-game)

## Daftar rekrutan

| Gema | Nama | ID | Asal | Peran | Bangsa | Sprite pertarungan |
|---|---|---|---|---|---|---|
| 31 | Isolde | `char_ch6_isolde` | Aethelgard | Komandan benteng, pedang dan perisai | Manusia | ya |
| 66 | Melisande | `char_ch6_melisande` | Gildencross | Pemusik | Manusia | - |
| 67 | Rikkit | `char_ch6_rikkit` | Burrowdeep | Tukang barter | Kobold | - |
| 68 | Madoc | `char_ch6_madoc` | Brineport | Pelatih veteran | Manusia | - |
| 69 | Hollis | `char_ch6_hollis` | Palmreach | Tabib | Manusia | - |
| 70 | Sabela | `char_ch6_sabela` | Amberfield | Penjahit bendera | Manusia | - |
| 71 | Lunette | `char_ch6_lunette` | Eastwatch Ford | Kepala perbekalan | Manusia | - |
| 72 | Fabrizio | `char_ch6_fabrizio` | Meridian Gate | Pemburu harta | Manusia | - |
| 73 | Ysmay | `char_ch6_ysmay` | Sunscar Terrace | Peramal bintang | Manusia | - |
| 74 | Merrick | `char_ch6_merrick` | Misstown | Juru kronik | Manusia | - |

### Ciri pembeda

Rancangannya sudah dibandingkan dengan potret semua Gema, sprite semua NPC, dan prompt NPC serta bos Chapter 6. Tiap tokoh dikenali dari siluetnya, bukan hanya dari warna bajunya. Bila hasil gambarnya kehilangan ciri di tabel ini, buat ulang sebelum melanjutkan ke arah lain dan potretnya.

| Nama | Ciri yang wajib terlihat | Jangan sampai mirip |
|---|---|---|
| Isolde | Wajah dewasa berahang tegas, dahi terbuka, bekas luka di alis, seuban uban di pelipis; baju dan rambut mengikuti sprite petanya | Aveline (muda, pirang, berkuncir) dan Kael |
| Melisande | Rambut keriting bulat besar bertabur jepit bintang emas, kerah lipit krem selebar bahu, jas panggung hitam-emas | Amara, Seraphine, dan Zahra (kulit gelap, rambut dikepang atau gimbal, baju putih atau merah) |
| Rikkit | Sisik biru batu, kipas telinga merah muda, satu tanduk patah, panci tembaga sebagai topi | Skrit, Corvina, Tikk, dan semua warga Kobold (sisik jingga, dua tanduk besar) |
| Madoc | Rambut putih rata di atas, janggut putih persegi, bantalan latihan bergambar sasaran di dada | Stonehand, Marlow, dan Odran (botak, bercelemek) |
| Hollis | Topeng dokter berparuh burung di atas kepala, rambut hitam disanggul tinggi, jubah abu-abu muda dengan sarung tangan merah karang | Bramwell, Linnea, dan Cyrille (berkacamata, rambut keriting atau acak-acakan) |
| Sabela | Sanggul hitam-putih tinggi mengerucut dengan dua jarum kuningan, jubah dari potongan bendera warna-warni | Lady Evelyn, Edda, dan Dagna (sanggul rendah, celemek atau gaun satu warna) |
| Lunette | Dua gulungan rambut bulat menutupi telinga, kacamata satu lensa, mantel kuning mustar, rak gulungan kertas di punggung | Maelis dan Linnea (rambut terurai atau dikuncir, baju biru tua, kacamata biasa) |
| Fabrizio | Jambul tinggi hitam-perak, kumis melingkar ke atas, kerah bulu macan salju, celana lebar bergaris | Vesper (topi berbulu), Lord Cassian (janggut runcing), dan Rafe (jas merah) |
| Ysmay | Dua lingkaran rambut aprikot di atas kepala dengan bulan sabit emas di tengahnya, jubah biru malam berlengan sangat lebar | Amara (hiasan dahi emas), Elara (rambut perak), dan Pippa (dua kuncir jingga) |
| Merrick | Topi persegi hitam berumbai merah, alis panjang menjuntai, tanpa kacamata dan janggut, buku raksasa di punggung | Cyrille, Vespera, dan Oswin (berkacamata atau berjanggut putih) |

Isolde sudah punya sprite peta asli lengkap lima arah dari Chapter 2 (`npc_aethelgard_commander`), jadi ia hanya butuh sprite pertarungan dan potret. Sembilan spesialis markas tidak pernah bertarung.

## Cara pakai

Kerjakan tiap tokoh berurutan, karena gambar berikutnya meniru gambar sebelumnya:

1. **Sprite peta** (arah depan). Setujui dulu wajah, baju, dan [ciri pembedanya](#ciri-pembeda) di sini.
2. **Empat arah lain**, memakai prompt umum di [bagian ini](#empat-arah-lain).
3. **Sprite pertarungan** untuk petarung.
4. **Potret `neutral`**, lalu empat ekspresi lainnya dari potret `neutral` itu.

| Gambar | Rasio | Disarankan | Format |
|---|---|---|---|
| Sprite peta dan sprite pertarungan | 4:3 (4 kolom x 3 baris) | 2304x1728, paling kecil 1024x768 | `.jpeg` |
| Potret | 1:1 | 1024x1024 | `.jpg` |

**Periksa sebelum menyimpan:** tepat 12 sel berukuran sama, telapak kaki sejajar di tiap baris, tidak ada hijau di badan, dan tidak ada teks maupun bayangan lantai. Rikkit digambar setinggi 58% sel; bila AI menggambarnya terlalu tinggi, `build_sprite_sheets.py` mengecilkannya sendiri.

Semua gambar di berkas ini juga bisa dibuat lewat OpenRouter. Tanpa `--dry-run`, tiap gambar memotong saldo (sekitar $0,042), dan yang sudah ada dilewati:

```
python tools/openrouter_ch6.py --group recruits --dry-run
```

## 1. Isolde

Gema 31, 40 tahun, Aethelgard. Komandan benteng, pedang dan perisai.

Warna kunci: #8E98A8 steel, #2E3E62 navy, #A87848 light-brown hair, #5A4030 leather, #D8DCE4 highlight.

Ciri pembeda: wajah dewasa berahang tegas, dahi terbuka, bekas luka di alis, seuban uban di pelipis; baju dan rambut mengikuti sprite petanya. Sengaja dijauhkan dari Aveline (muda, pirang, berkuncir) dan Kael.

Sprite petanya sudah asli; jangan dibuat ulang.

### Isolde: sprite pertarungan

Simpan → `assets/sprites/ch6/char_ch6_isolde_battle_sheet.jpeg`

Lampirkan → `assets/sprites/npc_aethelgard_commander_overworld_sheet.jpeg`, `assets/sprites/char_ch2_bramwell_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
The FIRST attached sheet is the character: keep the same face, hair, outfit, colors, proportions and pixel size. The SECOND attached sheet shows ONLY the battle layout, camera angle and pixel art style; nothing of the person in it remains.
CHARACTER: a 40-year-old human fortress commander woman, strong and upright, fair skin, light-brown hair combed tightly back off the whole forehead into a low braided bun. Wearing polished steel plate armour over a dark navy surcoat, a small fortress emblem on the breastplate, a navy cape, a brown belt, steel gauntlets and greaves. No bright or saturated green anywhere on the figure.
SILHOUETTE: broad steel shoulders under a small neat head, a long navy cape. It must be recognisable as a solid black shape at small size.
FACE: long mature face, square jaw, high bare forehead, fine lines beside the eyes and mouth, a scar cutting through the left eyebrow, narrow steel-blue eyes, one thin grey streak running back from the left temple.
DO NOT ADD (these belong to other characters): loose hair, fringe, ponytail, purple, young girlish face.
WEAPON: one straight arming sword with a simple cross guard in the hand nearer to the enemy, and one tall navy kite shield with a steel rim and a white tower emblem on the other arm. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #8E98A8 steel, #2E3E62 navy, #A87848 light-brown hair, #5A4030 leather, #D8DCE4 highlight.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: solid guard facing left, the shield covering the body, the sword held level behind its edge. Only a small movement from cell to cell. The feet or base never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: tucks in behind the shield.
Cell 6: draws the sword back over the shoulder.
Cell 7: raises the sword high, shield pressed forward.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: steps in behind the shield.
Cell 10: HIT: the sword cuts down and forward to the left past the shield edge.
Cell 11: the blade ends low, the shield comes up.
Cell 12: closes the guard again, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Isolde: potret

Simpan → `assets/portraits/ch6/char_ch6_isolde_neutral.jpg`

Lampirkan → `assets/sprites/npc_aethelgard_commander_overworld_sheet.jpeg`, `assets/portraits/hero_01_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains: not his face shape, eyes, nose, hair, neck or clothes.
CHARACTER: a 40-year-old human fortress commander woman, strong and upright, fair skin, light-brown hair combed tightly back off the whole forehead into a low braided bun. Wearing polished steel plate armour over a dark navy surcoat, a small fortress emblem on the breastplate, a navy cape, a brown belt, steel gauntlets and greaves. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore everything below the chest.
FACE: long mature face, square jaw, high bare forehead, fine lines beside the eyes and mouth, a scar cutting through the left eyebrow, narrow steel-blue eyes, one thin grey streak running back from the left temple. This face must be unmistakably different from a generic handsome anime face.
POSE: perfectly straight posture, chin level, armoured shoulders almost square to the viewer.
DO NOT ADD (these belong to other characters): loose hair, fringe, ponytail, purple, young girlish face.
PALETTE: #8E98A8 steel, #2E3E62 navy, #A87848 light-brown hair, #5A4030 leather, #D8DCE4 highlight.
EXPRESSION: commanding calm, level gaze. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair and everything worn on the head, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry**

Simpan → `assets/portraits/ch6/char_ch6_isolde_angry.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_isolde_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: hard battle glare, brows low.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad**

Simpan → `assets/portraits/ch6/char_ch6_isolde_sad.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_isolde_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: weary sorrow, eyes lowered.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised**

Simpan → `assets/portraits/ch6/char_ch6_isolde_surprised.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_isolde_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: brows raised, lips parted, armour of calm broken.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy**

Simpan → `assets/portraits/ch6/char_ch6_isolde_happy.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_isolde_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a restrained proud smile.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 2. Melisande

Gema 66, 28 tahun, Gildencross. Pemusik.

Warna kunci: #1E1A20 black, #D0A040 gold, #F0E6D0 cream ruff, #4A2C20 dark skin, #8A5A34 lute wood.

Ciri pembeda: rambut keriting bulat besar bertabur jepit bintang emas, kerah lipit krem selebar bahu, jas panggung hitam-emas. Sengaja dijauhkan dari Amara, Seraphine, dan Zahra (kulit gelap, rambut dikepang atau gimbal, baju putih atau merah).

### Melisande (`char_ch6_melisande`): sprite peta

Simpan → `assets/sprites/ch6/char_ch6_melisande_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 28-year-old human musician woman, tall and graceful, rich dark-brown skin, a very large perfectly round cloud of tight black curls scattered with small gold star pins, a beauty mark under the left eye, long gold drop earrings. Wearing a black stage tailcoat covered in fine gold embroidery, an enormous pleated cream ruff collar that stands around the neck like an open fan, slim cream trousers, a small lute carried on the back with a strap, black heeled shoes. No bright or saturated green anywhere on the figure.
SILHOUETTE: a big round halo of hair above a wide fan-shaped collar, then a narrow black body with two coat tails. It must be recognisable as a solid black shape at small size.
FACE: soft oval face, very arched thin eyebrows, long lashes, large dark-honey eyes, full lips painted deep gold.
DO NOT ADD (these belong to other characters): braid, straight hair, dress, pink, purple, hat.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #1E1A20 black, #D0A040 gold, #F0E6D0 cream ruff, #4A2C20 dark skin, #8A5A34 lute wood.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Melisande: potret

Simpan → `assets/portraits/ch6/char_ch6_melisande_neutral.jpg`

Lampirkan → `assets/sprites/ch6/char_ch6_melisande_overworld_sheet.jpeg`, `assets/portraits/hero_01_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains: not his face shape, eyes, nose, hair, neck or clothes.
CHARACTER: a 28-year-old human musician woman, tall and graceful, rich dark-brown skin, a very large perfectly round cloud of tight black curls scattered with small gold star pins, a beauty mark under the left eye, long gold drop earrings. Wearing a black stage tailcoat covered in fine gold embroidery, an enormous pleated cream ruff collar that stands around the neck like an open fan, slim cream trousers, a small lute carried on the back with a strap, black heeled shoes. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore everything below the chest.
FACE: soft oval face, very arched thin eyebrows, long lashes, large dark-honey eyes, full lips painted deep gold. This face must be unmistakably different from a generic handsome anime face.
POSE: head tilted back a little, long neck, half-lowered eyelids.
DO NOT ADD (these belong to other characters): braid, straight hair, dress, pink, purple, hat.
PALETTE: #1E1A20 black, #D0A040 gold, #F0E6D0 cream ruff, #4A2C20 dark skin, #8A5A34 lute wood.
EXPRESSION: a composed stage smile that barely shows. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair and everything worn on the head, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry**

Simpan → `assets/portraits/ch6/char_ch6_melisande_angry.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_melisande_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: offended frown, chin turned.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad**

Simpan → `assets/portraits/ch6/char_ch6_melisande_sad.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_melisande_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: eyes lowered, soft pained look.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised**

Simpan → `assets/portraits/ch6/char_ch6_melisande_surprised.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_melisande_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: lips open in a small gasp.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy**

Simpan → `assets/portraits/ch6/char_ch6_melisande_happy.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_melisande_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a radiant singing smile.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 3. Rikkit

Gema 67, 19 tahun, Burrowdeep. Tukang barter.

Warna kunci: #56708C slate-blue scales, #C8CCD0 pale-grey belly, #E07E72 coral frills, #B4703C copper, #A8323A crimson patch.

Ciri pembeda: sisik biru batu, kipas telinga merah muda, satu tanduk patah, panci tembaga sebagai topi. Sengaja dijauhkan dari Skrit, Corvina, Tikk, dan semua warga Kobold (sisik jingga, dua tanduk besar).

### Rikkit (`char_ch6_rikkit`): sprite peta

Simpan → `assets/sprites/ch6/char_ch6_rikkit_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`, `assets/references/ch4/race_kobold.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, KOBOLD proportions about 3 heads tall: a short reptilian humanoid with a full-size scaled head, narrow shoulders and short legs.
Use the FIRST attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
The SECOND attached image shows ONLY the KOBOLD body plan (short reptilian humanoid, scaled snout, short tail, clawed hands): copy the anatomy, ignore its layout, clothes and colors.
CHARACTER: a 19-year-old male kobold barter trader, small and skinny, slate-blue scales with a pale-grey belly, large fan-shaped coral-pink ear frills on both sides of the head, only one thin horn on the right and a broken stump on the left, round lemon-yellow eyes, a long narrow snout with one crooked fang showing, a thin tail. Wearing a dented copper cooking pot as a hat, an oversized patchwork vest of cream, crimson and black squares full of pockets, a string of mismatched buttons and spoons around the neck, a huge bulging sack on the back that is wider than he is, short trousers, bare clawed feet. No bright or saturated green anywhere on the figure.
SILHOUETTE: a cooking pot on top, two wide frills at the sides, and a giant round sack behind a tiny body. It must be recognisable as a solid black shape at small size.
FACE: long thin fox-like snout, wide frills spread open, uneven grin, very round eyes.
DO NOT ADD (these belong to other characters): orange, gold, brown or red scales, goggles, pair of large horns, spectacles.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #56708C slate-blue scales, #C8CCD0 pale-grey belly, #E07E72 coral frills, #B4703C copper, #A8323A crimson patch.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 58% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, face as described, two arms, two legs, three clawed fingers and a thumb on each hand.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Rikkit: potret

Simpan → `assets/portraits/ch6/char_ch6_rikkit_neutral.jpg`

Lampirkan → `assets/sprites/ch6/char_ch6_rikkit_overworld_sheet.jpeg`, `assets/portraits/hero_01_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains: not his face shape, eyes, nose, hair, neck or clothes.
CHARACTER: a 19-year-old male kobold barter trader, small and skinny, slate-blue scales with a pale-grey belly, large fan-shaped coral-pink ear frills on both sides of the head, only one thin horn on the right and a broken stump on the left, round lemon-yellow eyes, a long narrow snout with one crooked fang showing, a thin tail. Wearing a dented copper cooking pot as a hat, an oversized patchwork vest of cream, crimson and black squares full of pockets, a string of mismatched buttons and spoons around the neck, a huge bulging sack on the back that is wider than he is, short trousers, bare clawed feet. Clearly a KOBOLD: a scaled reptilian head with a snout, not a human face. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore everything below the chest.
FACE: long thin fox-like snout, wide frills spread open, uneven grin, very round eyes. This face must be unmistakably different from a generic handsome anime face.
POSE: leaning forward toward the viewer, head cocked far to one side.
DO NOT ADD (these belong to other characters): orange, gold, brown or red scales, goggles, pair of large horns, spectacles.
PALETTE: #56708C slate-blue scales, #C8CCD0 pale-grey belly, #E07E72 coral frills, #B4703C copper, #A8323A crimson patch.
EXPRESSION: eager bargaining look. Natural proportions, clearly drawn eyes.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair and everything worn on the head, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry**

Simpan → `assets/portraits/ch6/char_ch6_rikkit_angry.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_rikkit_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: teeth bared, snout wrinkled.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad**

Simpan → `assets/portraits/ch6/char_ch6_rikkit_sad.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_rikkit_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: head tucked low, eyes down, mouth small.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised**

Simpan → `assets/portraits/ch6/char_ch6_rikkit_surprised.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_rikkit_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: eyes huge and round, jaw dropped.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy**

Simpan → `assets/portraits/ch6/char_ch6_rikkit_happy.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_rikkit_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a wide toothy grin, eyes squeezed.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 4. Madoc

Gema 68, 60 tahun, Brineport. Pelatih veteran.

Warna kunci: #F2F0EA white hair, #E6D8B8 canvas, #B43228 target red, #7E4630 rust brown, #4E3226 umber skin.

Ciri pembeda: rambut putih rata di atas, janggut putih persegi, bantalan latihan bergambar sasaran di dada. Sengaja dijauhkan dari Stonehand, Marlow, dan Odran (botak, bercelemek).

### Madoc (`char_ch6_madoc`): sprite peta

Simpan → `assets/sprites/ch6/char_ch6_madoc_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 60-year-old human veteran trainer man, very wide barrel chest and thick arms, deep umber skin, tight snow-white hair cut into a tall flat top, a thick snow-white beard trimmed perfectly square, a nose broken twice, many small pale scars. Wearing a thick round quilted canvas training pad strapped over the whole chest and belly, cream with a painted red bullseye target and straw poking from its torn seams, a sleeveless rust-brown shirt, hands and forearms wrapped in linen strips, a brass whistle on a cord, dark trousers and heavy boots. No bright or saturated green anywhere on the figure.
SILHOUETTE: a flat white block of hair, a square white beard and one big round target for a body. It must be recognisable as a solid black shape at small size.
FACE: wide square face, heavy brow ridge, small sharp grey eyes, cauliflower ears.
DO NOT ADD (these belong to other characters): bald head, eye patch, apron, armour, coat, grey hair.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #F2F0EA white hair, #E6D8B8 canvas, #B43228 target red, #7E4630 rust brown, #4E3226 umber skin.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Madoc: potret

Simpan → `assets/portraits/ch6/char_ch6_madoc_neutral.jpg`

Lampirkan → `assets/sprites/ch6/char_ch6_madoc_overworld_sheet.jpeg`, `assets/portraits/hero_01_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains: not his face shape, eyes, nose, hair, neck or clothes.
CHARACTER: a 60-year-old human veteran trainer man, very wide barrel chest and thick arms, deep umber skin, tight snow-white hair cut into a tall flat top, a thick snow-white beard trimmed perfectly square, a nose broken twice, many small pale scars. Wearing a thick round quilted canvas training pad strapped over the whole chest and belly, cream with a painted red bullseye target and straw poking from its torn seams, a sleeveless rust-brown shirt, hands and forearms wrapped in linen strips, a brass whistle on a cord, dark trousers and heavy boots. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore everything below the chest.
FACE: wide square face, heavy brow ridge, small sharp grey eyes, cauliflower ears. This face must be unmistakably different from a generic handsome anime face.
POSE: shoulders filling the whole width of the picture, chin pulled in.
DO NOT ADD (these belong to other characters): bald head, eye patch, apron, armour, coat, grey hair.
PALETTE: #F2F0EA white hair, #E6D8B8 canvas, #B43228 target red, #7E4630 rust brown, #4E3226 umber skin.
EXPRESSION: unimpressed stern stare. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair and everything worn on the head, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry**

Simpan → `assets/portraits/ch6/char_ch6_madoc_angry.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_madoc_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: barking shout, square beard thrust forward.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad**

Simpan → `assets/portraits/ch6/char_ch6_madoc_sad.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_madoc_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: gaze lowered, heavy brows sinking.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised**

Simpan → `assets/portraits/ch6/char_ch6_madoc_surprised.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_madoc_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: both small eyes open wide, heavy brows high.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy**

Simpan → `assets/portraits/ch6/char_ch6_madoc_happy.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_madoc_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a grudging half smile inside the square beard.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 5. Hollis

Gema 69, 33 tahun, Palmreach. Tabib.

Warna kunci: #C4C6C8 dove grey, #F2F0EA white linen, #D8604E coral red, #D8A848 amber vial, #1E1C20 black hair.

Ciri pembeda: topeng dokter berparuh burung di atas kepala, rambut hitam disanggul tinggi, jubah abu-abu muda dengan sarung tangan merah karang. Sengaja dijauhkan dari Bramwell, Linnea, dan Cyrille (berkacamata, rambut keriting atau acak-acakan).

### Hollis (`char_ch6_hollis`): sprite peta

Simpan → `assets/sprites/ch6/char_ch6_hollis_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 33-year-old human physician man, very tall and thin with sloping shoulders, light golden-tan skin, straight black hair tied in a high tight topknot with two long loose strands in front of the ears, a small tuft of beard only under the lower lip. Wearing a white linen doctor's mask with a long curved bird beak pushed up on top of the head, an ankle-length pale dove-grey waxed robe buttoned at the side, long coral-red gloves, a wide coral-red sash holding small glass vials of amber liquid, soft white shoes. No bright or saturated green anywhere on the figure.
SILHOUETTE: a long bird beak pointing up from the head above a narrow bell-shaped grey robe. It must be recognisable as a solid black shape at small size.
FACE: long narrow face, single-lidded calm dark eyes, thin high eyebrows, tired creases under the eyes, narrow chin.
DO NOT ADD (these belong to other characters): spectacles, curly hair, blue, black coat, mask over the face.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #C4C6C8 dove grey, #F2F0EA white linen, #D8604E coral red, #D8A848 amber vial, #1E1C20 black hair.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Hollis: potret

Simpan → `assets/portraits/ch6/char_ch6_hollis_neutral.jpg`

Lampirkan → `assets/sprites/ch6/char_ch6_hollis_overworld_sheet.jpeg`, `assets/portraits/hero_01_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains: not his face shape, eyes, nose, hair, neck or clothes.
CHARACTER: a 33-year-old human physician man, very tall and thin with sloping shoulders, light golden-tan skin, straight black hair tied in a high tight topknot with two long loose strands in front of the ears, a small tuft of beard only under the lower lip. Wearing a white linen doctor's mask with a long curved bird beak pushed up on top of the head, an ankle-length pale dove-grey waxed robe buttoned at the side, long coral-red gloves, a wide coral-red sash holding small glass vials of amber liquid, soft white shoes. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore everything below the chest.
FACE: long narrow face, single-lidded calm dark eyes, thin high eyebrows, tired creases under the eyes, narrow chin. This face must be unmistakably different from a generic handsome anime face.
POSE: head bowed slightly, looking up from under the beak mask.
DO NOT ADD (these belong to other characters): spectacles, curly hair, blue, black coat, mask over the face.
PALETTE: #C4C6C8 dove grey, #F2F0EA white linen, #D8604E coral red, #D8A848 amber vial, #1E1C20 black hair.
EXPRESSION: thoughtful calm. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair and everything worn on the head, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry**

Simpan → `assets/portraits/ch6/char_ch6_hollis_angry.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_hollis_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: indignant frown, loose strands shaking.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad**

Simpan → `assets/portraits/ch6/char_ch6_hollis_sad.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_hollis_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: remorse, eyes cast down.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised**

Simpan → `assets/portraits/ch6/char_ch6_hollis_surprised.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_hollis_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: brows up, the beak mask tipping backward on the head.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy**

Simpan → `assets/portraits/ch6/char_ch6_hollis_happy.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_hollis_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a gentle reassuring smile.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 6. Sabela

Gema 70, 47 tahun, Amberfield. Penjahit bendera.

Warna kunci: #1E1A20 black, #C83A34 flag red, #D8A83C flag gold, #3E5E9A flag blue, #F0ECE2 flag white.

Ciri pembeda: sanggul hitam-putih tinggi mengerucut dengan dua jarum kuningan, jubah dari potongan bendera warna-warni. Sengaja dijauhkan dari Lady Evelyn, Edda, dan Dagna (sanggul rendah, celemek atau gaun satu warna).

### Sabela (`char_ch6_sabela`): sprite peta

Simpan → `assets/sprites/ch6/char_ch6_sabela_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 47-year-old human banner tailor woman, tall and bony with a long neck, pale olive skin, raven-black hair with one broad white band at the front, piled into a tall upright cone-shaped bun crossed by two long brass needles. Wearing a severe high-necked black dress with narrow sleeves, over it a floor-length cape sewn from many long vertical strips of old flags in red, gold, blue, white and purple, a very large round red pincushion on the left wrist, a tape measure hanging from the belt, black ankle boots. No bright or saturated green anywhere on the figure.
SILHOUETTE: a tall pointed tower of hair above a cape of many coloured vertical stripes. It must be recognisable as a solid black shape at small size.
FACE: long angular face, hollow cheeks, sharp pointed chin, long straight nose, thin dark lips, narrow near-black eyes with crow's feet.
DO NOT ADD (these belong to other characters): apron, headscarf, round face, auburn or brown hair, plain shawl.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #1E1A20 black, #C83A34 flag red, #D8A83C flag gold, #3E5E9A flag blue, #F0ECE2 flag white.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Sabela: potret

Simpan → `assets/portraits/ch6/char_ch6_sabela_neutral.jpg`

Lampirkan → `assets/sprites/ch6/char_ch6_sabela_overworld_sheet.jpeg`, `assets/portraits/hero_01_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains: not his face shape, eyes, nose, hair, neck or clothes.
CHARACTER: a 47-year-old human banner tailor woman, tall and bony with a long neck, pale olive skin, raven-black hair with one broad white band at the front, piled into a tall upright cone-shaped bun crossed by two long brass needles. Wearing a severe high-necked black dress with narrow sleeves, over it a floor-length cape sewn from many long vertical strips of old flags in red, gold, blue, white and purple, a very large round red pincushion on the left wrist, a tape measure hanging from the belt, black ankle boots. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore everything below the chest.
FACE: long angular face, hollow cheeks, sharp pointed chin, long straight nose, thin dark lips, narrow near-black eyes with crow's feet. This face must be unmistakably different from a generic handsome anime face.
POSE: very upright, neck stretched, looking slightly down at the viewer.
DO NOT ADD (these belong to other characters): apron, headscarf, round face, auburn or brown hair, plain shawl.
PALETTE: #1E1A20 black, #C83A34 flag red, #D8A83C flag gold, #3E5E9A flag blue, #F0ECE2 flag white.
EXPRESSION: patient measuring look. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair and everything worn on the head, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry**

Simpan → `assets/portraits/ch6/char_ch6_sabela_angry.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_sabela_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: stern scolding frown.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad**

Simpan → `assets/portraits/ch6/char_ch6_sabela_sad.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_sabela_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: quiet sorrow, eyes on her work.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised**

Simpan → `assets/portraits/ch6/char_ch6_sabela_surprised.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_sabela_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: brows up, mouth small and round.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy**

Simpan → `assets/portraits/ch6/char_ch6_sabela_happy.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_sabela_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a proud motherly smile.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 7. Lunette

Gema 71, 31 tahun, Eastwatch Ford. Kepala perbekalan.

Warna kunci: #DCA62E mustard yellow, #F2EEE2 white, #3E2A22 chocolate hair, #B8883A brass, #4A4C56 dark grey.

Ciri pembeda: dua gulungan rambut bulat menutupi telinga, kacamata satu lensa, mantel kuning mustar, rak gulungan kertas di punggung. Sengaja dijauhkan dari Maelis dan Linnea (rambut terurai atau dikuncir, baju biru tua, kacamata biasa).

### Lunette (`char_ch6_lunette`): sprite peta

Simpan → `assets/sprites/ch6/char_ch6_lunette_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 31-year-old human quartermaster woman, short and compact, fair skin with rosy cheeks, dark chocolate-brown hair in two large tightly coiled round buns that cover the ears, a perfectly straight short fringe, a round brass monocle in the right eye on a thin chain. Wearing a bright mustard-yellow quilted coat with a tall buttoned collar and two rows of white buttons, a wooden back-rack full of rolled paper scrolls standing up above both shoulders, white gloves, a ledger at the hip, dark grey trousers and polished black boots. No bright or saturated green anywhere on the figure.
SILHOUETTE: two round coils at the sides of the head and a fan of paper scrolls rising behind the shoulders. It must be recognisable as a solid black shape at small size.
FACE: round face, small button nose, small pursed mouth, straight thick eyebrows, large sharp grey eyes, one magnified by the monocle.
DO NOT ADD (these belong to other characters): blue hair, loose hair, two-lens glasses, navy coat, feather.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #DCA62E mustard yellow, #F2EEE2 white, #3E2A22 chocolate hair, #B8883A brass, #4A4C56 dark grey.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Lunette: potret

Simpan → `assets/portraits/ch6/char_ch6_lunette_neutral.jpg`

Lampirkan → `assets/sprites/ch6/char_ch6_lunette_overworld_sheet.jpeg`, `assets/portraits/hero_01_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains: not his face shape, eyes, nose, hair, neck or clothes.
CHARACTER: a 31-year-old human quartermaster woman, short and compact, fair skin with rosy cheeks, dark chocolate-brown hair in two large tightly coiled round buns that cover the ears, a perfectly straight short fringe, a round brass monocle in the right eye on a thin chain. Wearing a bright mustard-yellow quilted coat with a tall buttoned collar and two rows of white buttons, a wooden back-rack full of rolled paper scrolls standing up above both shoulders, white gloves, a ledger at the hip, dark grey trousers and polished black boots. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore everything below the chest.
FACE: round face, small button nose, small pursed mouth, straight thick eyebrows, large sharp grey eyes, one magnified by the monocle. This face must be unmistakably different from a generic handsome anime face.
POSE: facing almost straight to the viewer, chin tucked, looking through the monocle.
DO NOT ADD (these belong to other characters): blue hair, loose hair, two-lens glasses, navy coat, feather.
PALETTE: #DCA62E mustard yellow, #F2EEE2 white, #3E2A22 chocolate hair, #B8883A brass, #4A4C56 dark grey.
EXPRESSION: exact, unhurried look through the monocle. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair and everything worn on the head, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry**

Simpan → `assets/portraits/ch6/char_ch6_lunette_angry.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_lunette_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: flat icy stare.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad**

Simpan → `assets/portraits/ch6/char_ch6_lunette_sad.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_lunette_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: eyes lowered, the monocle hanging loose on its chain, lips tight.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised**

Simpan → `assets/portraits/ch6/char_ch6_lunette_surprised.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_lunette_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: both eyes wide, the monocle dropping out of the eye.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy**

Simpan → `assets/portraits/ch6/char_ch6_lunette_happy.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_lunette_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a small satisfied smile.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 8. Fabrizio

Gema 72, 50 tahun, Meridian Gate. Pemburu harta.

Warna kunci: #6A2E62 plum, #E2A22E saffron, #EDE8DC snow-leopard fur, #1E1A1E black hair, #C8A03A gold.

Ciri pembeda: jambul tinggi hitam-perak, kumis melingkar ke atas, kerah bulu macan salju, celana lebar bergaris. Sengaja dijauhkan dari Vesper (topi berbulu), Lord Cassian (janggut runcing), dan Rafe (jas merah).

### Fabrizio (`char_ch6_fabrizio`): sprite peta

Simpan → `assets/sprites/ch6/char_ch6_fabrizio_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 50-year-old human treasure hunter man, tall and lanky with a flamboyant bearing, olive-tanned skin, glossy black hair with silver sides swept up into a very high rolled pompadour, an enormous thin moustache waxed into two upward spirals, clean-shaven chin, a gold front tooth. Wearing a short plum velvet jacket with a thick collar of spotted snow-leopard fur, a bare throat with several gold medallions, very wide saffron-and-white striped trousers, a red waist sash holding a rolled map and a brass spyglass, a coil of rope over one shoulder, pointed shoes. No bright or saturated green anywhere on the figure.
SILHOUETTE: a high wave of hair, two moustache spirals, a fur collar and balloon-like striped trousers. It must be recognisable as a solid black shape at small size.
FACE: long face with a big hooked nose, deep laugh lines, bushy black eyebrows, narrow merry hazel eyes, a wide toothy mouth.
DO NOT ADD (these belong to other characters): hat, feather, goatee or beard, long coat, burgundy or teal.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #6A2E62 plum, #E2A22E saffron, #EDE8DC snow-leopard fur, #1E1A1E black hair, #C8A03A gold.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Fabrizio: potret

Simpan → `assets/portraits/ch6/char_ch6_fabrizio_neutral.jpg`

Lampirkan → `assets/sprites/ch6/char_ch6_fabrizio_overworld_sheet.jpeg`, `assets/portraits/hero_01_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains: not his face shape, eyes, nose, hair, neck or clothes.
CHARACTER: a 50-year-old human treasure hunter man, tall and lanky with a flamboyant bearing, olive-tanned skin, glossy black hair with silver sides swept up into a very high rolled pompadour, an enormous thin moustache waxed into two upward spirals, clean-shaven chin, a gold front tooth. Wearing a short plum velvet jacket with a thick collar of spotted snow-leopard fur, a bare throat with several gold medallions, very wide saffron-and-white striped trousers, a red waist sash holding a rolled map and a brass spyglass, a coil of rope over one shoulder, pointed shoes. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore everything below the chest.
FACE: long face with a big hooked nose, deep laugh lines, bushy black eyebrows, narrow merry hazel eyes, a wide toothy mouth. This face must be unmistakably different from a generic handsome anime face.
POSE: chest pushed out, head thrown back, one eyebrow high.
DO NOT ADD (these belong to other characters): hat, feather, goatee or beard, long coat, burgundy or teal.
PALETTE: #6A2E62 plum, #E2A22E saffron, #EDE8DC snow-leopard fur, #1E1A1E black hair, #C8A03A gold.
EXPRESSION: amused, one eyebrow higher. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair and everything worn on the head, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry**

Simpan → `assets/portraits/ch6/char_ch6_fabrizio_angry.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_fabrizio_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: theatrical outrage, moustache spirals bristling.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad**

Simpan → `assets/portraits/ch6/char_ch6_fabrizio_sad.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_fabrizio_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: pompadour drooping forward, eyes down.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised**

Simpan → `assets/portraits/ch6/char_ch6_fabrizio_surprised.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_fabrizio_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: eyes and mouth wide open in delight and shock.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy**

Simpan → `assets/portraits/ch6/char_ch6_fabrizio_happy.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_fabrizio_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a huge charming grin.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 9. Ysmay

Gema 73, 22 tahun, Sunscar Terrace. Peramal bintang.

Warna kunci: #2A3268 midnight blue, #E8B48E apricot hair, #E2B84A gold, #F0DE9A pale yellow, #C8B4DC lilac eyes.

Ciri pembeda: dua lingkaran rambut aprikot di atas kepala dengan bulan sabit emas di tengahnya, jubah biru malam berlengan sangat lebar. Sengaja dijauhkan dari Amara (hiasan dahi emas), Elara (rambut perak), dan Pippa (dua kuncir jingga).

### Ysmay (`char_ch6_ysmay`): sprite peta

Simpan → `assets/sprites/ch6/char_ch6_ysmay_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 22-year-old human fortune teller woman, tiny and slender, light golden skin, very long pale apricot hair tied high into two huge open hoops of hair that stand above the head like rings, a thin golden crescent moon ornament standing upright behind the head between the hoops, small gold freckles shaped like stars across the cheeks. Wearing a midnight-blue robe with a golden constellation map drawn over it and extremely wide bell sleeves that hide the hands and reach the knees, a tall pale-yellow sash, a flat round bronze star chart on the belt, sandals. No bright or saturated green anywhere on the figure.
SILHOUETTE: two big rings of hair with a crescent moon between them, and sleeves so wide that the body looks like a triangle. It must be recognisable as a solid black shape at small size.
FACE: small delicate round face, very small mouth, short faint eyebrows, large half-closed sleepy eyes of pale lilac.
DO NOT ADD (these belong to other characters): silver or white hair, forehead circlet, braid, pigtails, purple robe, shawl.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #2A3268 midnight blue, #E8B48E apricot hair, #E2B84A gold, #F0DE9A pale yellow, #C8B4DC lilac eyes.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Ysmay: potret

Simpan → `assets/portraits/ch6/char_ch6_ysmay_neutral.jpg`

Lampirkan → `assets/sprites/ch6/char_ch6_ysmay_overworld_sheet.jpeg`, `assets/portraits/hero_01_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains: not his face shape, eyes, nose, hair, neck or clothes.
CHARACTER: a 22-year-old human fortune teller woman, tiny and slender, light golden skin, very long pale apricot hair tied high into two huge open hoops of hair that stand above the head like rings, a thin golden crescent moon ornament standing upright behind the head between the hoops, small gold freckles shaped like stars across the cheeks. Wearing a midnight-blue robe with a golden constellation map drawn over it and extremely wide bell sleeves that hide the hands and reach the knees, a tall pale-yellow sash, a flat round bronze star chart on the belt, sandals. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore everything below the chest.
FACE: small delicate round face, very small mouth, short faint eyebrows, large half-closed sleepy eyes of pale lilac. This face must be unmistakably different from a generic handsome anime face.
POSE: face turned slightly upward, eyes looking past the viewer.
DO NOT ADD (these belong to other characters): silver or white hair, forehead circlet, braid, pigtails, purple robe, shawl.
PALETTE: #2A3268 midnight blue, #E8B48E apricot hair, #E2B84A gold, #F0DE9A pale yellow, #C8B4DC lilac eyes.
EXPRESSION: faraway serene gaze. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair and everything worn on the head, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry**

Simpan → `assets/portraits/ch6/char_ch6_ysmay_angry.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_ysmay_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: a rare severe look, eyes narrowed.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad**

Simpan → `assets/portraits/ch6/char_ch6_ysmay_sad.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_ysmay_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: eyes closed, head slightly bowed.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised**

Simpan → `assets/portraits/ch6/char_ch6_ysmay_surprised.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_ysmay_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: pale eyes wide open, as if seeing a vision.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy**

Simpan → `assets/portraits/ch6/char_ch6_ysmay_happy.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_ysmay_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a soft knowing smile.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## 10. Merrick

Gema 74, 63 tahun, Misstown. Juru kronik.

Warna kunci: #9A6458 rose brown, #1E1C20 black, #B8322E red tassel, #8A8C90 iron grey, #8E6A3C book leather.

Ciri pembeda: topi persegi hitam berumbai merah, alis panjang menjuntai, tanpa kacamata dan janggut, buku raksasa di punggung. Sengaja dijauhkan dari Cyrille, Vespera, dan Oswin (berkacamata atau berjanggut putih).

### Merrick (`char_ch6_merrick`): sprite peta

Simpan → `assets/sprites/ch6/char_ch6_merrick_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 63-year-old human chronicler man, small and stooped, warm brown wrinkled skin, completely clean-shaven, iron-grey hair pulled into one thin ponytail that reaches the waist, very long drooping grey eyebrows that hang past the eyes, big ears, ink-stained fingertips. Wearing a flat square black scholar's cap with a long red tassel, a faded rose-brown gown with black sleeve guards to the elbow, a gigantic iron-cornered chronicle book strapped to the back like a backpack with many coloured ribbon bookmarks hanging out, a quill behind the ear, old cloth shoes. No bright or saturated green anywhere on the figure.
SILHOUETTE: a flat square cap on top and one giant book behind a small bent body. It must be recognisable as a solid black shape at small size.
FACE: small round face like a dried apple, hollow toothless-looking mouth, a flat wide nose, tiny bright black eyes under the long hanging eyebrows.
DO NOT ADD (these belong to other characters): glasses, beard, moustache, bald head, loose hair, yellow or blue coat.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #9A6458 rose brown, #1E1C20 black, #B8322E red tassel, #8A8C90 iron grey, #8E6A3C book leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Merrick: potret

Simpan → `assets/portraits/ch6/char_ch6_merrick_neutral.jpg`

Lampirkan → `assets/sprites/ch6/char_ch6_merrick_overworld_sheet.jpeg`, `assets/portraits/hero_01_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains: not his face shape, eyes, nose, hair, neck or clothes.
CHARACTER: a 63-year-old human chronicler man, small and stooped, warm brown wrinkled skin, completely clean-shaven, iron-grey hair pulled into one thin ponytail that reaches the waist, very long drooping grey eyebrows that hang past the eyes, big ears, ink-stained fingertips. Wearing a flat square black scholar's cap with a long red tassel, a faded rose-brown gown with black sleeve guards to the elbow, a gigantic iron-cornered chronicle book strapped to the back like a backpack with many coloured ribbon bookmarks hanging out, a quill behind the ear, old cloth shoes. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore everything below the chest.
FACE: small round face like a dried apple, hollow toothless-looking mouth, a flat wide nose, tiny bright black eyes under the long hanging eyebrows. This face must be unmistakably different from a generic handsome anime face.
POSE: neck bent forward, looking up from below.
DO NOT ADD (these belong to other characters): glasses, beard, moustache, bald head, loose hair, yellow or blue coat.
PALETTE: #9A6458 rose brown, #1E1C20 black, #B8322E red tassel, #8A8C90 iron grey, #8E6A3C book leather.
EXPRESSION: observant quiet look from under the long eyebrows. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair and everything worn on the head, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry**

Simpan → `assets/portraits/ch6/char_ch6_merrick_angry.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_merrick_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: offended dignity, the long eyebrows drawn together.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad**

Simpan → `assets/portraits/ch6/char_ch6_merrick_sad.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_merrick_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: eyes closed under the hanging eyebrows, brow pinched.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised**

Simpan → `assets/portraits/ch6/char_ch6_merrick_surprised.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_merrick_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: long eyebrows shooting up, tiny eyes round.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy**

Simpan → `assets/portraits/ch6/char_ch6_merrick_happy.jpg`

Lampirkan → `assets/portraits/ch6/char_ch6_merrick_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a gentle grandfatherly smile.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

## Empat arah lain

Berlaku untuk semua rekrutan kecuali Isolde. Lampirkan sprite peta arah depan yang sudah jadi. Ganti `{id}` dengan ID tokohnya; isi promptnya tidak perlu diubah. Buat keempat arah satu tokoh sekaligus: begitu ada satu gambar arah, arah yang belum ada hanya meminjam gambar terdekat. Arah kanan dicerminkan oleh game.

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
   python tools/build_sprite_sheets.py --only char_ch6_
   ```

2. Arahkan data game dari gambar sementara ke gambar baru. Yang gambarnya belum ada dibiarkan, jadi aman dijalankan berulang:

   ```
   python tools/link_ch6_art.py
   ```

3. Lengkapi sisanya, lalu buka Godot supaya gambarnya diimpor. Langkah pertama sengaja dijalankan dua kali: letak wajah harus dicatat dulu sebelum arah yang belum digambar bisa dihitung dari gambar depannya.

   ```
   python tools/build_placeholder_sprites.py --only char_ch6_
   python tools/build_sprite_faces.py
   python tools/build_placeholder_sprites.py --only char_ch6_
   python tools/build_sprite_normals.py --only char_ch6_
   python tools/build_pixel_sprites.py --only char_ch6_
   ```
4. Potret langsung terbaca dari `assets/portraits/ch6/` tanpa mengubah data. Ekspresi yang belum ada memakai `neutral`.
