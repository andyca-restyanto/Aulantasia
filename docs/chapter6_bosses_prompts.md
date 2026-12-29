# Prompt Visual: Bos Baru Chapter 6

Prompt untuk tujuh bos Chapter 6: sprite pertarungan semuanya, ditambah sprite peta dan potret Gubernur Hadrik. Berkas lain: [Rekrutan](chapter6_characters_prompts.md) · [NPC](chapter6_npcs_prompts.md) · [Monster](chapter6_monsters_prompts.md) · [Bos](chapter6_bosses_prompts.md).

- [Daftar bos](#daftar-bos)
- [Cara pakai](#cara-pakai)
- [Empat arah lain](#empat-arah-lain)
- [Perbaikan](#perbaikan)
- [Memasang ke game](#memasang-ke-game)

## Daftar bos

| Nama | ID | Tempat | Ukuran di arena |
|---|---|---|---|
| Kapten Rurik | `enemy_ch6_rurik` | Dustmarch, story 10 | normal |
| Induk Bunga Kelabu | `boss_ch6_gray_bloom` | Rumah Kaca Kelabu, story 17 | 2,6 kali |
| Penunggang Tanpa Nama | `boss_ch6_nameless_rider` | Makam Penunggang, story 20 | 1,5 kali |
| Raksasa Aether Kedua | `boss_ch6_second_construct` | Bengkel Dalam, story 25 | 1,8 kali |
| Komandan Straub | `enemy_ch6_straub` | Halaman Aethelgard, story 26 | normal |
| Induk Lamprey | `boss_ch6_canal_mother` | Kanal Bawah, story 28 | 1,9 kali |
| Gubernur Hadrik | `boss_ch6_hadrik` | Ujung dermaga Misstown, story 29 | 1,15 kali |

Ukuran di arena diatur game (`proportion` di `monsters.json`), jadi semua bos digambar setinggi 78% sel. Jangan membuatnya lebih besar di gambarnya.

## Cara pakai

1. Lampirkan gambar yang disebut di tiap prompt. Lampiran sheet komandan hanya untuk **gaya dan susunan kisi**.
2. Rasio 4:3, mis. 2304x1728, simpan `.jpeg`. Semua sel sprite pertarungan menghadap **kiri**.
3. Rurik dan Straub meniru sprite petanya di [berkas NPC](chapter6_npcs_prompts.md), dan Induk Lamprey meniru Lamprey Kanal di [berkas monster](chapter6_monsters_prompts.md). Buat gambar acuannya dulu.

**Periksa sebelum menyimpan:** tepat 12 sel berukuran sama, telapak kaki sejajar di tiap baris, tidak ada hijau di badan, dan tidak ada teks maupun bayangan lantai.

Semua gambar di berkas ini juga bisa dibuat lewat OpenRouter. Tanpa `--dry-run`, tiap gambar memotong saldo (sekitar $0,042), dan yang sudah ada dilewati:

```
python tools/openrouter_ch6.py --group bosses --dry-run
```

## 1. Kapten Rurik

Perwira yang membakar kafilah Samir. Kaki kirinya pincang dan ditopang besi. Sekarang meminjam gambar kapten Zepharion.

Warna kunci: #8C1C2B crimson, #C8A878 sand, #26242E black steel, #A8AEB8 steel, #6E7078 grey hair.

### Kapten Rurik: sprite pertarungan

Simpan → `assets/sprites/ch6/enemy_ch6_rurik_battle_sheet.jpeg`

Lampirkan → `assets/sprites/ch6/npc_ch6_rurik_overworld_sheet.jpeg`, `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
The FIRST attached sheet is the character: keep the same face, hair, outfit, colors, proportions and pixel size. The SECOND attached sheet shows ONLY the battle layout, camera angle and pixel art style; nothing of the person in it remains.
CHARACTER: a 46-year-old human army captain man, hard and gaunt, sunburnt skin, cropped iron-grey hair, a burn scar on the left jaw, cold hazel eyes, wearing a crimson officer coat bleached by sand, a black steel chest plate, a sand-coloured desert cape, a medal bar with one medal missing, a steel leg brace on his LEFT leg, black trousers and dusty boots. No bright or saturated green anywhere on the figure.
WEAPON: one long curved officer sabre with a brass guard, held in the front hand. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #8C1C2B crimson, #C8A878 sand, #26242E black steel, #A8AEB8 steel, #6E7078 grey hair.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: dueling stance facing left with the weight on the good leg, the sabre level, the braced leg stiff behind. Only a small movement from cell to cell. The feet or base never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: the braced leg drags back a little.
Cell 6: the sabre circles low to the right.
Cell 7: the sabre drawn far back at waist height, cape lifting.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: pushes off the good leg, leaning forward.
Cell 10: HIT: a wide flat slash to the left covering a whole row, arm fully extended.
Cell 11: the sabre finishes behind the front shoulder.
Cell 12: drags the braced leg back under him, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

## 2. Induk Bunga Kelabu

Tanaman raksasa sumber racun kelabu. Pulih tiap giliran kecuali terkena api, dan memanggil Penjaga Duri. Sheet sementaranya masih laba-laba.

Warna kunci: #C8C4CC ash white, #5A2E5E dark violet, #6E2A3E wine, #C04A8A dim magenta, #7A5A3E dry vine.

### Induk Bunga Kelabu: sprite pertarungan

Simpan → `assets/sprites/ch6/boss_ch6_gray_bloom_battle_sheet.jpeg`

Lampirkan → `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW creature or machine; nothing of the body, face, armour or weapon in that sheet remains.
CREATURE: a giant carnivorous poison flower, NOT a spider, NOT a human: one enormous half-open blossom with thick ash-white petals edged in dark violet, a round throat ringed with ivory thorns glowing dim magenta deep inside, a swollen dark-wine bulb body wrapped in dry brown vines, a skirt of broken greenhouse glass and iron frame stuck in its roots, six root feet gripping the baseline. No bright or saturated green anywhere on the figure.
WEAPON: two long thorned vines growing from the bulb; they always stay attached to the body. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #C8C4CC ash white, #5A2E5E dark violet, #6E2A3E wine, #C04A8A dim magenta, #7A5A3E dry vine.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are a seamless idle loop: rooted wide facing left, both vines curled up in front, the petals opening and closing slowly. Only a small movement from cell to cell. The feet or base never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: the petals close tightly.
Cell 6: the bulb leans back to the right, vines pulled in.
Cell 7: the blossom opens to its widest, vines raised over the top.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: the whole bulb tips forward on its roots.
Cell 10: HIT: both thorned vines lash out to the left at full length, still inside the cell.
Cell 11: the vines sweep down across the front.
Cell 12: the blossom sags back, vines curling up, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

## 3. Penunggang Tanpa Nama

Pendiri Vaelen yang menjaga terompetnya. Ia menguji, bukan membenci. Berdiri tanpa kuda, karena kudanya tidak terlihat.

Warna kunci: #A8A08E silver bronze, #3E3A6E indigo, #F0EDE4 white plume, #8AC0E8 sky-blue light, #5A4A38 old leather.

### Penunggang Tanpa Nama: sprite pertarungan

Simpan → `assets/sprites/ch6/boss_ch6_nameless_rider_battle_sheet.jpeg`

Lampirkan → `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW character; nothing of the body, face, armour or weapon in that sheet remains.
CHARACTER: the spirit of an ancient plains rider king standing on foot, tall and majestic, nobody visible inside the armour: weathered silver-bronze lamellar armour, a closed helmet with a long white horsehair plume and no face, only two calm sky-blue lights, a long torn indigo cloak with a worn silver horse embroidered on it, a white fur collar, old riding boots with large spurs. The figure is solid and opaque. No bright or saturated green anywhere on the figure.
WEAPON: one very long cavalry lance with a broad silver head and an indigo pennant below it, held with both hands. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #A8A08E silver bronze, #3E3A6E indigo, #F0EDE4 white plume, #8AC0E8 sky-blue light, #5A4A38 old leather.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: solemn upright guard facing left, the lance held diagonally, the cloak and plume moving slowly. Only a small movement from cell to cell. The feet or base never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: bows the helmet once.
Cell 6: the lance lowers until it is level.
Cell 7: the lance drawn far back to the right, cloak rising.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: charges one great stride as if riding a horse.
Cell 10: HIT: the lance thrusts to the left at full reach, body low behind it.
Cell 11: holds the thrust, plume falling forward.
Cell 12: raises the lance back to the diagonal, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

## 4. Raksasa Aether Kedua

Buatan Falk. Zirah uapnya retak oleh tiga sihir air. Lampirkan juga raksasa pertama supaya terlihat satu keluarga, tetapi versi ini lebih ramping dan bersenjata palu.

Warna kunci: #2E2C34 black iron, #A8623A copper, #E0A83C amber light, #4D3A66 violet navy, #8E929C steel.

### Raksasa Aether Kedua: sprite pertarungan

Simpan → `assets/sprites/ch6/boss_ch6_second_construct_battle_sheet.jpeg`

Lampirkan → `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`, `assets/sprites/boss_aethelgard_construct_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
Use the FIRST attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW creature or machine; nothing of the body, face, armour or weapon in that sheet remains.
The SECOND attached sheet shows the FIRST war machine of the same maker: keep a family resemblance in materials and craftsmanship, but the silhouette, head and weapon are the new ones described below.
CREATURE: an improved giant steam-powered war machine, the second of its kind: a tall black iron torso with a riveted boiler belly and a round thick glass window showing amber light, a small horned head with three amber lenses in a triangle, two exhaust-pipe stubs on the back, orange-brown copper plates over the joints, a violet-navy painted shoulder plate with an iron anchor emblem, one huge steam-piston hammer arm and one three-fingered clamp arm, heavy digitigrade iron legs. No smoke or steam is drawn. No bright or saturated green anywhere on the figure.
WEAPON: the steam-piston hammer that is its front arm; it always stays attached to the body. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #2E2C34 black iron, #A8623A copper, #E0A83C amber light, #4D3A66 violet navy, #8E929C steel.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are a seamless idle loop: standing wide facing left, hammer arm bent in front, clamp arm open, the boiler window dimming and brightening slightly. Only a small movement from cell to cell. The feet or base never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: the piston pulls the hammer in.
Cell 6: the torso turns to the right with the hammer arm.
Cell 7: the hammer arm raised above the head, piston fully open.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: one iron foot stamps forward.
Cell 10: HIT: the hammer slams down in front on the left, the torso bent over it.
Cell 11: the piston closes, the hammer still pressed down.
Cell 12: the torso straightens, hammer lifting, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

## 5. Komandan Straub

Menahan Isolde. Kasar tetapi menyerah saat kalah.

Warna kunci: #26242E black steel, #4D3A66 violet navy, #7A1620 dark red, #A8AEB8 steel, #C8B48C blond grey.

### Komandan Straub: sprite pertarungan

Simpan → `assets/sprites/ch6/enemy_ch6_straub_battle_sheet.jpeg`

Lampirkan → `assets/sprites/ch6/npc_ch6_straub_overworld_sheet.jpeg`, `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
The FIRST attached sheet is the character: keep the same face, hair, outfit, colors, proportions and pixel size. The SECOND attached sheet shows ONLY the battle layout, camera angle and pixel art style; nothing of the person in it remains.
CHARACTER: a 50-year-old human fortress commander man, thickset with a heavy jaw, ruddy skin, a short blond-grey beard, a bald head, small blue eyes, wearing heavy black steel half-plate over a violet-navy coat, an iron anchor emblem on the chest, a dark red fur-trimmed cape, thick gauntlets and greaves. No bright or saturated green anywhere on the figure.
WEAPON: one massive two-handed fortress greatsword with a wide dull-steel blade and a black cross guard. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #26242E black steel, #4D3A66 violet navy, #7A1620 dark red, #A8AEB8 steel, #C8B48C blond grey.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: heavy stance facing left, the greatsword held upright beside the shoulder with both hands. Only a small movement from cell to cell. The feet or base never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: grinds the rear foot.
Cell 6: the greatsword tilts back over the shoulder.
Cell 7: the blade far behind the back, chest open.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: storms forward, cape flying.
Cell 10: HIT: a huge overhead cleave down to the left, arms extended.
Cell 11: the blade rests low in front, he glares over it.
Cell 12: heaves the sword back to the shoulder, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

## 6. Induk Lamprey

Mengisap darah untuk pulih dan memanggil dua anaknya. Lampirkan Lamprey Kanal yang sudah jadi supaya terlihat sebagai induknya.

Warna kunci: #3E566E slate blue, #7A5A44 rusty brown, #9E2E3A dark red, #F4ECD8 ivory teeth, #C8C4B8 pale egg sac.

### Induk Lamprey: sprite pertarungan

Simpan → `assets/sprites/ch6/boss_ch6_canal_mother_battle_sheet.jpeg`

Lampirkan → `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`, `assets/sprites/ch6/mon_ch6_canal_lamprey_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
Use the FIRST attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW creature or machine; nothing of the body, face, armour or weapon in that sheet remains.
The SECOND attached sheet shows her brood: keep the same species, skin colors and mouth shape, but she is far older, heavier and scarred as described below.
CREATURE: a colossal ancient lamprey mother, many times older than her brood: a massive coiled slate-blue body with rusty-brown blotches and hanging folds of scarred skin, a rust-eaten ship chain and an old anchor wrapped around the neck, a huge round dark-red mouth with five rings of ivory teeth, a crown of long pale barbels around the mouth, four tiny white eyes in two pairs, ragged side fins like torn sails, rows of pale egg sacs along the belly, no legs. No bright or saturated green anywhere on the figure.
WEAPON: her giant ringed mouth and heavy tail; no held weapon. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #3E566E slate blue, #7A5A44 rusty brown, #9E2E3A dark red, #F4ECD8 ivory teeth, #C8C4B8 pale egg sac.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are a seamless idle loop: towering over her own coiled tail facing left, barbels waving, the mouth rings opening and closing slowly. Only a small movement from cell to cell. The feet or base never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: the head sinks between the coils.
Cell 6: the body winds back to the right, the anchor chain tightening.
Cell 7: the mouth opens to its widest, all five tooth rings visible.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: the coils release, the body surges forward.
Cell 10: HIT: the giant mouth clamps at the far left, neck stretched.
Cell 11: the head drags down and back.
Cell 12: coils up again, head high, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

## 7. Gubernur Hadrik

Bos terakhir Chapter 6 dan penguasa Barat. Ia berjalan dan berbicara di peta, jadi butuh sprite peta juga.

Warna kunci: #26242E black steel, #4D3A66 violet navy, #C8963C gold, #8C1C2B crimson, #A8AEB8 steel.

### Gubernur Hadrik (`boss_ch6_hadrik`): sprite peta

Simpan → `assets/sprites/ch6/boss_ch6_hadrik_overworld_sheet.jpeg`

Lampirkan → `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a 55-year-old human governor man, huge and imposing, broad chest, tanned skin like an old sea captain, slicked-back iron-black hair with a white streak on each side, a full trimmed black-and-white beard, cruel pale-blue eyes, a gold ring in one ear. Wearing ornate black steel plate armour with gold rims over a violet-navy admiral coat, a large iron anchor emblem on the chest, a heavy ship chain worn across the body like a sash, a crimson cape with a black fur collar, black gauntlets and tall armoured boots. No bright or saturated green anywhere on the figure.
HANDS: both hands empty and relaxed at the sides. No weapon and no tool in the hands.
PALETTE: #26242E black steel, #4D3A66 violet navy, #C8963C gold, #8C1C2B crimson, #A8AEB8 steel.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Gubernur Hadrik: sprite pertarungan

Simpan → `assets/sprites/ch6/boss_ch6_hadrik_battle_sheet.jpeg`

Lampirkan → `assets/sprites/ch6/boss_ch6_hadrik_overworld_sheet.jpeg`, `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
The FIRST attached sheet is the character: keep the same face, hair, outfit, colors, proportions and pixel size. The SECOND attached sheet shows ONLY the battle layout, camera angle and pixel art style; nothing of the person in it remains.
CHARACTER: a 55-year-old human governor man, huge and imposing, broad chest, tanned skin like an old sea captain, slicked-back iron-black hair with a white streak on each side, a full trimmed black-and-white beard, cruel pale-blue eyes, a gold ring in one ear. Wearing ornate black steel plate armour with gold rims over a violet-navy admiral coat, a large iron anchor emblem on the chest, a heavy ship chain worn across the body like a sash, a crimson cape with a black fur collar, black gauntlets and tall armoured boots. No bright or saturated green anywhere on the figure.
WEAPON: one long black-and-gold war spear with a broad anchor-shaped steel head, held with both hands. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #26242E black steel, #4D3A66 violet navy, #C8963C gold, #8C1C2B crimson, #A8AEB8 steel.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: proud wide stance facing left, the anchor spear held level at the hip with both hands, chin raised. Only a small movement from cell to cell. The feet or base never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: the chain sash lifts as he breathes in.
Cell 6: the spear draws back along the right side.
Cell 7: raises the spear above the shoulder, cape spreading.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: a long crushing stride forward.
Cell 10: HIT: the anchor head thrusts and sweeps to the left at full reach.
Cell 11: the spear drops low, dragging back.
Cell 12: plants himself again, spear level, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Gubernur Hadrik: potret

Simpan → `assets/portraits/ch6/boss_ch6_hadrik_neutral.jpg`

Lampirkan → `assets/sprites/ch6/boss_ch6_hadrik_overworld_sheet.jpeg`, `assets/portraits/hero_01_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains.
CHARACTER: a 55-year-old human governor man, huge and imposing, broad chest, tanned skin like an old sea captain, slicked-back iron-black hair with a white streak on each side, a full trimmed black-and-white beard, cruel pale-blue eyes, a gold ring in one ear. Wearing ornate black steel plate armour with gold rims over a violet-navy admiral coat, a large iron anchor emblem on the chest, a heavy ship chain worn across the body like a sash, a crimson cape with a black fur collar, black gauntlets and tall armoured boots. No bright or saturated green anywhere on the figure. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #26242E black steel, #4D3A66 violet navy, #C8963C gold, #8C1C2B crimson, #A8AEB8 steel.
EXPRESSION: cold arrogant calm, chin raised. Natural proportions, natural clearly drawn eyes of equal size.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

**angry**

Simpan → `assets/portraits/ch6/boss_ch6_hadrik_angry.jpg`

Lampirkan → `assets/portraits/ch6/boss_ch6_hadrik_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: roaring rage, beard bristling, eyes burning.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad**

Simpan → `assets/portraits/ch6/boss_ch6_hadrik_sad.jpg`

Lampirkan → `assets/portraits/ch6/boss_ch6_hadrik_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: a bitter defeated look, eyes turned aside.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised**

Simpan → `assets/portraits/ch6/boss_ch6_hadrik_surprised.jpg`

Lampirkan → `assets/portraits/ch6/boss_ch6_hadrik_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: disbelief, brows high, jaw slack.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy**

Simpan → `assets/portraits/ch6/boss_ch6_hadrik_happy.jpg`

Lampirkan → `assets/portraits/ch6/boss_ch6_hadrik_neutral.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a cruel satisfied smirk.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

Potret bos **belum terlihat di game**, karena kotak dialog hanya membaca `characters.json`. Kerjakan paling akhir.

## Empat arah lain

Hanya untuk Hadrik (`boss_ch6_hadrik`), satu-satunya bos yang berjalan di peta dengan spritenya sendiri. Ganti `{id}` dengan ID tokohnya; isi promptnya tidak perlu diubah. Buat keempat arah satu tokoh sekaligus: begitu ada satu gambar arah, arah yang belum ada hanya meminjam gambar terdekat. Arah kanan dicerminkan oleh game.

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
   python tools/build_sprite_sheets.py --only boss_ch6_ enemy_ch6_
   ```

2. Arahkan data game dari gambar sementara ke gambar baru. Yang gambarnya belum ada dibiarkan, jadi aman dijalankan berulang:

   ```
   python tools/link_ch6_art.py
   ```

3. Lengkapi sisanya, lalu buka Godot supaya gambarnya diimpor. Langkah pertama sengaja dijalankan dua kali: letak wajah harus dicatat dulu sebelum arah yang belum digambar bisa dihitung dari gambar depannya.

   ```
   python tools/build_placeholder_sprites.py --only boss_ch6_ enemy_ch6_
   python tools/build_sprite_faces.py
   python tools/build_placeholder_sprites.py --only boss_ch6_ enemy_ch6_
   python tools/build_sprite_normals.py --only boss_ch6_ enemy_ch6_
   python tools/build_pixel_sprites.py --only boss_ch6_ enemy_ch6_
   ```

Hadrik baru memakai sprite petanya setelah **kelima arahnya** ada; sebelum itu yang berganti hanya sprite pertarungannya.
