# Master Prompt Visual Chapter 2: Tokoh dan NPC Wilayah Barat

Prompt ditulis dalam bahasa Inggris supaya lebih patuh di Leonardo AI dan Nano Banana. Tiap blok sudah lengkap: salin, tempel, jalankan.

- [1. Cara pakai](#1-cara-pakai)
- [2. Prompt arah](#2-prompt-arah)
- [3. Enam tokoh Chapter 2](#3-enam-tokoh-chapter-2)
- [4. NPC Chapter 2](#4-npc-chapter-2)
- [5. Daftar file target](#5-daftar-file-target)

## 1. Cara pakai

**Urutan per tokoh**

1. Buat potret `neutral` (hanya enam tokoh utama). Ini acuan wajah dan baju.
2. Buat overworld **arah depan** dengan potret itu sebagai gambar referensi.
3. Buat empat arah lain memakai prompt di bagian 2, dengan sheet arah depan sebagai referensi. Arah kanan tidak perlu: game mencerminkan arah kiri.
4. Buat battle sheet dengan sheet arah depan sebagai referensi.
5. Simpan sheet mentah sebagai **`.jpeg`** di `assets/sprites/`, lalu jalankan `python tools/build_sprite_sheets.py` dari folder proyek. Skrip itu membuang latar hijau dan menulis `.png` yang dibaca game. Jangan menyimpan sheet mentah langsung sebagai `.png`.

**Ukuran:** rasio 4:3. Chapter 1 memakai 2304x1728 (sel 576x576); skrip mengecilkannya menjadi 128x128 per frame. Potret 1:1, minimal 512x512.

**Arti tiap sel di game**

| Sheet | Baris 1 | Baris 2 | Baris 3 |
|---|---|---|---|
| Overworld | Diam (4) | Jalan (4) | Lari (4); untuk NPC jalan cepat |
| Battle | Kuda-kuda (4) | Ancang-ancang (serangan 1-4) | Mengayun, kena, gerak lanjutan, kembali (serangan 5-8) |

NPC tetap butuh baris ketiga karena game membaca 12 sel per arah. Isinya jalan cepat, jadi gerakannya tetap hanya diam dan jalan.

**Periksa sebelum menyimpan**

- Tepat 12 sel, satu tokoh per sel, ukurannya sama, dan tidak ada yang melewati batas sel. Potongan yang tumpah ke sel sebelah dibuang skrip.
- Kaki menjadi titik terbawah. Skrip menempelkan piksel terbawah ke tanah, jadi ujung tombak yang lebih rendah dari kaki membuat tokoh melayang.
- Hijau pada baju tetap redup. Hijau yang jauh lebih kuat daripada merah dan birunya (selisih di atas 35) ikut terhapus bersama latar. Semua kode warna di dokumen ini aman.
- Pada lari arah depan dan belakang, dada di sel 2 dan 4 baris ketiga menghadap lurus; game hanya memakai dua sel itu.
- Battle sheet menghadap **kiri** di semua sel.

**Negative prompt** (untuk alat yang punya kolomnya, misalnya Leonardo AI):

```text
text, letters, numbers, watermark, logo, grid lines, cell borders, frame, cast shadow, drop shadow, ground, floor, scenery, gradient background, checkerboard, glow on background, bright green clothing, neon green, extra limbs, duplicate character, cropped body, cropped weapon, inconsistent scale, blurry, 3D render, photorealistic
```

## 2. Prompt arah

Dipakai semua tokoh dan NPC. Lampirkan sheet arah depan tokohnya sebagai referensi, lalu ganti `{id}` di nama file dengan ID tokoh. Kelima arah harus ada; sebelum lengkap, skrip belum membuat sheet barunya.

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

## 3. Enam tokoh Chapter 2

### 3.1 Lyra (`char_ch2_lyra`)

Half-Elf, 19 tahun, pemandu kabut dan kurir Misstown. Ceria dan gesit, tapi gampang merasa bukan milik siapa-siapa.

Warna kunci: rambut `#8A6E58`, syal hijau lumut `#6B7348`, rompi `#7A5230`, kemeja `#E8DFC8`, celana `#4A4F58`.

**Potret `neutral`** → `assets/portraits/char_ch2_lyra_neutral.png`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
CHARACTER: a 19-year-old half-elf courier girl, slim and agile, short slightly pointed ears (clearly shorter than a full elf's), chin-length tousled ash-brown hair with one thin braid tied behind the head, warm hazel eyes, a light dusting of freckles. Wearing a long moss-green scarf wrapped twice around the neck with both ends hanging down the back, a fitted brown leather vest over an off-white short-sleeved linen shirt, dark slate-grey trousers, worn knee-high brown leather boots, fingerless brown gloves, a slim belt with a small map case centered at the back.
PALETTE: #8A6E58, #6B7348, #7A5230, #E8DFC8, #4A4F58.
EXPRESSION: calm, alert, the faint start of a friendly smile.
FRAMING: square 1:1, head and upper chest, body turned slightly, face toward the viewer, top of the hair fully inside the frame, shoulders cropped by the bottom edge, soft top-left light.
One person only. No weapon, no hands near the face, no text, no logo, no frame, no scenery.
```

**Ekspresi lain:** lampirkan potret `neutral`, lalu ganti `{EXPRESSION}` dengan isi tabel.

```text
Use the attached portrait as the exact reference. Same character, same face shape, hair, outfit, accessories, colors, framing, light-gray background and art style. ONLY CHANGE the facial expression and a slight head tilt. New expression: {EXPRESSION}. No text, no hands, no new objects.
```

| File | `{EXPRESSION}` |
|---|---|
| `assets/portraits/char_ch2_lyra_angry.png` | brows drawn together, jaw set, eyes hard and determined, protective rather than cruel |
| `assets/portraits/char_ch2_lyra_sad.png` | eyes lowered to one side, lips pressed together, chin sinking into the scarf |
| `assets/portraits/char_ch2_lyra_surprised.png` | eyes wide, brows high, lips parted as if mid-question |
| `assets/portraits/char_ch2_lyra_happy.png` | bright open grin, eyes slightly narrowed, head tilted |

**Overworld arah depan, tanpa senjata** → `assets/sprites/char_ch2_lyra_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a 19-year-old half-elf courier girl, slim and agile, short slightly pointed ears (clearly shorter than a full elf's), chin-length tousled ash-brown hair with one thin braid tied behind the head, warm hazel eyes, a light dusting of freckles. Wearing a long moss-green scarf wrapped twice around the neck with both ends hanging down the back, a fitted brown leather vest over an off-white short-sleeved linen shirt, dark slate-grey trousers, worn knee-high brown leather boots, fingerless brown gloves, a slim belt with a small map case centered at the back.
HANDS: completely empty and relaxed. NO weapon anywhere: not in hand, not on the belt, not on the back.
PALETTE: #8A6E58, #6B7348, #7A5230, #E8DFC8, #4A4F58.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, RUN (4 frames, seamless loop): 1 left foot driving forward with long stride, 2 both feet under the body at the passing pose, 3 right foot driving forward with long stride, 4 passing pose. Torso leans forward, free arms pump opposite to the legs, head and chest keep facing the same direction in all 4 frames.
MOTION: light, springy steps on the balls of the feet; the scarf ends lift slightly behind her.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

**Battle sheet, dengan senjata** → `assets/sprites/char_ch2_lyra_battle_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CHARACTER: a 19-year-old half-elf courier girl, slim and agile, short slightly pointed ears (clearly shorter than a full elf's), chin-length tousled ash-brown hair with one thin braid tied behind the head, warm hazel eyes, a light dusting of freckles. Wearing a long moss-green scarf wrapped twice around the neck with both ends hanging down the back, a fitted brown leather vest over an off-white short-sleeved linen shirt, dark slate-grey trousers, worn knee-high brown leather boots, fingerless brown gloves, a slim belt with a small map case centered at the back.
WEAPON: a pair of short straight twin daggers, one in each hand, plain steel blades about as long as her forearm. Same design and same size in every cell where it is visible.
PALETTE: #8A6E58, #6B7348, #7A5230, #E8DFC8, #4A4F58.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
The weapon must stay fully inside its own cell and must never point lower than the feet.
Row 1, BATTLE STANCE (4 frames, seamless loop):
  1. low fighting crouch facing left, front dagger raised at chest height, rear dagger held back in reverse grip
  2. same stance, body sinks slightly on the inhale
  3. same stance, lowest point of the breath, scarf ends drop
  4. same stance, rising back toward frame 1
Rows 2 and 3, ONE ATTACK in 8 consecutive frames (cells 5 to 12):
  5. weight shifts to the back foot, front dagger pulls in
  6. torso twists away from the enemy, both daggers drawn back at the hip
  7. deepest coil, rear arm fully back, front foot light
  8. front foot pushes off, body starts to unwind
  9. forward lunge, front dagger slashing across to the left
  10. full extension to the left, front dagger at the end of its cut, rear dagger beginning its own
  11. second cut: rear dagger crosses through to the left, body low over the front knee
  12. stepping back into the fighting crouch, both daggers returning to guard
EFFECTS: none. No slash trails, no magic bolts, no sparks, no motion blur, no flying arrows or objects; the game draws those separately.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 3.2 Garrick (`char_ch2_garrick`)

Manusia, 35 tahun, kapten kavaleri Vaelen. Galak di mulut, lembut ke kuda. Jarang tersenyum.

Warna kunci: rambut `#5A3A28`, jaket biru tua `#26365C`, baja `#9AA3AE`, celana `#B59A6C`, kancing kuningan `#B08A45`.

**Potret `neutral`** → `assets/portraits/char_ch2_garrick_neutral.png`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
CHARACTER: a 35-year-old human cavalry captain, broad-shouldered and tall, short swept-back dark chestnut hair with a little grey at the temples, short trimmed beard, steel-grey eyes, a weathered tanned face. Wearing a dark navy-blue knee-length cavalry jacket with a high collar and dull brass buttons, a plain steel breastplate worn over it, steel shoulder guards on both shoulders, tan riding trousers, tall black riding boots, brown leather gauntlets, a wide brown belt.
PALETTE: #5A3A28, #26365C, #9AA3AE, #B59A6C, #B08A45.
EXPRESSION: stern, level stare, mouth a flat line, one brow a touch lower.
FRAMING: square 1:1, head and upper chest, body turned slightly, face toward the viewer, top of the hair fully inside the frame, shoulders cropped by the bottom edge, soft top-left light.
One person only. No weapon, no hands near the face, no text, no logo, no frame, no scenery.
```

**Ekspresi lain:** lampirkan potret `neutral`, lalu ganti `{EXPRESSION}` dengan isi tabel.

```text
Use the attached portrait as the exact reference. Same character, same face shape, hair, outfit, accessories, colors, framing, light-gray background and art style. ONLY CHANGE the facial expression and a slight head tilt. New expression: {EXPRESSION}. No text, no hands, no new objects.
```

| File | `{EXPRESSION}` |
|---|---|
| `assets/portraits/char_ch2_garrick_angry.png` | deep scowl, teeth clenched, nostrils flared, shouting an order |
| `assets/portraits/char_ch2_garrick_sad.png` | gaze dropped, brow softened, jaw tight, holding grief in |
| `assets/portraits/char_ch2_garrick_surprised.png` | brows shot up, mouth slightly open, guard suddenly down |
| `assets/portraits/char_ch2_garrick_happy.png` | a small reluctant half-smile under the beard, eyes warm |

**Overworld arah depan, tanpa senjata** → `assets/sprites/char_ch2_garrick_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a 35-year-old human cavalry captain, broad-shouldered and tall, short swept-back dark chestnut hair with a little grey at the temples, short trimmed beard, steel-grey eyes, a weathered tanned face. Wearing a dark navy-blue knee-length cavalry jacket with a high collar and dull brass buttons, a plain steel breastplate worn over it, steel shoulder guards on both shoulders, tan riding trousers, tall black riding boots, brown leather gauntlets, a wide brown belt.
HANDS: completely empty and relaxed. NO weapon anywhere: not in hand, not on the belt, not on the back.
PALETTE: #5A3A28, #26365C, #9AA3AE, #B59A6C, #B08A45.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, RUN (4 frames, seamless loop): 1 left foot driving forward with long stride, 2 both feet under the body at the passing pose, 3 right foot driving forward with long stride, 4 passing pose. Torso leans forward, free arms pump opposite to the legs, head and chest keep facing the same direction in all 4 frames.
MOTION: heavy, measured, straight-backed steps of a man used to the saddle; jacket hem sways.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

**Battle sheet, dengan senjata** → `assets/sprites/char_ch2_garrick_battle_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CHARACTER: a 35-year-old human cavalry captain, broad-shouldered and tall, short swept-back dark chestnut hair with a little grey at the temples, short trimmed beard, steel-grey eyes, a weathered tanned face. Wearing a dark navy-blue knee-length cavalry jacket with a high collar and dull brass buttons, a plain steel breastplate worn over it, steel shoulder guards on both shoulders, tan riding trousers, tall black riding boots, brown leather gauntlets, a wide brown belt.
WEAPON: a cavalry lance with a plain dark wooden shaft and a narrow leaf-shaped steel head; the WHOLE lance is no longer than his own body height. Same design and same size in every cell where it is visible.
PALETTE: #5A3A28, #26365C, #9AA3AE, #B59A6C, #B08A45.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
The weapon must stay fully inside its own cell and must never point lower than the feet.
Row 1, BATTLE STANCE (4 frames, seamless loop):
  1. wide braced stance facing left, lance held in both hands at waist height, pointing left and slightly up
  2. same stance, shoulders rise on the inhale
  3. same stance, top of the breath, lance tip lifts a little
  4. same stance, settling back toward frame 1
Rows 2 and 3, ONE ATTACK in 8 consecutive frames (cells 5 to 12):
  5. rear hand slides back along the shaft
  6. lance drawn back past the hip, torso turning away
  7. deepest draw, weight fully on the back leg, shaft close to the body
  8. front foot plants forward, hips begin to drive
  9. explosive thrust to the left, arms extending
  10. full extension to the left, lance head at its farthest point, front knee bent deep
  11. lance twisting free, arms still forward
  12. pulling the lance back to the braced stance
EFFECTS: none. No slash trails, no magic bolts, no sparks, no motion blur, no flying arrows or objects; the game draws those separately.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 3.3 Elara (`char_ch2_elara`)

Elf, 214 tahun (tampak awal 20-an), penyihir kabut Sylvanveil. Tenang dan lembut, tegas kalau orangnya terancam.

Warna kunci: rambut `#E4EAF2`, gaun putih `#F2F4F8`, panel biru langit `#8EBFE6`, perak `#B8C2CE`, permata `#A9DDF5`.

**Potret `neutral`** → `assets/portraits/char_ch2_elara_neutral.png`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
CHARACTER: an elf mist mage who looks in her early twenties, slender and graceful, long pointed elf ears, very long straight silver-white hair reaching the waist with a soft pale-blue tint at the tips, calm ice-blue eyes, fair skin. Wearing a flowing ankle-length white gown with sky-blue panels down the front and wide sky-blue sleeve cuffs, a thin silver circlet with one small pale-blue gem at the center of the forehead, a narrow silver belt, soft white shoes.
PALETTE: #E4EAF2, #F2F4F8, #8EBFE6, #B8C2CE, #A9DDF5.
EXPRESSION: serene, gentle and watchful, lips closed.
FRAMING: square 1:1, head and upper chest, body turned slightly, face toward the viewer, top of the hair fully inside the frame, shoulders cropped by the bottom edge, soft top-left light.
One person only. No weapon, no hands near the face, no text, no logo, no frame, no scenery.
```

**Ekspresi lain:** lampirkan potret `neutral`, lalu ganti `{EXPRESSION}` dengan isi tabel.

```text
Use the attached portrait as the exact reference. Same character, same face shape, hair, outfit, accessories, colors, framing, light-gray background and art style. ONLY CHANGE the facial expression and a slight head tilt. New expression: {EXPRESSION}. No text, no hands, no new objects.
```

| File | `{EXPRESSION}` |
|---|---|
| `assets/portraits/char_ch2_elara_angry.png` | brows lowered, eyes sharp and cold, chin raised in command |
| `assets/portraits/char_ch2_elara_sad.png` | eyes half closed and glistening, a faint sorrowful smile that does not hold |
| `assets/portraits/char_ch2_elara_surprised.png` | eyes wide with quiet wonder, lips just parted |
| `assets/portraits/char_ch2_elara_happy.png` | soft warm smile, eyes gently curved |

**Overworld arah depan, tanpa senjata** → `assets/sprites/char_ch2_elara_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: an elf mist mage who looks in her early twenties, slender and graceful, long pointed elf ears, very long straight silver-white hair reaching the waist with a soft pale-blue tint at the tips, calm ice-blue eyes, fair skin. Wearing a flowing ankle-length white gown with sky-blue panels down the front and wide sky-blue sleeve cuffs, a thin silver circlet with one small pale-blue gem at the center of the forehead, a narrow silver belt, soft white shoes.
HANDS: completely empty and relaxed. NO weapon anywhere: not in hand, not on the belt, not on the back.
PALETTE: #E4EAF2, #F2F4F8, #8EBFE6, #B8C2CE, #A9DDF5.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, RUN (4 frames, seamless loop): 1 left foot driving forward with long stride, 2 both feet under the body at the passing pose, 3 right foot driving forward with long stride, 4 passing pose. Torso leans forward, free arms pump opposite to the legs, head and chest keep facing the same direction in all 4 frames.
MOTION: smooth gliding steps, gown hem and long hair trailing a beat behind.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

**Battle sheet, dengan senjata** → `assets/sprites/char_ch2_elara_battle_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CHARACTER: an elf mist mage who looks in her early twenties, slender and graceful, long pointed elf ears, very long straight silver-white hair reaching the waist with a soft pale-blue tint at the tips, calm ice-blue eyes, fair skin. Wearing a flowing ankle-length white gown with sky-blue panels down the front and wide sky-blue sleeve cuffs, a thin silver circlet with one small pale-blue gem at the center of the forehead, a narrow silver belt, soft white shoes.
WEAPON: a tall slender mist staff of pale willow wood whose top curls around one pale-blue crystal; the staff is no taller than she is. Same design and same size in every cell where it is visible.
PALETTE: #E4EAF2, #F2F4F8, #8EBFE6, #B8C2CE, #A9DDF5.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
The weapon must stay fully inside its own cell and must never point lower than the feet.
Row 1, BATTLE STANCE (4 frames, seamless loop):
  1. upright casting stance facing left, staff held vertical in front, free hand open toward the left
  2. same stance, staff rises slightly
  3. same stance, top of the breath, sleeves and hair lift softly
  4. same stance, settling back toward frame 1
Rows 2 and 3, ONE ATTACK in 8 consecutive frames (cells 5 to 12):
  5. free hand draws back toward the crystal
  6. staff tilts back over the shoulder, body turning away
  7. staff raised, both hands on it, sleeves falling open
  8. weight moves to the front foot, staff starts to swing down
  9. staff sweeps forward to the left
  10. staff pointed straight to the left, arm fully extended, hair and sleeves blown forward; the crystal itself is brighter but NOTHING leaves it
  11. holding the point, sleeves settling
  12. drawing the staff back upright to the casting stance
EFFECTS: none. No slash trails, no magic bolts, no sparks, no motion blur, no flying arrows or objects; the game draws those separately.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 3.4 Bramwell (`char_ch2_bramwell`)

Manusia, 41 tahun, alkemis Aethelgard. Pelupa, antusias, tangannya selalu bekas ledakan.

Warna kunci: rambut `#8A4F30`, mantel oker `#C08A3A`, kemeja `#EFE6CF`, kulit `#6A4527`, ramuan kuning `#D8C24A`.

**Potret `neutral`** → `assets/portraits/char_ch2_bramwell_neutral.png`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
CHARACTER: a 41-year-old human alchemist, thin and slightly stooped, messy curly reddish-brown hair sticking out at the sides, light stubble, round wire-rimmed glasses, curious amber-brown eyes, faint soot smudges on the cheeks. Wearing a knee-length ochre coat with singed hems and rolled cuffs, a cream shirt with a loose dark-brown neck ribbon, a brown leather bandolier of small corked vials across the chest, dark brown trousers, scuffed ankle boots, thick brown work gloves.
PALETTE: #8A4F30, #C08A3A, #EFE6CF, #6A4527, #D8C24A.
EXPRESSION: absent-minded, mildly curious, one brow raised above the glasses.
FRAMING: square 1:1, head and upper chest, body turned slightly, face toward the viewer, top of the hair fully inside the frame, shoulders cropped by the bottom edge, soft top-left light.
One person only. No weapon, no hands near the face, no text, no logo, no frame, no scenery.
```

**Ekspresi lain:** lampirkan potret `neutral`, lalu ganti `{EXPRESSION}` dengan isi tabel.

```text
Use the attached portrait as the exact reference. Same character, same face shape, hair, outfit, accessories, colors, framing, light-gray background and art style. ONLY CHANGE the facial expression and a slight head tilt. New expression: {EXPRESSION}. No text, no hands, no new objects.
```

| File | `{EXPRESSION}` |
|---|---|
| `assets/portraits/char_ch2_bramwell_angry.png` | flustered glare over the top of the glasses, mouth open in warning |
| `assets/portraits/char_ch2_bramwell_sad.png` | shoulders dropped, looking over the rims, mouth a thin tired line |
| `assets/portraits/char_ch2_bramwell_surprised.png` | glasses slipping down the nose, eyes huge, delighted shock |
| `assets/portraits/char_ch2_bramwell_happy.png` | wide toothy grin, eyes sparkling |

**Overworld arah depan, tanpa senjata** → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a 41-year-old human alchemist, thin and slightly stooped, messy curly reddish-brown hair sticking out at the sides, light stubble, round wire-rimmed glasses, curious amber-brown eyes, faint soot smudges on the cheeks. Wearing a knee-length ochre coat with singed hems and rolled cuffs, a cream shirt with a loose dark-brown neck ribbon, a brown leather bandolier of small corked vials across the chest, dark brown trousers, scuffed ankle boots, thick brown work gloves.
HANDS: completely empty and relaxed. NO weapon anywhere: not in hand, not on the belt, not on the back.
PALETTE: #8A4F30, #C08A3A, #EFE6CF, #6A4527, #D8C24A.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, RUN (4 frames, seamless loop): 1 left foot driving forward with long stride, 2 both feet under the body at the passing pose, 3 right foot driving forward with long stride, 4 passing pose. Torso leans forward, free arms pump opposite to the legs, head and chest keep facing the same direction in all 4 frames.
MOTION: quick, slightly clumsy shuffling steps, leaning forward; coat tails flap.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

**Battle sheet, dengan senjata** → `assets/sprites/char_ch2_bramwell_battle_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CHARACTER: a 41-year-old human alchemist, thin and slightly stooped, messy curly reddish-brown hair sticking out at the sides, light stubble, round wire-rimmed glasses, curious amber-brown eyes, faint soot smudges on the cheeks. Wearing a knee-length ochre coat with singed hems and rolled cuffs, a cream shirt with a loose dark-brown neck ribbon, a brown leather bandolier of small corked vials across the chest, dark brown trousers, scuffed ankle boots, thick brown work gloves.
WEAPON: one round glass alchemy flask filled with amber-yellow liquid, about the size of his fist, cork sealed. Same design and same size in every cell where it is visible.
PALETTE: #8A4F30, #C08A3A, #EFE6CF, #6A4527, #D8C24A.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
The weapon must stay fully inside its own cell and must never point lower than the feet.
Row 1, BATTLE STANCE (4 frames, seamless loop):
  1. nervous crouched stance facing left, flask held up in the front hand, other hand shielding it
  2. same stance, flask bobs slightly
  3. same stance, top of the breath, head tilts
  4. same stance, settling back toward frame 1
Rows 2 and 3, ONE ATTACK in 8 consecutive frames (cells 5 to 12):
  5. shakes the flask, liquid swirling
  6. arm pulls back behind the head
  7. deepest wind-up, front arm out for balance, weight on the back foot
  8. stepping forward, throwing arm starts coming over
  9. throwing arm whips forward to the left, flask still in hand
  10. arm fully extended to the left, hand OPEN and EMPTY, the flask is already gone and NOT drawn anywhere
  11. follow-through, body bent forward, throwing hand still empty
  12. a fresh flask from the bandolier already in hand, returning to stance
EFFECTS: none. No slash trails, no magic bolts, no sparks, no motion blur, no flying arrows or objects; the game draws those separately.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 3.5 Thalion (`char_ch2_thalion`)

Elf, 131 tahun (tampak pertengahan 20-an), pemanah hutan Sylvanveil. Datar dan hemat kata, diam-diam senang kalau ditanya.

Warna kunci: rambut `#C9B98C`, jubah hijau hutan `#465A40`, jaket kulit `#5A3F2A`, tunik `#B5AA94`, celana `#45464C`.

**Potret `neutral`** → `assets/portraits/char_ch2_thalion_neutral.png`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
CHARACTER: an elf archer who looks in his mid-twenties, tall and lean, long pointed elf ears, straight ash-blond hair tied low behind the neck with loose strands framing the face, narrow grey-violet eyes, sharp calm features. Wearing a muted forest-green hooded cloak reaching the calves with the hood DOWN on the shoulders, a dark brown leather jerkin over a grey-beige tunic, brown leather bracers on both forearms, dark grey trousers, soft tall brown boots, a brown quiver worn centered on the back.
PALETTE: #C9B98C, #465A40, #5A3F2A, #B5AA94, #45464C.
EXPRESSION: unreadable deadpan, eyes half lidded, very still.
FRAMING: square 1:1, head and upper chest, body turned slightly, face toward the viewer, top of the hair fully inside the frame, shoulders cropped by the bottom edge, soft top-left light.
One person only. No weapon, no hands near the face, no text, no logo, no frame, no scenery.
```

**Ekspresi lain:** lampirkan potret `neutral`, lalu ganti `{EXPRESSION}` dengan isi tabel.

```text
Use the attached portrait as the exact reference. Same character, same face shape, hair, outfit, accessories, colors, framing, light-gray background and art style. ONLY CHANGE the facial expression and a slight head tilt. New expression: {EXPRESSION}. No text, no hands, no new objects.
```

| File | `{EXPRESSION}` |
|---|---|
| `assets/portraits/char_ch2_thalion_angry.png` | eyes narrowed to slits, brows low, quiet cold warning |
| `assets/portraits/char_ch2_thalion_sad.png` | gaze turned aside, brows pinched, lips tight |
| `assets/portraits/char_ch2_thalion_surprised.png` | eyes a little wider than usual, one brow raised, the rest of the face barely moving |
| `assets/portraits/char_ch2_thalion_happy.png` | the smallest one-sided smile, eyes softened |

**Overworld arah depan, tanpa senjata** → `assets/sprites/char_ch2_thalion_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: an elf archer who looks in his mid-twenties, tall and lean, long pointed elf ears, straight ash-blond hair tied low behind the neck with loose strands framing the face, narrow grey-violet eyes, sharp calm features. Wearing a muted forest-green hooded cloak reaching the calves with the hood DOWN on the shoulders, a dark brown leather jerkin over a grey-beige tunic, brown leather bracers on both forearms, dark grey trousers, soft tall brown boots, a brown quiver worn centered on the back.
HANDS: completely empty and relaxed. NO bow and NO visible arrows; only the closed quiver on the back.
PALETTE: #C9B98C, #465A40, #5A3F2A, #B5AA94, #45464C.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, RUN (4 frames, seamless loop): 1 left foot driving forward with long stride, 2 both feet under the body at the passing pose, 3 right foot driving forward with long stride, 4 passing pose. Torso leans forward, free arms pump opposite to the legs, head and chest keep facing the same direction in all 4 frames.
MOTION: silent, even, low-effort steps; the cloak hangs almost still and lifts only when running.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

**Battle sheet, dengan senjata** → `assets/sprites/char_ch2_thalion_battle_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CHARACTER: an elf archer who looks in his mid-twenties, tall and lean, long pointed elf ears, straight ash-blond hair tied low behind the neck with loose strands framing the face, narrow grey-violet eyes, sharp calm features. Wearing a muted forest-green hooded cloak reaching the calves with the hood DOWN on the shoulders, a dark brown leather jerkin over a grey-beige tunic, brown leather bracers on both forearms, dark grey trousers, soft tall brown boots, a brown quiver worn centered on the back.
WEAPON: an arcane longbow of pale runewood with faint silver-blue runes along the limbs; the bow is no taller than three quarters of his body height. Same design and same size in every cell where it is visible.
PALETTE: #C9B98C, #465A40, #5A3F2A, #B5AA94, #45464C.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
The weapon must stay fully inside its own cell and must never point lower than the feet.
Row 1, BATTLE STANCE (4 frames, seamless loop):
  1. side-on archer stance facing left, bow lowered diagonally in the front hand, rear hand near the quiver
  2. same stance, shoulders rise slightly
  3. same stance, top of the breath, cloak shifts
  4. same stance, settling back toward frame 1
Rows 2 and 3, ONE ATTACK in 8 consecutive frames (cells 5 to 12):
  5. pulls an arrow from the quiver
  6. arrow nocked, bow rising toward the left
  7. bow raised to the left, string half drawn
  8. full draw, string at the cheek, aiming left
  9. string just released, fingers open, arrow still touching the bow
  10. bow arm straight to the left, string slack, the arrow is already gone and NOT drawn anywhere
  11. follow-through, rear hand drifting behind the ear, bow tipping forward
  12. lowering the bow back to the stance
EFFECTS: none. No slash trails, no magic bolts, no sparks, no motion blur, no flying arrows or objects; the game draws those separately.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 3.6 Talia (`char_ch2_talia`)

Manusia, 22 tahun, pedagang dan juru taksir Misstown. Cerewet soal uang, jujur soal timbangan.

Warna kunci: rambut `#CFA35A`, baret dan rompi marun `#7A2E3A`, blus `#F0E6D2`, rok `#9A7A3E`, buku kas `#4A3550`.

**Potret `neutral`** → `assets/portraits/char_ch2_talia_neutral.png`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
CHARACTER: a 22-year-old human merchant girl, petite and lively, shoulder-length wavy honey-blond hair, bright hazel eyes, a pencil tucked behind one ear. Wearing a soft maroon beret, a cream blouse with puffed sleeves, a fitted maroon waistcoat with small brass buttons, a mustard-brown calf-length skirt, brown lace-up ankle boots, a coin pouch at the belt.
PALETTE: #CFA35A, #7A2E3A, #F0E6D2, #9A7A3E, #4A3550.
EXPRESSION: cool appraising look, one brow up, as if pricing the viewer.
FRAMING: square 1:1, head and upper chest, body turned slightly, face toward the viewer, top of the hair fully inside the frame, shoulders cropped by the bottom edge, soft top-left light.
One person only. No weapon, no hands near the face, no text, no logo, no frame, no scenery.
```

**Ekspresi lain:** lampirkan potret `neutral`, lalu ganti `{EXPRESSION}` dengan isi tabel.

```text
Use the attached portrait as the exact reference. Same character, same face shape, hair, outfit, accessories, colors, framing, light-gray background and art style. ONLY CHANGE the facial expression and a slight head tilt. New expression: {EXPRESSION}. No text, no hands, no new objects.
```

| File | `{EXPRESSION}` |
|---|---|
| `assets/portraits/char_ch2_talia_angry.png` | cheeks puffed, brows knitted, about to call out a cheat |
| `assets/portraits/char_ch2_talia_sad.png` | eyes down, mouth turned down, trying to look fine |
| `assets/portraits/char_ch2_talia_surprised.png` | jaw dropped, eyes round, beret slipping back |
| `assets/portraits/char_ch2_talia_happy.png` | triumphant grin, eyes gleaming, beret tilted |

**Overworld arah depan, tanpa senjata** → `assets/sprites/char_ch2_talia_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a 22-year-old human merchant girl, petite and lively, shoulder-length wavy honey-blond hair, bright hazel eyes, a pencil tucked behind one ear. Wearing a soft maroon beret, a cream blouse with puffed sleeves, a fitted maroon waistcoat with small brass buttons, a mustard-brown calf-length skirt, brown lace-up ankle boots, a coin pouch at the belt.
HANDS: a thick closed ledger book with a dark plum cover, held flat against her chest with one arm in every cell; the other arm is empty and swings naturally. NO weapon anywhere.
PALETTE: #CFA35A, #7A2E3A, #F0E6D2, #9A7A3E, #4A3550.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, RUN (4 frames, seamless loop): 1 left foot driving forward with long stride, 2 both feet under the body at the passing pose, 3 right foot driving forward with long stride, 4 passing pose. Torso leans forward, free arms pump opposite to the legs, head and chest keep facing the same direction in all 4 frames.
MOTION: brisk, businesslike little steps; skirt swings.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

Battle sheet belum dibuat. Talia baru bisa bertarung setelah bergabung di Chapter 3 atau 6; sampai sheet-nya ada, ia tampil sebagai placeholder di arena.

## 4. NPC Chapter 2

NPC hanya memakai overworld sheet. Entri NPC tidak punya path potret, jadi tidak ada promptnya di sini.

### 4.1 Wali Kota Misstown: Wali Kota Corvin (`npc_misstown_mayor`)

Warna kunci: jubah ungu `#5E3A78`, emas `#C9A04A`, rambut `#8A7F74`.

**Overworld arah depan** → `assets/sprites/npc_misstown_mayor_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a stout middle-aged human man in his fifties with a round belly, full ruddy cheeks, a neat grey-brown moustache and goatee, thinning grey-brown hair combed back, friendly tired eyes. Wearing a luxurious ankle-length violet silk robe with wide gold-embroidered trim down the front and on the cuffs, a broad gold sash over the belly, a heavy gold chain of office centered on the chest, soft dark shoes.
HANDS: clasped over the belly, holding nothing.
PALETTE: #5E3A78, #C9A04A, #8A7F74.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: slow, self-important steps with the belly leading.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 4.2 Tetua Elf Sylvanveil: Tetua Faelar (`npc_sylvanveil_elder`)

Warna kunci: rambut `#ECEFF0`, jubah hijau tua `#34493A`, mahkota perak `#C2CAD2`.

**Overworld arah depan** → `assets/sprites/npc_sylvanveil_elder_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: an ancient elf elder, tall and thin, long pointed elf ears, perfectly straight white hair falling past the waist, a solemn ageless narrow face with fine lines, pale grey eyes. Wearing a heavy ankle-length deep-green ceremonial robe with subtle silver leaf embroidery along the hem, long hanging sleeves, a delicate silver crown shaped like intertwined branches.
HANDS: hidden inside the joined sleeves, no staff.
PALETTE: #ECEFF0, #34493A, #C2CAD2.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: very slow, dignified gliding steps, robe hem barely moving.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 4.3 Pemimpin Vaelen: Adipati Roderic (`npc_vaelen_duke`)

Warna kunci: mantel cokelat emas `#A8783A`, kerah bulu `#D8C6A0`, tunik `#4E3826`.

**Overworld arah depan** → `assets/sprites/npc_vaelen_duke_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a sturdy human lord in his late fifties, weathered farmer's tan, short silver-streaked brown hair, a full short beard, heavy brows, steady brown eyes. Wearing a long golden-brown commander's coat with a fur-trimmed collar and wheat-ear embroidery on both lapels, a dark leather tunic beneath, a wide belt with a plain round brass buckle, brown riding boots.
HANDS: empty, no sword and no scabbard.
PALETTE: #A8783A, #D8C6A0, #4E3826.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: firm, unhurried strides with a straight back.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 4.4 Kepala Alkimia Aethelgard: Quill (`npc_aethelgard_rune_seller`)

> Di cerita, alkemis utama Aethelgard adalah Bramwell sendiri. Karena itu desain ini dipasang ke Quill, asistennya yang menjaga Bengkel Alkimia dan Rune. Kacamatanya persegi supaya tidak tertukar dengan Bramwell.

Warna kunci: celemek `#6E4A2C`, kemeja `#4A5A62`, rambut `#2E2A2C`.

**Overworld arah depan** → `assets/sprites/npc_aethelgard_rune_seller_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a wiry craftsperson in their thirties, short spiky black hair dusted with ash, a lean clever face with one eyebrow visibly singed off, dark brown eyes behind thick square work spectacles. Wearing a heavy brown leather apron with burn marks reaching the shins, a rolled-sleeve dark teal-grey work shirt, long leather gloves, a tool belt centered at the front, sturdy dark boots.
HANDS: empty, no flask and no tool.
PALETTE: #6E4A2C, #4A5A62, #2E2A2C.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: busy, short practical steps, slightly bent forward.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 4.5 Warga 1, pedagang Misstown: Bu Renata (`npc_misstown_grocer`)

Warna kunci: kerudung dan gaun `#6F8FA6`, blus `#EFE7D6`, rambut `#6A3428`.

**Overworld arah depan** → `assets/sprites/npc_misstown_grocer_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a cheerful human woman in her forties, plump and energetic, dark auburn hair in a round bun, rosy cheeks, brown eyes. Wearing a fog-blue headscarf knotted at the back, a cream blouse, a fog-blue ankle-length dress, a white waist apron with two pockets, brown clogs.
HANDS: empty, relaxed in front of the apron.
PALETTE: #6F8FA6, #EFE7D6, #6A3428.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: bustling quick steps, apron swinging.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 4.6 Warga 2, petani Vaelen: Pak Hodge (`npc_vaelen_grocer`)

Warna kunci: topi jerami `#D9B868`, kemeja `#A8584A`, overall `#6B5138`.

**Overworld arah depan** → `assets/sprites/npc_vaelen_grocer_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a lean human farmer in his sixties, sun-browned wrinkled skin, bushy white eyebrows, short white hair, squinting kind eyes. Wearing a wide-brimmed woven straw hat, a faded red-checked shirt with rolled sleeves, brown overalls patched at both knees, a tan neckerchief, muddy brown boots.
HANDS: empty, no pitchfork and no tool.
PALETTE: #D9B868, #A8584A, #6B5138.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: relaxed, slightly bow-legged rolling walk.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

### 4.7 Warga 3, penjaga gerbang: Penjaga Gerbang Elf (`npc_sylvanveil_guard`)

Warna kunci: baju besi `#AEB8C0`, tunik dan jubah `#5F7562`, rambut `#DCCB98`.

**Overworld arah depan** → `assets/sprites/npc_sylvanveil_guard_overworld_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, overworld field sprite.
CHARACTER: a young-looking elf guard, tall and upright, long pointed elf ears, pale blond hair in a single long braid down the center of the back, cold blue-grey eyes. Wearing a light silver-grey breastplate with a leaf motif, matching small shoulder guards on both sides, a muted sage-green tunic and short cape, white trousers, grey greaves, a thin silver headband.
HANDS: empty at the sides, no spear and no sword, this sheet is weaponless.
PALETTE: #AEB8C0, #5F7562, #DCCB98.
DIRECTION: every one of the 12 cells faces straight toward the viewer (front view).
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; only chest, shoulders and cloth move by a pixel or two, feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward contact, 2 passing pose with feet together, 3 right foot forward contact, 4 passing pose. Free arms swing opposite to the legs.
Row 3, BRISK WALK (4 frames, seamless loop): same order as row 2 but quicker: slightly longer stride, body leaning forward a little. Still a walk, not a run.
MOTION: precise, upright, almost marching steps.
VIEW: top-down 35-degree isometric JRPG camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any bright or saturated green on the character; all greens are muted and dark.
```

## 5. Daftar file target

Kolom "Dibaca game" sama persis dengan path di `characters.json` (`overworld_sprite`, `battle_sheet`) dan `npcs.json` (`overworld_sprite`).

| Tokoh | Sheet mentah dari AI (`assets/sprites/`) | Dibaca game (`assets/sprites/`) |
|---|---|---|
| Lyra | `char_ch2_lyra_overworld_sheet.jpeg` (depan)<br>`char_ch2_lyra_overworld_frontleft.jpeg`<br>`char_ch2_lyra_overworld_left.jpeg`<br>`char_ch2_lyra_overworld_backleft.jpeg`<br>`char_ch2_lyra_overworld_back.jpeg` | `char_ch2_lyra_overworld_sheet.png` |
| Lyra (battle) | `char_ch2_lyra_battle_sheet.jpeg` | `char_ch2_lyra_battle_sheet.png` |
| Garrick | `char_ch2_garrick_overworld_sheet.jpeg` (depan)<br>`char_ch2_garrick_overworld_frontleft.jpeg`<br>`char_ch2_garrick_overworld_left.jpeg`<br>`char_ch2_garrick_overworld_backleft.jpeg`<br>`char_ch2_garrick_overworld_back.jpeg` | `char_ch2_garrick_overworld_sheet.png` |
| Garrick (battle) | `char_ch2_garrick_battle_sheet.jpeg` | `char_ch2_garrick_battle_sheet.png` |
| Elara | `char_ch2_elara_overworld_sheet.jpeg` (depan)<br>`char_ch2_elara_overworld_frontleft.jpeg`<br>`char_ch2_elara_overworld_left.jpeg`<br>`char_ch2_elara_overworld_backleft.jpeg`<br>`char_ch2_elara_overworld_back.jpeg` | `char_ch2_elara_overworld_sheet.png` |
| Elara (battle) | `char_ch2_elara_battle_sheet.jpeg` | `char_ch2_elara_battle_sheet.png` |
| Bramwell | `char_ch2_bramwell_overworld_sheet.jpeg` (depan)<br>`char_ch2_bramwell_overworld_frontleft.jpeg`<br>`char_ch2_bramwell_overworld_left.jpeg`<br>`char_ch2_bramwell_overworld_backleft.jpeg`<br>`char_ch2_bramwell_overworld_back.jpeg` | `char_ch2_bramwell_overworld_sheet.png` |
| Bramwell (battle) | `char_ch2_bramwell_battle_sheet.jpeg` | `char_ch2_bramwell_battle_sheet.png` |
| Thalion | `char_ch2_thalion_overworld_sheet.jpeg` (depan)<br>`char_ch2_thalion_overworld_frontleft.jpeg`<br>`char_ch2_thalion_overworld_left.jpeg`<br>`char_ch2_thalion_overworld_backleft.jpeg`<br>`char_ch2_thalion_overworld_back.jpeg` | `char_ch2_thalion_overworld_sheet.png` |
| Thalion (battle) | `char_ch2_thalion_battle_sheet.jpeg` | `char_ch2_thalion_battle_sheet.png` |
| Talia | `char_ch2_talia_overworld_sheet.jpeg` (depan)<br>`char_ch2_talia_overworld_frontleft.jpeg`<br>`char_ch2_talia_overworld_left.jpeg`<br>`char_ch2_talia_overworld_backleft.jpeg`<br>`char_ch2_talia_overworld_back.jpeg` | `char_ch2_talia_overworld_sheet.png` |
| Wali Kota Corvin | `npc_misstown_mayor_overworld_sheet.jpeg` (depan)<br>`npc_misstown_mayor_overworld_frontleft.jpeg`<br>`npc_misstown_mayor_overworld_left.jpeg`<br>`npc_misstown_mayor_overworld_backleft.jpeg`<br>`npc_misstown_mayor_overworld_back.jpeg` | `npc_misstown_mayor_overworld_sheet.png` |
| Tetua Faelar | `npc_sylvanveil_elder_overworld_sheet.jpeg` (depan)<br>`npc_sylvanveil_elder_overworld_frontleft.jpeg`<br>`npc_sylvanveil_elder_overworld_left.jpeg`<br>`npc_sylvanveil_elder_overworld_backleft.jpeg`<br>`npc_sylvanveil_elder_overworld_back.jpeg` | `npc_sylvanveil_elder_overworld_sheet.png` |
| Adipati Roderic | `npc_vaelen_duke_overworld_sheet.jpeg` (depan)<br>`npc_vaelen_duke_overworld_frontleft.jpeg`<br>`npc_vaelen_duke_overworld_left.jpeg`<br>`npc_vaelen_duke_overworld_backleft.jpeg`<br>`npc_vaelen_duke_overworld_back.jpeg` | `npc_vaelen_duke_overworld_sheet.png` |
| Quill | `npc_aethelgard_rune_seller_overworld_sheet.jpeg` (depan)<br>`npc_aethelgard_rune_seller_overworld_frontleft.jpeg`<br>`npc_aethelgard_rune_seller_overworld_left.jpeg`<br>`npc_aethelgard_rune_seller_overworld_backleft.jpeg`<br>`npc_aethelgard_rune_seller_overworld_back.jpeg` | `npc_aethelgard_rune_seller_overworld_sheet.png` |
| Bu Renata | `npc_misstown_grocer_overworld_sheet.jpeg` (depan)<br>`npc_misstown_grocer_overworld_frontleft.jpeg`<br>`npc_misstown_grocer_overworld_left.jpeg`<br>`npc_misstown_grocer_overworld_backleft.jpeg`<br>`npc_misstown_grocer_overworld_back.jpeg` | `npc_misstown_grocer_overworld_sheet.png` |
| Pak Hodge | `npc_vaelen_grocer_overworld_sheet.jpeg` (depan)<br>`npc_vaelen_grocer_overworld_frontleft.jpeg`<br>`npc_vaelen_grocer_overworld_left.jpeg`<br>`npc_vaelen_grocer_overworld_backleft.jpeg`<br>`npc_vaelen_grocer_overworld_back.jpeg` | `npc_vaelen_grocer_overworld_sheet.png` |
| Penjaga Gerbang Elf | `npc_sylvanveil_guard_overworld_sheet.jpeg` (depan)<br>`npc_sylvanveil_guard_overworld_frontleft.jpeg`<br>`npc_sylvanveil_guard_overworld_left.jpeg`<br>`npc_sylvanveil_guard_overworld_backleft.jpeg`<br>`npc_sylvanveil_guard_overworld_back.jpeg` | `npc_sylvanveil_guard_overworld_sheet.png` |

Potret langsung dibaca game tanpa skrip, dari `portrait_prefix`:

| Tokoh | File (`assets/portraits/`) |
|---|---|
| Lyra | `char_ch2_lyra_neutral.png`<br>`char_ch2_lyra_angry.png`<br>`char_ch2_lyra_sad.png`<br>`char_ch2_lyra_surprised.png`<br>`char_ch2_lyra_happy.png` |
| Garrick | `char_ch2_garrick_neutral.png`<br>`char_ch2_garrick_angry.png`<br>`char_ch2_garrick_sad.png`<br>`char_ch2_garrick_surprised.png`<br>`char_ch2_garrick_happy.png` |
| Elara | `char_ch2_elara_neutral.png`<br>`char_ch2_elara_angry.png`<br>`char_ch2_elara_sad.png`<br>`char_ch2_elara_surprised.png`<br>`char_ch2_elara_happy.png` |
| Bramwell | `char_ch2_bramwell_neutral.png`<br>`char_ch2_bramwell_angry.png`<br>`char_ch2_bramwell_sad.png`<br>`char_ch2_bramwell_surprised.png`<br>`char_ch2_bramwell_happy.png` |
| Thalion | `char_ch2_thalion_neutral.png`<br>`char_ch2_thalion_angry.png`<br>`char_ch2_thalion_sad.png`<br>`char_ch2_thalion_surprised.png`<br>`char_ch2_thalion_happy.png` |
| Talia | `char_ch2_talia_neutral.png`<br>`char_ch2_talia_angry.png`<br>`char_ch2_talia_sad.png`<br>`char_ch2_talia_surprised.png`<br>`char_ch2_talia_happy.png` |

Jumlah gambar: 65 overworld (13 tokoh dan NPC, masing-masing 5 arah), 5 battle sheet, dan 30 potret.

File `{id}_sheet.png` (`sprite_sheet`, 8 arah) tidak perlu dibuat. Game hanya memakainya bila overworld atau battle sheet belum ada.
