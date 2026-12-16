# Prompt Gambar: NPC Chapter 2

Semua tokoh di bawah sudah punya gambar arah depan dan tampil di game. Yang masih kurang tinggal arah lainnya untuk NPC di [bagian 5](#5-melengkapi-arah-yang-kurang). Prompt lengkapnya disimpan di sini bila ada yang ingin dibuat ulang. Tokoh utama Chapter 2 dan tujuh NPC pertama ada di [chapter2_characters_npcs.md](chapter2_characters_npcs.md).

- [1. Cara pakai](#1-cara-pakai)
- [2. Prompt arah](#2-prompt-arah)
- [3. Tokoh cerita](#3-tokoh-cerita-kerjakan-lebih-dulu)
- [4. Penjaga toko dan penginapan](#4-penjaga-toko-dan-penginapan)
- [5. Melengkapi arah yang kurang](#5-melengkapi-arah-yang-kurang)

## 1. Cara pakai

1. Jalankan prompt **arah depan** tokohnya (bagian 3 atau 4), rasio 4:3. Simpan dengan nama file yang tertulis di atas promptnya.
2. Lampirkan hasilnya sebagai gambar referensi, lalu jalankan empat prompt di bagian 2. Arah kanan tidak perlu: game mencerminkan arah kiri.
3. Simpan semuanya sebagai **`.jpeg`** di `assets/sprites/`, lalu jalankan `python tools/build_sprite_sheets.py` dari folder proyek. Skrip itu menulis `.png` yang dibaca game.
4. Buka proyek di Godot supaya file barunya diimpor. Tokohnya langsung memakai gambar baru; tidak ada data yang perlu diubah.

Skrip itu baru membuat sheet setelah **kelima arah** ada. Bila baru sebagian, jalankan juga `python tools/build_placeholder_sprites.py`: arah yang kurang meminjam arah terdekat.

**Periksa sebelum menyimpan**

- Tepat 12 sel (4 kolom x 3 baris), satu tokoh per sel, ukurannya sama, tidak ada yang melewati batas sel.
- Kaki menjadi titik terbawah, termasuk terhadap barang yang dipegang.
- Badannya tidak gepeng: lebar tokoh paling banyak setengah tingginya.
- Hijau pada baju tetap redup, supaya tidak ikut terhapus bersama latar.

**Negative prompt** (untuk alat yang punya kolomnya, misalnya Leonardo AI):

```text
text, letters, numbers, watermark, logo, grid lines, cell borders, frame, cast shadow, drop shadow, ground, floor, scenery, gradient background, checkerboard, glow on background, bright green clothing, neon green, extra limbs, duplicate character, cropped body, cropped weapon, inconsistent scale, blurry, 3D render, photorealistic, squashed body, squat proportions, weapon
```

NPC tidak menampilkan potret di dialog, jadi tidak ada prompt potret di sini.

## 2. Prompt arah

Lampirkan sheet arah depan tokohnya, lalu ganti `{id}` di nama file dengan ID tokoh.

**`assets/sprites/{id}_overworld_frontleft.jpeg`**

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter front view turned 45 degrees to the LEFT: face and chest are visible, pointing to the lower-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
16-bit and 32-bit HD-2D JRPG pixel art, crisp pixel edges, top-down 35-degree isometric camera.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

**`assets/sprites/{id}_overworld_left.jpeg`**

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: exact side profile facing LEFT: only one side of the face is visible.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
16-bit and 32-bit HD-2D JRPG pixel art, crisp pixel edges, top-down 35-degree isometric camera.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

**`assets/sprites/{id}_overworld_backleft.jpeg`**

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter back view turned 45 degrees to the LEFT: mostly the back, with a sliver of the cheek on the left side, pointing to the upper-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
16-bit and 32-bit HD-2D JRPG pixel art, crisp pixel edges, top-down 35-degree isometric camera.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

**`assets/sprites/{id}_overworld_back.jpeg`**

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: straight back view: the face is not visible at all.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
16-bit and 32-bit HD-2D JRPG pixel art, crisp pixel edges, top-down 35-degree isometric camera.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

## 3. Tokoh cerita: kerjakan lebih dulu

### 3.1 Jenderal Vane (`npc_general_vane`)

Jenderal Zepharion, Kekaisaran Zepharion. Warna kunci: mantel `#2B2533`, lapisan merah `#7C1F2B`, pelat baja `#8E929C`.

**Overworld arah depan** → `assets/sprites/npc_general_vane_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a tall, lean human general in his late forties, sharp cheekbones, slicked-back black hair with a silver streak at each temple, thin trimmed beard, cold grey eyes, a faint polite smile. Wearing a long black-violet military greatcoat with deep crimson lining, polished steel pauldrons on both shoulders, a high collar, a silver crest centered on the chest, black leather gloves, knee-high black boots.
HANDS: both hands clasped behind the back while idle, empty; no sword.
PALETTE: #2B2533, #7C1F2B, #8E929C.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: unhurried, perfectly measured steps, the coat barely swaying.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 3.2 Juragan Bosko (`npc_misstown_moneylender`)

Rentenir di ujung kanal, Pelabuhan Misstown. Warna kunci: rompi `#8C3B3B`, kemeja `#E6DCC4`, emas `#C9A04A`.

**Overworld arah depan** → `assets/sprites/npc_misstown_moneylender_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a smug human moneylender in his fifties, slightly paunchy but upright, oily black hair parted in the middle, thin curled moustache, narrow smiling eyes. Wearing a wine-red brocade vest over a cream shirt with puffed sleeves, a black cravat with a gold pin, a gold watch chain across the vest, dark pinstripe trousers, pointed polished shoes, a gold ring on every finger.
HANDS: a small closed brown ledger tucked under the left arm, right hand rubbing thumb and fingers together.
PALETTE: #8C3B3B, #E6DCC4, #C9A04A.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: smooth, oily, self-satisfied strolling steps.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 3.3 Komandan Isolde (`npc_aethelgard_commander`)

Komandan Aethelgard, Benteng Aethelgard. Warna kunci: baja `#8A93A3`, jubah biru `#3B4C74`, rambut `#B98A5A`.

**Overworld arah depan** → `assets/sprites/npc_aethelgard_commander_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a stern human woman in her early forties, tall and straight-backed, ash-brown hair in a tight low bun, a thin scar across the left eyebrow, steady blue-grey eyes. Wearing practical steel plate armor over a navy gambeson, a short navy cape fastened on both shoulders, a steel gorget with a fortress-tower emblem centered on the chest, dark leather belt, steel greaves.
HANDS: empty, resting at the sides in gauntlets, no weapon.
PALETTE: #8A93A3, #3B4C74, #B98A5A.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: firm, economical military walk.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 3.4 Perwira Zepharion (`npc_zepharion_officer`)

Ajudan Jenderal Vane, Kekaisaran Zepharion. Warna kunci: seragam `#33303A`, selempang `#8A2630`, kuningan `#B08D4A`.

**Overworld arah depan** → `assets/sprites/npc_zepharion_officer_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a haughty human officer in his thirties, clean-shaven, short dark-blond hair under a peaked black officer cap with a brass badge. Wearing a fitted charcoal double-breasted uniform with brass buttons, a crimson waist sash, small brass epaulettes on both shoulders, white gloves, tall black boots.
HANDS: empty, one hand resting on the belt, no weapon.
PALETTE: #33303A, #8A2630, #B08D4A.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: brisk, impatient parade steps.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 3.5 Perwira Pengintai Zepharion (`npc_zepharion_scout`)

Pengintai di hutan Elf, Kekaisaran Zepharion. Warna kunci: kulit gelap `#3E342E`, syal merah `#7C2A2A`, kain `#5C5A52`.

**Overworld arah depan** → `assets/sprites/npc_zepharion_scout_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a wiry human scout officer in his thirties, weathered face, short brown hair, a burn mark on the right jaw, mocking half-smile. Wearing dark brown light leather armor, a dusty crimson scarf around the neck, a short ash-grey cloak with a torn hem, bracers on both arms, several small pouches on the belt, soft silent boots.
HANDS: empty at the sides, no bow and no dagger.
PALETTE: #3E342E, #7C2A2A, #5C5A52.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: low, quiet, prowling steps with knees slightly bent.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 3.6 Tetua Ithiel (`npc_sylvanveil_elder_second`)

Tetua Sylvanveil, Hutan Sylvanveil. Warna kunci: jubah `#6E8798`, perak `#C3CBD2`, rambut `#E3E1DA`.

**Overworld arah depan** → `assets/sprites/npc_sylvanveil_elder_second_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a severe ancient elf elder, very slender and tall, long pointed elf ears, waist-length straight white hair, no beard, high forehead, deep frown lines, pale blue eyes. Wearing layered frost-blue robes with silver thread along the hems, a wide pale grey shawl over both shoulders, a thin silver circlet with one blue stone in the center, soft grey slippers.
HANDS: hidden inside the wide sleeves, crossed in front of the waist, holding nothing.
PALETTE: #6E8798, #C3CBD2, #E3E1DA.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: slow, gliding, the robe hiding the feet.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 3.7 Penunggang Vaelen (`npc_vaelen_rider`)

Penunggang kuda yang selamat, Padang Vaelen. Warna kunci: jaket `#7A5A3A`, selempang `#6F7B52`, perban `#E2D8C2`.

**Overworld arah depan** → `assets/sprites/npc_vaelen_rider_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: an exhausted young human cavalry rider in his twenties, messy chestnut hair, soot on the cheeks, worried hazel eyes, a bandage around the forehead. Wearing a scorched brown leather riding jacket, a torn olive-drab sash from right shoulder to left hip, tan riding trousers, muddy knee-high riding boots with spurs, a bandaged left forearm.
HANDS: empty, the right hand holding the bandaged left forearm.
PALETTE: #7A5A3A, #6F7B52, #E2D8C2.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: weary, limping slightly, shoulders low.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 3.8 Nenek Penjaga Sumur (`npc_central_villager`)

Warga Desa Hearthwell, Central Aulantasia. Warna kunci: selendang `#A8674A`, gaun `#8A7A66`, rambut `#D8D4CC`.

**Overworld arah depan** → `assets/sprites/npc_central_villager_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a tiny kind human grandmother in her seventies, slightly bent, silver hair in a small topknot bun, round wrinkled face, bright teasing eyes. Wearing a rust-colored knitted shawl, a plain oat-brown long dress, a patched cream apron, wool socks and wooden sandals.
HANDS: empty, folded on top of the apron.
PALETTE: #A8674A, #8A7A66, #D8D4CC.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: small shuffling steps, light and quick for her age.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 3.9 Penjaga Dermaga Misstown (`npc_misstown_dock_guard`)

Penjaga dermaga Misstown, Pelabuhan Misstown. Warna kunci: mantel `#4E6674`, syal `#C2A36A`, kulit `#5C4434`.

**Overworld arah depan** → `assets/sprites/npc_misstown_dock_guard_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a tired but decent human harbor guard in his forties, average slim build, short salt-and-pepper beard, dark hair under a round fog-blue wool cap. Wearing a long fog-blue oilskin coat with a double row of brass buttons, a mustard scarf, a small brass whistle centered on a chest cord, dark trousers, high rubber-like brown boots.
HANDS: a small unlit lantern held low in the right hand, kept close to the leg and above the feet.
PALETTE: #4E6674, #C2A36A, #5C4434.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: heavy, patient patrol steps.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 3.10 Petugas Cukai Misstown (`npc_misstown_customs`)

Petugas cukai di gerbang dalam Misstown, Pelabuhan Misstown. Warna kunci: rompi `#6B5F8C`, kemeja `#DAD4C4`, topi `#3C3A48`.

**Overworld arah depan** → `assets/sprites/npc_misstown_customs_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a nervous skinny human customs clerk in his late twenties, round spectacles, tidy flat black hair, big apologetic eyes. Wearing a dusty-violet buttoned waistcoat, a pale shirt with ink-stained sleeve garters, a flat dark clerk cap, a thin black tie, grey trousers, worn black shoes.
HANDS: hugging a small wooden clipboard against the chest with both hands.
PALETTE: #6B5F8C, #DAD4C4, #3C3A48.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: short hesitant steps, glancing down.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 3.11 Pak Joran (`npc_misstown_ferryman`)

Tukang perahu pengungsi dari utara, Pelabuhan Misstown. Warna kunci: mantel `#8C8466`, kaus `#B9B2A0`, tali `#A07A4A`.

**Overworld arah depan** → `assets/sprites/npc_misstown_ferryman_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a gentle weather-beaten human boatman in his late fifties, thin, sun-darkened skin, short grey beard, thinning grey hair, moist grateful eyes. Wearing a patched khaki canvas coat too large for him, a faded striped undershirt, a coil of thin rope hanging diagonally across the chest, rolled-up trousers, bare feet in old sandals.
HANDS: empty, holding a crumpled flat cap in front of the belly with both hands.
PALETTE: #8C8466, #B9B2A0, #A07A4A.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: modest, slightly stooped steps of a man used to standing in boats.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 3.12 Kapten Halden (`npc_frostgate_captain`)

Penjaga gerbang Frostgate, Kota Perbatasan Frostgate. Warna kunci: mantel bulu `#5F7796`, bulu `#D9DCE0`, kulit `#5A4636`.

**Overworld arah depan** → `assets/sprites/npc_frostgate_captain_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a broad-shouldered reliable human captain in his forties, short brown beard with frost in it, wind-burned cheeks, warm brown eyes. Wearing a steel-blue heavy winter coat with a thick white fur collar, a steel breastplate over it, a fur-lined hood folded down on the back, thick leather gloves, fur-trimmed boots.
HANDS: empty at the sides, no spear.
PALETTE: #5F7796, #D9DCE0, #5A4636.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: steady heavy steps as if walking through snow.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 3.13 Fenn (`npc_sylvanveil_child`)

Anak Elf, cucu Tetua Ithiel, Hutan Sylvanveil. Warna kunci: tunik `#7F8F72`, selimut `#B9A98C`, rambut `#D9CDB0`. Selama gambarnya belum ada, peta meminjam `npc_refugee_child_sheet.png`.

**Overworld arah depan** → `assets/sprites/npc_sylvanveil_child_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a small slender elf child about seven years old, long pointed elf ears, messy chin-length pale blond hair, large grey-blue eyes, soot smudge on one cheek. Wearing a muted sage tunic too long at the sleeves, a worn beige blanket tied around the shoulders like a cape, brown leggings, soft leather ankle shoes.
HANDS: empty; one hand loosely holds the knot of the blanket while idle.
PALETTE: #7F8F72, #B9A98C, #D9CDB0.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: light, quick little steps, the blanket bouncing behind.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions of a child, about 3 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

## 4. Penjaga toko dan penginapan

### 4.1 Pak Orwen (`npc_misstown_armorer`)

Penjaga toko perlengkapan, Pelabuhan Misstown. Warna kunci: celemek `#6B4A32`, kemeja `#6F8F9C`, rambut `#9A5A34`.

**Overworld arah depan** → `assets/sprites/npc_misstown_armorer_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a soft-spoken human armor seller in his forties, copper-brown hair tied back, short beard, calm grey eyes. Wearing a fog-blue work shirt with rolled sleeves, a long brown leather apron with riveted edges, a small leaf-shaped silver pendant (a gift from his elf wife), dark trousers, sturdy boots.
HANDS: empty, thumbs near the apron strings.
PALETTE: #6B4A32, #6F8F9C, #9A5A34.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: calm, even steps.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 4.2 Ysolt (`npc_misstown_rune_seller`)

Penjual Rune, Pelabuhan Misstown. Warna kunci: jubah `#4A5A7A`, syal `#A9B8C4`, kristal `#7FB0C4`.

**Overworld arah depan** → `assets/sprites/npc_misstown_rune_seller_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a dreamy human woman in her thirties, long wavy dark-blue hair under a hood resting on the shoulders, pale skin, half-closed violet eyes. Wearing a slate-blue wrap robe with a misty grey translucent shawl, a row of tiny glass vials on the belt, pale blue crystal earrings on both ears, soft grey shoes.
HANDS: cupped in front of the chest around one small pale-blue crystal.
PALETTE: #4A5A7A, #A9B8C4, #7FB0C4.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: floating, absent-minded slow steps.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 4.3 Tante Wila (`npc_misstown_innkeeper`)

Penjaga penginapan, Pelabuhan Misstown. Warna kunci: gaun `#7F8C70`, celemek `#E9E0CC`, rambut `#B0703E`.

**Overworld arah depan** → `assets/sprites/npc_misstown_innkeeper_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a warm motherly human innkeeper in her fifties, ginger hair streaked with grey in a loose braid over the back, freckles, laugh lines. Wearing a muted sage dress with sleeves rolled to the elbow, a big cream apron, a knitted ochre shoulder wrap, brown ankle boots.
HANDS: a folded wool blanket held against the belly with both hands.
PALETTE: #7F8C70, #E9E0CC, #B0703E.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: hurried, welcoming steps.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 4.4 Mira Tanduk (`npc_vaelen_armorer`)

Penjaga toko perlengkapan, Padang Vaelen. Warna kunci: kulit pelana `#8A5A34`, kemeja `#C9B48C`, rambut `#3A2A22`.

**Overworld arah depan** → `assets/sprites/npc_vaelen_armorer_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a strong human saddler woman in her thirties, tanned skin, black-brown hair in a high ponytail, a small polished horn pendant on the neck. Wearing a saddle-leather vest with thick visible stitching, a sand-colored shirt, a tool belt with awls and thread spools, riding trousers, worn riding boots. Clearly a different person from the pink-haired healer Mira.
HANDS: empty, hands in fingerless leather gloves at the hips.
PALETTE: #8A5A34, #C9B48C, #3A2A22.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: confident long strides like a rider.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 4.5 Tobin (`npc_vaelen_rune_seller`)

Penjual Rune, Padang Vaelen. Warna kunci: rompi `#5E7F86`, syal `#D0A850`, rambut `#C08A4A`.

**Overworld arah depan** → `assets/sprites/npc_vaelen_rune_seller_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: an excited freckled human young man of twenty, windswept sandy hair, wide green-brown eyes, gap-toothed grin. Wearing a short teal riding vest, a long fluttering yellow-ochre scarf, a white loose shirt, a belt with three small colored rune stones, brown trousers, light boots.
HANDS: empty, open and slightly raised as if explaining something.
PALETTE: #5E7F86, #D0A850, #C08A4A.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: bouncy, eager steps, the scarf trailing.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 4.6 Nyonya Greta (`npc_vaelen_innkeeper`)

Penjaga penginapan, Padang Vaelen. Warna kunci: gaun `#9A5B4A`, kerudung `#D8C59A`, celemek `#EDE4D0`.

**Overworld arah depan** → `assets/sprites/npc_vaelen_innkeeper_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a sturdy human innkeeper lady in her sixties, rosy round face, white hair under a straw-yellow kerchief, firm kind eyes. Wearing a brick-red wool dress, a cream apron with one embroidered horseshoe in the center, a brown knitted cardigan, thick boots with bits of straw on them.
HANDS: empty, drying hands on the apron.
PALETTE: #9A5B4A, #D8C59A, #EDE4D0.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: solid, unhurried steps.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 4.7 Sersan Pell (`npc_aethelgard_grocer`)

Penjaga toko barang, Benteng Aethelgard. Warna kunci: seragam `#5C6B7E`, ban lengan `#B59A4C`, kulit `#6A4E38`.

**Overworld arah depan** → `assets/sprites/npc_aethelgard_grocer_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a fussy human quartermaster sergeant in his forties, thin, bald on top with neat brown sides, pencil behind the right ear, raised eyebrows. Wearing a slate-blue garrison tunic buttoned to the top, sergeant stripes on both sleeves, a leather satchel strap across the chest, pressed grey trousers, shined boots.
HANDS: a small inventory scroll in the left hand, the right hand counting on its fingers.
PALETTE: #5C6B7E, #B59A4C, #6A4E38.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: stiff quick steps, always in a hurry.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 4.8 Hilde Palu (`npc_aethelgard_armorer`)

Penjaga toko perlengkapan, Benteng Aethelgard. Warna kunci: celemek `#4C3B34`, kemeja `#A34F38`, rambut `#D8A860`.

**Overworld arah depan** → `assets/sprites/npc_aethelgard_armorer_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a cheerful muscular human blacksmith woman in her thirties, blond hair in two short thick braids, soot on the nose, big confident grin. Wearing a sleeveless rust-red shirt, a heavy dark leather blacksmith apron, thick gloves tucked in the belt, leather bracers on both wrists, heavy boots.
HANDS: empty, fists on the hips, no hammer.
PALETTE: #4C3B34, #A34F38, #D8A860.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: powerful, springy steps.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 4.9 Kopral Dunn (`npc_aethelgard_innkeeper`)

Penjaga penginapan, Benteng Aethelgard. Warna kunci: kemeja militer `#6E7A66`, celemek `#CFCBBE`, rambut `#6A5444`.

**Overworld arah depan** → `assets/sprites/npc_aethelgard_innkeeper_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a deadpan human corporal in his thirties, square jaw, buzz-cut brown hair, heavy-lidded calm eyes. Wearing a muted grey-olive garrison shirt with corporal stripes on both sleeves, a spotless pale canvas apron tied over it, a ring of keys on the belt, grey trousers, polished boots.
HANDS: a neatly folded towel over the left forearm.
PALETTE: #6E7A66, #CFCBBE, #6A5444.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: perfectly regular marching steps, no expression.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 4.10 Nimue (`npc_sylvanveil_grocer`)

Penjaga toko barang, Hutan Sylvanveil. Warna kunci: gaun `#7C6A8E`, daun kering `#A89A6A`, rambut `#CFC6D6`.

**Overworld arah depan** → `assets/sprites/npc_sylvanveil_grocer_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: an aloof young-looking elf shopkeeper woman, long pointed elf ears, long lilac-white hair in a loose side braid, sharp violet eyes, slightly lifted chin. Wearing a dusty-mauve sleeveless long dress with a dried-leaf belt, a thin cream blouse, several small herb pouches on the belt, barefoot sandals with leather laces.
HANDS: empty, arms lightly crossed.
PALETTE: #7C6A8E, #A89A6A, #CFC6D6.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: light, soundless, graceful steps.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 4.11 Corin (`npc_sylvanveil_armorer`)

Penjaga toko perlengkapan, Hutan Sylvanveil. Warna kunci: kulit kayu `#7A6248`, tunik `#5F6F5C`, rambut `#8A5A3C`.

**Overworld arah depan** → `assets/sprites/npc_sylvanveil_armorer_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a quiet elf craftsman, tall and slim, long pointed elf ears, auburn hair tied at the nape, thoughtful amber eyes. Wearing a chest piece and shoulder guards made of layered tree bark plates, a muted moss-grey tunic, bark bracers on both forearms, woven leggings, soft leather boots.
HANDS: empty, relaxed at the sides.
PALETTE: #7A6248, #5F6F5C, #8A5A3C.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: careful, noiseless steps.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 4.12 Sael (`npc_sylvanveil_rune_seller`)

Penjual Rune, Hutan Sylvanveil. Warna kunci: jubah `#4F5F73`, perak `#AEB9C2`, rambut `#2F3A4A`.

**Overworld arah depan** → `assets/sprites/npc_sylvanveil_rune_seller_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a secretive elf rune seller of unclear age, slender, long pointed elf ears, straight shoulder-length blue-black hair covering one eye, pale silver eye visible. Wearing a hooded dusk-blue cloak with the hood down, a grey tunic with faint non-glowing silver rune embroidery, a chain of small flat rune stones across the chest, dark soft boots.
HANDS: hidden under the cloak, holding nothing.
PALETTE: #4F5F73, #AEB9C2, #2F3A4A.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: slow, reserved steps with the head slightly lowered.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 4.13 Ivara (`npc_sylvanveil_innkeeper`)

Penjaga penginapan, Hutan Sylvanveil. Warna kunci: gaun `#8C9A84`, selendang lumut `#6C7458`, rambut `#E0C9A0`.

**Overworld arah depan** → `assets/sprites/npc_sylvanveil_innkeeper_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a gentle elf innkeeper woman, long pointed elf ears, honey-blond hair in a crown braid with two small white flowers, tired but kind grey eyes. Wearing a pale grey-sage linen dress, a moss-textured muted olive shawl over both shoulders, a cream sash, bare ankles and soft felt shoes.
HANDS: holding a small wooden cup with both hands at chest height.
PALETTE: #8C9A84, #6C7458, #E0C9A0.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: soft, slow, welcoming steps.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 4.14 Pak Ivar (`npc_frostgate_grocer`)

Penjaga toko barang, Kota Perbatasan Frostgate. Warna kunci: mantel `#6E5A4A`, topi bulu `#B9A58A`, syal `#5F8A9A`.

**Overworld arah depan** → `assets/sprites/npc_frostgate_grocer_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a jolly human mountain trader in his fifties, full brown-grey beard, red nose, crinkled eyes. Wearing a big fur hat with ear flaps, a brown sheepskin coat, a long knitted ice-blue scarf, mismatched mittens hanging from a string around the neck, thick felt boots.
HANDS: empty, rubbing the bare hands together against the cold.
PALETTE: #6E5A4A, #B9A58A, #5F8A9A.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: rolling, cheerful steps with short strides.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 4.15 Bu Sigrid (`npc_frostgate_innkeeper`)

Penjaga penginapan, Kota Perbatasan Frostgate. Warna kunci: gaun `#8A4F5C`, syal `#E4DDD0`, rambut `#C9B48A`.

**Overworld arah depan** → `assets/sprites/npc_frostgate_innkeeper_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a brisk human innkeeper woman in her late forties, pale blond hair in two braids pinned around the head, pink cheeks, clear blue eyes. Wearing a deep rose wool dress, a thick cream knitted shawl crossed over the chest, a dark apron with a snowflake embroidery in the center, fur-lined ankle boots.
HANDS: one hand holding the shawl closed, the other empty.
PALETTE: #8A4F5C, #E4DDD0, #C9B48A.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: fast, no-nonsense steps.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 4.16 Pengungsi Ishwara (`npc_frostgate_refugee`)

Pengungsi dari Utara, Kota Perbatasan Frostgate. Warna kunci: mantel `#A8946F`, selimut `#7A6A7E`, rambut `#4A382C`.

**Overworld arah depan** → `assets/sprites/npc_frostgate_refugee_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a worn-out human refugee man in his thirties, thin, stubble, messy dark-brown hair, hollow anxious eyes. Wearing a torn tan travel coat, a faded plum blanket wrapped around both shoulders like a cloak, cloth wrappings on the hands, patched trousers, broken boots tied with string.
HANDS: holding the blanket closed in front of the chest.
PALETTE: #A8946F, #7A6A7E, #4A382C.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: tired, dragging steps, shivering.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall. Natural standing height, arms close to the body, total figure width no more than half of its height; never squashed or squat.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

## 5. Melengkapi arah yang kurang

17 NPC ini sudah tampil dengan gambarnya sendiri, tetapi sebagian arahnya masih salinan arah terdekat, jadi mereka tidak terlihat menoleh. Lampirkan gambar arah depannya, lalu jalankan prompt bagian 2 untuk arah berikut. Simpan sebagai `assets/sprites/{id}_overworld_{arah}.jpeg`.

| Tokoh | ID | Arah yang kurang |
|---|---|---|
| Bu Renata | `npc_misstown_grocer` | `backleft`, `back` |
| Ysolt | `npc_misstown_rune_seller` | `frontleft`, `left`, `backleft`, `back` |
| Tante Wila | `npc_misstown_innkeeper` | `frontleft`, `left`, `backleft`, `back` |
| Pak Hodge | `npc_vaelen_grocer` | `frontleft`, `left`, `backleft`, `back` |
| Mira Tanduk | `npc_vaelen_armorer` | `frontleft`, `left`, `backleft`, `back` |
| Tobin | `npc_vaelen_rune_seller` | `frontleft`, `left`, `backleft`, `back` |
| Nyonya Greta | `npc_vaelen_innkeeper` | `frontleft`, `left`, `backleft`, `back` |
| Sersan Pell | `npc_aethelgard_grocer` | `frontleft`, `left`, `backleft`, `back` |
| Hilde Palu | `npc_aethelgard_armorer` | `frontleft`, `left`, `backleft`, `back` |
| Kopral Dunn | `npc_aethelgard_innkeeper` | `frontleft`, `left`, `backleft`, `back` |
| Nimue | `npc_sylvanveil_grocer` | `frontleft`, `left`, `backleft`, `back` |
| Corin | `npc_sylvanveil_armorer` | `frontleft`, `left`, `backleft`, `back` |
| Sael | `npc_sylvanveil_rune_seller` | `frontleft`, `left`, `backleft`, `back` |
| Ivara | `npc_sylvanveil_innkeeper` | `frontleft`, `left`, `backleft`, `back` |
| Pengungsi Ishwara | `npc_frostgate_refugee` | `frontleft`, `left`, `backleft`, `back` |
| Pak Ivar | `npc_frostgate_grocer` | `frontleft`, `left`, `backleft`, `back` |
| Bu Sigrid | `npc_frostgate_innkeeper` | `frontleft`, `left`, `backleft`, `back` |

Jumlah gambar: 66. Setelah disimpan, jalankan `python tools/build_sprite_sheets.py`, lalu `python tools/build_placeholder_sprites.py`.
