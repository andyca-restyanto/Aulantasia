# Master Prompt Visual: Monster Liar Chapter 3

Prompt battle sheet untuk sembilan monster baru wilayah Central. Tiap blok sudah lengkap: salin, tempel, jalankan.

- [1. Cara pakai](#1-cara-pakai)
- [2. Prompt monster](#2-prompt-monster)
- [3. Daftar file](#3-daftar-file)

Kesembilannya sudah memakai gambar asli dari `assets/sprites/ch3/`. Prompt ini dipakai bila gambarnya ingin dibuat ulang. Potret dialog tidak diperlukan.

## 1. Cara pakai

1. Jalankan promptnya dengan rasio 4:3, disarankan 2304x1728 (sel 576x576). Lampirkan `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg` sebagai referensi **gaya dan susunan grid saja**.
2. Simpan hasilnya sebagai **`.jpeg`** di `assets/sprites/` dengan nama di atas promptnya.
3. Jalankan `python tools/build_sprite_sheets.py`, lalu `python tools/build_placeholder_sprites.py`. Gambar sementara otomatis terganti.
4. Buka proyek di Godot supaya file barunya diimpor. `monsters.json` tidak perlu diubah.

Baris 1 dipakai untuk diam, baris 2 ancang-ancang, baris 3 menyerang dan kembali bersiap. Semua sel menghadap **kiri**; game yang mencerminkannya.

**Periksa sebelum menyimpan:** tepat 12 sel berukuran sama, titik terbawah tiap sel adalah kaki atau alasnya, tidak ada warna hijau di badan, dan tidak ada teks maupun bayangan lantai.

**Bila grid meleset** (paling sering pada hewan berkaki empat), kirim perintah ini bersama gambarnya:

```text
Keep the exact same design, colors and pixel art style. Redraw it as a strict 4 columns x 3 rows grid of 12 equal square cells on a flat solid #00FF00 background, 4:3 landscape. Every cell shows the same creature at the same scale, facing left, feet on the same baseline, with empty margin on every side. Row 1 is idle breathing, row 2 is the wind-up, row 3 is the attack and return to idle. Nothing crosses a cell border.
```

**Negative prompt** (untuk alat yang punya kolomnya, misalnya Leonardo AI):

```text
text, letters, numbers, watermark, logo, grid lines, cell borders, frame, cast shadow, drop shadow, ground, floor, scenery, gradient background, checkerboard, glow on background, green fur, green clothing, green glow, moss, leaves, facing right, extra limbs, extra legs, duplicate character, cropped body, cropped weapon, cropped wings, inconsistent scale, detached particles, transparent mist, blurry, 3D render, photorealistic
```

## 2. Prompt monster

### 2.1 Vellum Moth (`mon_ch3_vellum_moth`)

Lorong rahasia Valenport, dataran, dan reruntuhan Aethel-Crown. Memakan tulisan: serangan khususnya menghabiskan 1 MP Rune sasarannya.

**Simpan gambar mentah** → `assets/sprites/mon_ch3_vellum_moth_battle_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG monster sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CREATURE: a moth as large as a dog whose wings are sheets of old parchment. Four torn cream vellum wings covered in lines of unreadable violet ink scribbles (never real letters), fuzzy tan body, pale brown head with feathery antennae, one round violet eye visible, six thin brown legs standing on the ground.
PALETTE: #E8D9B0, #CDB684, #7D6548, #A08660, #6A4A9C, #B45CFF. No green anywhere on the creature.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward unseen opponents beyond the left edge. Never flip, never turn toward the right or toward the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One creature per cell, centered horizontally, lowest point on the same baseline near the bottom of every cell, identical scale in all 12 cells, height about 75% of the cell, empty margin on every side. Nothing may touch or cross a cell border. The wings never touch the cell border.
Row 1, IDLE AND BREATHING (4 frames, seamless loop): wings folding open and closed slowly, antennae swaying.
Row 2, WIND-UP (4 consecutive frames): wings fold back tightly, head lowers, violet ink glows along the wing edges.
Row 3, ATTACK (4 consecutive frames): snaps forward to the left, wings clap shut like a closing book, proboscis jabs out, then wings open again. The last cell matches the first idle frame.
BACKGROUND: one flat solid #00FF00 in every cell, no grid lines, no text, no ground, no cast shadow, no glow spilling onto the background.
```

### 2.2 Sluice Lamprey (`mon_ch3_sluice_lamprey`)

Saluran air tua di bawah Valenport. Menggigit dan menyedot: sebagian kerusakannya menjadi HP-nya sendiri.

**Simpan gambar mentah** → `assets/sprites/mon_ch3_sluice_lamprey_battle_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG monster sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CREATURE: a thick eel-like lamprey standing up in an S curve from a shallow dark puddle that belongs to its own body shape. Slick teal-grey skin, pale belly stripe, a round pink sucker mouth ringed with small ivory teeth, two tiny yellow eyes, a ragged dorsal fin, no legs.
PALETTE: #4C7F8C, #A9C7B8, #B4566A, #3A1022, #F4ECD8, #FFE27A. No green anywhere on the creature.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward unseen opponents beyond the left edge. Never flip, never turn toward the right or toward the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One creature per cell, centered horizontally, lowest point on the same baseline near the bottom of every cell, identical scale in all 12 cells, height about 75% of the cell, empty margin on every side. Nothing may touch or cross a cell border. The puddle is the lowest point and stays small and flat.
Row 1, IDLE AND BREATHING (4 frames, seamless loop): body sways gently, mouth opens and closes a little.
Row 2, WIND-UP (4 consecutive frames): body coils down and back like a spring, mouth opens wide.
Row 3, ATTACK (4 consecutive frames): lunges to the left with the mouth fully open, clamps, shakes, then rises back. The last cell matches the first idle frame.
BACKGROUND: one flat solid #00FF00 in every cell, no grid lines, no text, no ground, no cast shadow, no glow spilling onto the background.
```

### 2.3 Hollow Scarecrow (`mon_ch3_hollow_scarecrow`)

Ladang sekitar Solis-Acre dan dataran tinggi. Menangkis: sering membalas penyerang jarak dekat. Senjata jauh dan sihir aman.

**Simpan gambar mentah** → `assets/sprites/mon_ch3_hollow_scarecrow_battle_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG monster sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CREATURE: a scarecrow that stands on a single wooden post, nobody inside. Straw-stuffed sack head with two glowing orange eye holes, tall crooked dark hat, torn plum-purple coat with an orange patch, straw poking out of the sleeves, stick arms. In its front hand a short rusty harvest sickle.
PALETTE: #D8C08A, #3F3148, #5B4A6E, #A06A3A, #6B4A2C, #E3E7EE. No green anywhere on the creature.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward unseen opponents beyond the left edge. Never flip, never turn toward the right or toward the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One creature per cell, centered horizontally, lowest point on the same baseline near the bottom of every cell, identical scale in all 12 cells, height about 75% of the cell, empty margin on every side. Nothing may touch or cross a cell border. The base of the post is on the same baseline in every cell.
Row 1, IDLE AND BREATHING (4 frames, seamless loop): coat and straw sway, the post never moves, head tilts slowly.
Row 2, WIND-UP (4 consecutive frames): body twists back around the post, sickle raised behind the head.
Row 3, ATTACK (4 consecutive frames): spins to the left, sickle sweeps in a wide low arc, straw strands trail attached to the sleeve, then stops swaying. The last cell matches the first idle frame.
BACKGROUND: one flat solid #00FF00 in every cell, no grid lines, no text, no ground, no cast shadow, no glow spilling onto the background.
```

### 2.4 Gilded Locust (`mon_ch3_gilded_locust`)

Dataran Central, dan jalan ke utara. Mencuri Potch, lalu kabur pada giliran kelima. Potch kembali bila ia dikalahkan.

**Simpan gambar mentah** → `assets/sprites/mon_ch3_gilded_locust_battle_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG monster sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CREATURE: a locust the size of a goat with a shell like polished gold coins. Long folded golden hind legs, pale gold wings, dark red eyes, a small brown leather coin purse hanging from its chest with one coin showing.
PALETTE: #C8951F, #E7B93A, #FBE79A, #8A6414, #8E1F3A, #7A4A2A. No green anywhere on the creature.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward unseen opponents beyond the left edge. Never flip, never turn toward the right or toward the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One creature per cell, centered horizontally, lowest point on the same baseline near the bottom of every cell, identical scale in all 12 cells, height about 75% of the cell, empty margin on every side. Nothing may touch or cross a cell border. It stays near the ground, the leap is no higher than a quarter of the cell.
Row 1, IDLE AND BREATHING (4 frames, seamless loop): antennae twitch, wings flicker, coin purse swings.
Row 2, WIND-UP (4 consecutive frames): hind legs compress, body lowers, front legs reach forward.
Row 3, ATTACK (4 consecutive frames): leaps low to the left and grabs with the front legs, holds one gold coin, then lands back. The last cell matches the first idle frame.
BACKGROUND: one flat solid #00FF00 in every cell, no grid lines, no text, no ground, no cast shadow, no glow spilling onto the background.
```

### 2.5 Slag Snail (`mon_ch3_slag_snail`)

Dataran tinggi dekat Ironhollow. Masuk cangkang: serangan senjata nyaris tak terasa, tetapi sihir tetap sakit.

**Simpan gambar mentah** → `assets/sprites/mon_ch3_slag_snail_battle_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG monster sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CREATURE: a heavy snail whose shell is cooled furnace slag. Dark charcoal spiral shell with glowing orange cracks, dusty mauve-brown soft body, two eye stalks with yellow tips, a trail of ember crumbs attached to the foot.
PALETTE: #4A4450, #5A525E, #FF8A2C, #FF5A1E, #7C5A52, #FFD04A. No green anywhere on the creature.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward unseen opponents beyond the left edge. Never flip, never turn toward the right or toward the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One creature per cell, centered horizontally, lowest point on the same baseline near the bottom of every cell, identical scale in all 12 cells, height about 75% of the cell, empty margin on every side. Nothing may touch or cross a cell border. The flat foot is always the lowest point.
Row 1, IDLE AND BREATHING (4 frames, seamless loop): eye stalks sway, the cracks in the shell glow brighter and dimmer.
Row 2, WIND-UP (4 consecutive frames): pulls the head into the shell, shell tilts back, cracks glow hot.
Row 3, ATTACK (4 consecutive frames): slams forward to the left with the shell edge, then the head comes out again. The last cell matches the first idle frame.
BACKGROUND: one flat solid #00FF00 in every cell, no grid lines, no text, no ground, no cast shadow, no glow spilling onto the background.
```

### 2.6 Prism Jelly (`mon_ch3_prism_jelly`)

Dataran tinggi dekat Caelum-Spire. Menyerap sihir: 60% kerusakan sihir menyembuhkannya. Kalahkan dengan senjata.

**Simpan gambar mentah** → `assets/sprites/mon_ch3_prism_jelly_battle_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG monster sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CREATURE: a jellyfish shaped like a cut crystal. The bell is a faceted gem in pale blue, pink and aqua with hard straight edges and a warm light core, five short solid tentacles in pink, yellow, sky blue, violet and orange that reach the ground. Opaque, not transparent.
PALETTE: #9FB8F2, #D9E6FF, #F0B6E4, #8FE3E0, #FF7AB0, #FFD166. No green anywhere on the creature.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward unseen opponents beyond the left edge. Never flip, never turn toward the right or toward the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One creature per cell, centered horizontally, lowest point on the same baseline near the bottom of every cell, identical scale in all 12 cells, height about 75% of the cell, empty margin on every side. Nothing may touch or cross a cell border. All facets are fully opaque with hard pixel edges.
Row 1, IDLE AND BREATHING (4 frames, seamless loop): bell pulses, tentacles curl slowly while their tips stay on the ground.
Row 2, WIND-UP (4 consecutive frames): bell squeezes narrow and tilts back, tentacles gather behind.
Row 3, ATTACK (4 consecutive frames): bell snaps open to the left, two tentacles whip forward, then settle. The last cell matches the first idle frame.
BACKGROUND: one flat solid #00FF00 in every cell, no grid lines, no text, no ground, no cast shadow, no glow spilling onto the background.
```

### 2.7 Rime Weaver (`mon_ch3_rime_weaver`)

Jalan bersalju ke Northwatch. Menjerat: sasarannya bisa kehilangan satu giliran.

**Simpan gambar mentah** → `assets/sprites/mon_ch3_rime_weaver_battle_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG monster sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CREATURE: a tall frost spider made of packed snow and ice. Round white-blue abdomen with blue crack lines, smaller ice-blue head with four deep blue eyes, two icicle fangs, eight long thin icy legs with sharp tips.
PALETTE: #DCECF8, #A9C8E4, #6F9CCC, #8FB4D8, #2B4CC0, #F4FBFF. No green anywhere on the creature.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward unseen opponents beyond the left edge. Never flip, never turn toward the right or toward the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One creature per cell, centered horizontally, lowest point on the same baseline near the bottom of every cell, identical scale in all 12 cells, height about 75% of the cell, empty margin on every side. Nothing may touch or cross a cell border. All eight legs stay inside the cell.
Row 1, IDLE AND BREATHING (4 frames, seamless loop): abdomen rises and falls, two front legs tap in turn.
Row 2, WIND-UP (4 consecutive frames): rears up, front four legs raised, abdomen curls under.
Row 3, ATTACK (4 consecutive frames): stabs to the left with both front legs, a short white silk strand attached to the leg tips, then returns. The last cell matches the first idle frame.
BACKGROUND: one flat solid #00FF00 in every cell, no grid lines, no text, no ground, no cast shadow, no glow spilling onto the background.
```

### 2.8 Lantern Wraith (`mon_ch3_lantern_wraith`)

Jalan ke Northwatch dan reruntuhan Aethel-Crown. Penyembuh: cahaya lampunya memulihkan teman. Dahulukan dia.

**Simpan gambar mentah** → `assets/sprites/mon_ch3_lantern_wraith_battle_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG monster sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CREATURE: a lost night watchman's ghost. Long slate-blue hooded coat that ends in solid ragged cloth strips touching the ground, dark empty hood with two tiny warm lights as eyes, one thin sleeve holding an old iron lantern with a bright golden flame in front of him. Solid, not transparent.
PALETTE: #46506E, #5D6A8E, #171A2A, #FFD98A, #FFE9A8, #FFC24A. No green anywhere on the creature.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward unseen opponents beyond the left edge. Never flip, never turn toward the right or toward the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One creature per cell, centered horizontally, lowest point on the same baseline near the bottom of every cell, identical scale in all 12 cells, height about 75% of the cell, empty margin on every side. Nothing may touch or cross a cell border. The lantern never hangs lower than the hem of the coat.
Row 1, IDLE AND BREATHING (4 frames, seamless loop): coat strips sway, the lantern swings a little, the flame flickers.
Row 2, WIND-UP (4 consecutive frames): pulls the lantern back behind the hip, hood bows.
Row 3, ATTACK (4 consecutive frames): swings the lantern to the left in a short arc, flame flares inside the glass, then lowers it. The last cell matches the first idle frame.
BACKGROUND: one flat solid #00FF00 in every cell, no grid lines, no text, no ground, no cast shadow, no glow spilling onto the background.
```

### 2.9 Crownless Armor (`mon_ch3_crownless_armor`)

Reruntuhan Aethel-Crown. Bangkit sekali dengan 40% HP setelah dikalahkan.

**Simpan gambar mentah** → `assets/sprites/mon_ch3_crownless_armor_battle_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG monster sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CREATURE: an empty suit of old royal plate armor with no head, only darkness in the neck hole. Tarnished brass-grey plates, torn wine-red half cape on the far shoulder, a broken golden crown hanging from the belt, a heavy chipped longsword held with both gauntlets.
PALETTE: #8B8468, #B5AD8C, #6B2438, #171A2A, #E2B94E, #C9CED8. No green anywhere on the creature.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward unseen opponents beyond the left edge. Never flip, never turn toward the right or toward the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One creature per cell, centered horizontally, lowest point on the same baseline near the bottom of every cell, identical scale in all 12 cells, height about 75% of the cell, empty margin on every side. Nothing may touch or cross a cell border. The sword tip never goes lower than the boots. Nothing is drawn where the head would be.
Row 1, IDLE AND BREATHING (4 frames, seamless loop): plates shift slightly, cape sways, sword tip dips and rises.
Row 2, WIND-UP (4 consecutive frames): steps back, sword drawn high over the far shoulder.
Row 3, ATTACK (4 consecutive frames): steps in to the left with a heavy downward cut, blade stops above the ground, then recovers. The last cell matches the first idle frame.
BACKGROUND: one flat solid #00FF00 in every cell, no grid lines, no text, no ground, no cast shadow, no glow spilling onto the background.
```

## 3. Daftar file

| ID | Gambar mentah | Dibaca game |
|---|---|---|
| `mon_ch3_vellum_moth` | `mon_ch3_vellum_moth_battle_sheet.jpeg` | `mon_ch3_vellum_moth_battle_sheet.png` (arena), `mon_ch3_vellum_moth_sheet.png` (peta, dibuat skrip) |
| `mon_ch3_sluice_lamprey` | `mon_ch3_sluice_lamprey_battle_sheet.jpeg` | `mon_ch3_sluice_lamprey_battle_sheet.png` (arena), `mon_ch3_sluice_lamprey_sheet.png` (peta, dibuat skrip) |
| `mon_ch3_hollow_scarecrow` | `mon_ch3_hollow_scarecrow_battle_sheet.jpeg` | `mon_ch3_hollow_scarecrow_battle_sheet.png` (arena), `mon_ch3_hollow_scarecrow_sheet.png` (peta, dibuat skrip) |
| `mon_ch3_gilded_locust` | `mon_ch3_gilded_locust_battle_sheet.jpeg` | `mon_ch3_gilded_locust_battle_sheet.png` (arena), `mon_ch3_gilded_locust_sheet.png` (peta, dibuat skrip) |
| `mon_ch3_slag_snail` | `mon_ch3_slag_snail_battle_sheet.jpeg` | `mon_ch3_slag_snail_battle_sheet.png` (arena), `mon_ch3_slag_snail_sheet.png` (peta, dibuat skrip) |
| `mon_ch3_prism_jelly` | `mon_ch3_prism_jelly_battle_sheet.jpeg` | `mon_ch3_prism_jelly_battle_sheet.png` (arena), `mon_ch3_prism_jelly_sheet.png` (peta, dibuat skrip) |
| `mon_ch3_rime_weaver` | `mon_ch3_rime_weaver_battle_sheet.jpeg` | `mon_ch3_rime_weaver_battle_sheet.png` (arena), `mon_ch3_rime_weaver_sheet.png` (peta, dibuat skrip) |
| `mon_ch3_lantern_wraith` | `mon_ch3_lantern_wraith_battle_sheet.jpeg` | `mon_ch3_lantern_wraith_battle_sheet.png` (arena), `mon_ch3_lantern_wraith_sheet.png` (peta, dibuat skrip) |
| `mon_ch3_crownless_armor` | `mon_ch3_crownless_armor_battle_sheet.jpeg` | `mon_ch3_crownless_armor_battle_sheet.png` (arena), `mon_ch3_crownless_armor_sheet.png` (peta, dibuat skrip) |
