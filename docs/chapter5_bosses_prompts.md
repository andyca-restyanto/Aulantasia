# Master Prompt Visual: Bos dan Musuh Chapter 5

Prompt sprite pertarungan untuk tujuh bos dan dua musuh baru Chapter 5, ditambah potret untuk empat bos yang berbicara. Karakter ada di [chapter5_characters_prompts.md](chapter5_characters_prompts.md), NPC di [chapter5_npcs_prompts.md](chapter5_npcs_prompts.md).

## Daftar isi

- [Status](#status)
- [Cara pakai](#cara-pakai)
- [1. Komandan Brusk](#1-komandan-brusk)
- [2. Penuai Besi](#2-penuai-besi)
- [3. Induk Akar Busuk](#3-induk-akar-busuk)
- [4. Penjaga Bara](#4-penjaga-bara)
- [5. Thane Morgrund](#5-thane-morgrund)
- [6. Laksamana Drusk](#6-laksamana-drusk)
- [7. Marsekal Oriane Drace](#7-marsekal-oriane-drace)
- [8. Gagak Perang](#8-gagak-perang)
- [9. Penjaga Benteng](#9-penjaga-benteng)
- [Perbaikan](#perbaikan)
- [Memasang ke game](#memasang-ke-game)

## Status

| Bos atau musuh | ID | Tempat | Skala di arena | Gambar |
|---|---|---|---|---|
| Komandan Brusk | `boss_ch5_brusk` | Bendungan Kayu Hanyut (5.1.7) | 1,0 | perlu dibuat |
| Penuai Besi | `boss_ch5_iron_reaper` | Lumbung Bawah Tanah (5.2.7) | 1,7 | perlu dibuat |
| Induk Akar Busuk | `boss_ch5_rotroot` | Akar Willow Tua (5.3.7) | 2,6 | perlu dibuat |
| Penjaga Bara | `boss_ch5_ember_warden` | Tungku Purba (5.5.7) | 1,8 | perlu dibuat |
| Thane Morgrund | `boss_ch5_morgrund` | Lorong Seribu Palu (5.6.7) | 1,15 | perlu dibuat |
| Laksamana Drusk | `boss_ch5_drusk` | Galangan Karang (5.7.7) | 1,15 | perlu dibuat |
| Marsekal Oriane Drace | `boss_ch5_drace` | Benteng Gagak (5.8.7) | 1,15 | perlu dibuat |
| Gagak Perang | `mon_ch5_war_raven` | musuh biasa, Ravenholt dan Benteng Gagak | 1,1 | perlu dibuat |
| Penjaga Benteng | `mon_ch5_keep_guard` | musuh biasa, Benteng Gagak | 1,0 | perlu dibuat |
| Inkuisitor Malakor | `boss_ch5_malakor` | Reruntuhan Batu Jalan (5.4.7) | 1,0 | sudah ada, memakai `enemy_inquisitor_malakor_sheet.png` |
| Zahra (duel) | `enemy_ch5_zahra_duel` | Dustmarch (5.4.5) | 1,0 | ikut sprite Zahra di berkas karakter |

## Cara pakai

1. Lampirkan `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg` sebagai acuan gaya dan kisi, lalu pakai prompt bosnya. Rasio 4:3, mis. 2304x1728, simpan `.jpeg` di `assets/sprites/`.
2. Semua sel menghadap **kiri**. Baris pertama posisi siaga, baris kedua ancang-ancang, baris ketiga pukulan. Sel 10 adalah saat pukulannya kena.
3. Bos cukup punya satu gambar ini. Gambarnya di peta disusun dari posisi siaganya.

Skala di arena diatur oleh game. Gambar bos raksasa setinggi bos lain di selnya, jangan dibuat lebih besar.

Urutan yang disarankan: Drace, Induk Akar Busuk, Morgrund, Drusk, Penjaga Bara, Penuai Besi, Brusk, lalu dua musuh biasa.

## 1. Komandan Brusk

Mengaku sungainya mampet karena badai, padahal ia yang menebang kayunya. Ia memanggil penjaga gerbang di tengah pertarungan.

Warna kunci: #6E5432 mud brown, #7E8490 dented iron, #A83A2E dark red trim, #C8963C brass key, #8A7A66 grey-brown hair.

### Komandan Brusk: sprite pertarungan

Simpan → `assets/sprites/boss_ch5_brusk_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW character; nothing of the body, face, armour or weapon in the attached sheet remains.
CHARACTER: a 48-year-old human gate commander, thick-necked and heavy, a red weathered face, short grey-brown hair, a big drooping moustache, small restless eyes, no helmet. Wearing a mud-brown officer coat over a dented iron breastplate, a wide belt with one oversized iron gate key, tall boots wet and splashed with river mud, wood chips caught on the sleeves. No bright or saturated green anywhere on the figure.
WEAPON: one broad heavy gate sword with a wide cleaver-like blade, notched edge, and a square iron guard, held with both hands. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #6E5432 mud brown, #7E8490 dented iron, #A83A2E dark red trim, #C8963C brass key, #8A7A66 grey-brown hair.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: legs wide, facing left, the heavy sword resting point-up in front of the right shoulder. Only a small breathing movement from cell to cell, the feet never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: raises his chin, sucks in air, one fist lifted as a signal.
Cell 6: both hands grip the hilt, the blade goes back over the shoulder.
Cell 7: the sword is high behind his head, belly forward.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: heavy stamp forward.
Cell 10: HIT: the blade chops down at full reach to the left.
Cell 11: the blade low in front of him, body bent.
Cell 12: drags the sword back, puffing, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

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

## 2. Penuai Besi

Mesin panen raksasa yang dijalankan Baron Crane. Tidak punya wajah dan tidak berbicara.

Warna kunci: #B8842C faded ochre paint, #5A4A40 rust, #4A4C54 dark iron, #F0882E furnace orange, #D8BC74 straw.

### Penuai Besi: sprite pertarungan

Simpan → `assets/sprites/boss_ch5_iron_reaper_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW creature or machine; nothing of the body, face, armour or weapon in the attached sheet remains.
CREATURE: a hulking walking harvest machine with NO human body and no face: a rusty barrel-shaped boiler torso covered in riveted ochre-painted plates, a slatted threshing drum in the chest with dry wheat stalks stuck in it, two thick piston legs with flat iron feet, one short chimney on the back, one round orange furnace window as its only light, two long jointed mechanical arms. No bright or saturated green anywhere on the figure.
WEAPON: each mechanical arm ends in ONE giant curved scythe blade of notched steel. The blades are part of the arms and always stay attached. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #B8842C faded ochre paint, #5A4A40 rust, #4A4C54 dark iron, #F0882E furnace orange, #D8BC74 straw.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: squatting on its piston legs facing left, both scythe arms folded up in front like a mantis. Only a small breathing movement from cell to cell, the feet never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: the boiler shudders, the chest drum starts to turn.
Cell 6: both scythe arms open wide to the right.
Cell 7: the torso twists back, the furnace window brightens.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: one heavy step forward, the arms start to close.
Cell 10: HIT: both blades cross in front of it at full reach to the left like scissors.
Cell 11: the blades have passed each other, the body leans forward.
Cell 12: the arms fold back with a jerk, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

## 3. Induk Akar Busuk

Pulih tiap giliran kecuali terkena sihir api. Sheet sementaranya laba-laba hijau, jadi ini gambar yang paling perlu diganti.

Warna kunci: #4A3A2C wet root brown, #2A2226 rotten black, #7A4A8A violet poison, #D8A848 amber sap, #8A7A62 dead bark.

### Induk Akar Busuk: sprite pertarungan

Simpan → `assets/sprites/boss_ch5_rotroot_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW creature or machine; nothing of the body, face, armour or weapon in the attached sheet remains.
CREATURE: a giant diseased mass of willow roots, NOT a spider, NOT a human: a low swollen trunk-like body of twisted wet black-brown roots, a split bark mouth glowing sickly violet from inside, three small pale amber sap eyes, swollen purple rot blisters, a crown of dead hanging willow twigs, standing on six thick gnarled root legs. No bright or saturated green anywhere on the figure.
WEAPON: two long whip-like roots with thorny tips grow from its shoulders. They always stay attached to the body. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #4A3A2C wet root brown, #2A2226 rotten black, #7A4A8A violet poison, #D8A848 amber sap, #8A7A62 dead bark.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: crouching low and wide facing left, both root whips curled up in front, slowly swaying. Only a small breathing movement from cell to cell, the feet never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: the body sinks, the blisters swell.
Cell 6: both whips pull back to the right over its back.
Cell 7: the mouth opens wide, violet light inside.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: the front root legs lift, the body surges forward.
Cell 10: HIT: both whips lash out to the left at full length, still inside the cell.
Cell 11: the whips drag down across the front.
Cell 12: the body slumps back, whips curling in, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

## 4. Penjaga Bara

Golem tungku yang keraknya mendingin dan retak. Di arena ia juga merapal, memakai frame ancang-ancang (sel 5-8) dan sel 10.

Warna kunci: #2E2826 black crust, #5A4A44 forge brick, #B8481E ember red, #F0A03C molten orange, #6A6E78 cast iron.

### Penjaga Bara: sprite pertarungan

Simpan → `assets/sprites/boss_ch5_ember_warden_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW creature or machine; nothing of the body, face, armour or weapon in the attached sheet remains.
CREATURE: an ancient furnace golem with NO human face: a broad body built from blackened forge bricks and cast-iron bands, glowing molten cracks between the plates, a wide open furnace grate in the chest full of embers, a small anvil-shaped head with two narrow ember slits, thick short legs like stone pillars. No bright or saturated green anywhere on the figure.
WEAPON: both huge forearms are hollow iron casting moulds shaped like square hammer heads, dull red inside. They are part of the arms. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #2E2826 black crust, #5A4A44 forge brick, #B8481E ember red, #F0A03C molten orange, #6A6E78 cast iron.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: standing heavy and wide facing left, both mould arms hanging in front, ember cracks pulsing softly. Only a small breathing movement from cell to cell, the feet never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: the chest grate opens, the cracks brighten.
Cell 6: lifts the right mould arm, leaning back.
Cell 7: both mould arms raised above the head, brightest cracks.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: tips forward, the arms begin to fall.
Cell 10: HIT: both mould arms are slammed down in front of it on the left at foot level.
Cell 11: pressed against the ground, the cracks dim to dark red.
Cell 12: pushes itself up slowly, crust darker, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

## 5. Thane Morgrund

Orang yang sama dengan `npc_ch5_deep_morgrund` di berkas NPC, sekarang di dalam baju uap leluhur. Buat NPC-nya dulu, lalu lampirkan sebagai acuan wajah. Baju uapnya pecah di tengah pertarungan, tetapi game tidak butuh gambar versi pecah.

Warna kunci: #4A4C58 dark iron, #C8963C brass, #6A4E96 royal violet, #ECE8E4 white beard, #C8A03C gold.

### Thane Morgrund: sprite pertarungan

Simpan → `assets/sprites/boss_ch5_morgrund_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW character; nothing of the body, face, armour or weapon in the attached sheet remains.
CHARACTER: a 91-year-old male dwarf Thane inside ancestral steam armour, short and extremely broad, his bare head visible above the collar: very long white beard with gold rings lying over the chest plate, heavy white brows, hard pale eyes, iron crown band. The armour is massive dark iron and brass with a round pressure gauge on the chest, two short steam pipes on the back, thick piston joints and torn royal violet cloth hanging from the belt. No bright or saturated green anywhere on the figure.
WEAPON: one thick steam spear: a short heavy brass-bound shaft with a wide steel spearhead and a small valve behind it, held with both armoured hands. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #4A4C58 dark iron, #C8963C brass, #6A4E96 royal violet, #ECE8E4 white beard, #C8A03C gold.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: planted wide facing left, the steam spear levelled at waist height toward the left. Only a small breathing movement from cell to cell, the feet never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: the gauge jumps, he pulls the spear back.
Cell 6: the pistons compress, knees bent, spear drawn behind the hip.
Cell 7: shoulders hunched, beard blown back.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: one piston-driven step forward.
Cell 10: HIT: the spear is thrust to the left at full reach, both arms straight.
Cell 11: the armour locks for a moment, leaning on the front foot.
Cell 12: draws the spear back, slightly unsteady, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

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

## 6. Laksamana Drusk

Laksamana enam kapal hitam. Jangan disamakan dengan Drace: ia lebih tua, berkulit terbakar matahari, dan bersenjata jangkar.

Warna kunci: #6E1E30 dark wine red, #24222A black, #A8AEB8 tarnished silver, #6E7682 shark grey, #8E9098 steel-grey hair.

### Laksamana Drusk: sprite pertarungan

Simpan → `assets/sprites/boss_ch5_drusk_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW character; nothing of the body, face, armour or weapon in the attached sheet remains.
CHARACTER: a 55-year-old human male fleet admiral, tall and iron-hard, wind-burnt skin, close-cropped steel-grey hair, a short square grey beard, a black eyepatch over the right eye and one cold pale eye. Wearing a long dark wine-red admiral coat with black lapels and tarnished silver braid, a sharkskin-grey sash, a steel gorget with a small anchor, black gloves and tall sea boots crusted with salt. No bright or saturated green anywhere on the figure.
WEAPON: one long anchor spear: a dark iron shaft ending in a ship's anchor with two sharp curved flukes and a central point, a short piece of chain wound around the shaft. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #6E1E30 dark wine red, #24222A black, #A8AEB8 tarnished silver, #6E7682 shark grey, #8E9098 steel-grey hair.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: upright, cold, sideways facing left, the anchor spear held diagonally with both hands, anchor head up on the left. Only a small breathing movement from cell to cell, the feet never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: swings the anchor head back to the right.
Cell 6: both arms high, the anchor behind his shoulder.
Cell 7: turns his hips, coat tails lifting.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: strides forward, the anchor coming round.
Cell 10: HIT: the anchor head hooks forward to the left at full reach.
Cell 11: pulls the shaft across his body, chain rattling.
Cell 12: sets the shaft down beside him, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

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

## 7. Marsekal Oriane Drace

Bos utama Chapter 5 dan yang paling banyak berbicara, jadi kerjakan paling dulu. Di fase kedua pola serangannya berubah, tetapi gambarnya tetap satu.

Warna kunci: #8E2438 deep crimson, #1E1C24 black steel, #C8CCD4 silver, #F0ECE8 white, #2A2630 ash-black hair.

### Marsekal Oriane Drace: sprite pertarungan

Simpan → `assets/sprites/boss_ch5_drace_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW character; nothing of the body, face, armour or weapon in the attached sheet remains.
CHARACTER: a 42-year-old human woman, supreme marshal of an occupation army, tall, straight-backed and severe, pale skin, ash-black hair pulled into a tight low knot with one white streak at the left temple, sharp dark red-brown eyes, a thin scar through the left eyebrow. Bare head, no helmet. Wearing a fitted deep crimson marshal coat with a high black collar and silver raven clasps, a polished black steel breastplate and shoulder guards shaped like folded raven wings, a long black half cape lined with crimson, white gloves and black riding boots. No bright or saturated green anywhere on the figure.
WEAPON: one marshal's spear: a slim black shaft, a long narrow silver blade, a small raven-shaped guard and a short crimson tassel, slightly longer than she is tall but always fully inside the cell. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #8E2438 deep crimson, #1E1C24 black steel, #C8CCD4 silver, #F0ECE8 white, #2A2630 ash-black hair.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: perfect fencing-like posture facing left, the spear level at chest height with both hands, cape hanging still. Only a small breathing movement from cell to cell, the feet never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: draws the spear back along her right side.
Cell 6: lowers her body, front hand sliding along the shaft.
Cell 7: the spear fully drawn, cape beginning to lift.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: explosive step forward.
Cell 10: HIT: a straight single thrust to the left at full reach, back leg stretched.
Cell 11: twists the shaft, the blade turns.
Cell 12: withdraws the spear in one clean movement, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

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

## 8. Gagak Perang

Seekor burung, bukan manusia. Kerangkanya berbeda dari elang padang rumput Chapter 2: badan lebih besar, bulu leher kasar, paruh berlapis besi.

Warna kunci: #23263A blue-black, #3E4666 feather highlight, #8A8E98 iron, #A82E38 crimson tag, #D8882E amber eye.

### Gagak Perang: sprite pertarungan

Simpan → `assets/sprites/mon_ch5_war_raven_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW creature or machine; nothing of the body, face, armour or weapon in the attached sheet remains.
CREATURE: a war raven the size of a large dog, NOT a human: ragged blue-black feathers, a shaggy throat ruff, a riveted grey iron sheath over the beak, one leather harness strap with a small crimson tag across the chest, sharp red-amber eyes, strong grey talons with iron tips. No bright or saturated green anywhere on the figure.
WEAPON: the iron beak and talons; no held weapon. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #23263A blue-black, #3E4666 feather highlight, #8A8E98 iron, #A82E38 crimson tag, #D8882E amber eye.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are a seamless idle loop: hovering just above the baseline facing left, wings beating: cell 1 wings up, cell 2 wings level, cell 3 wings down, cell 4 wings level.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: pulls the head back, wings half folded.
Cell 6: rises a little, talons drawn in.
Cell 7: tips forward, wings swept back.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: dives, the beak leading.
Cell 10: HIT: the beak stabs to the left, wings spread behind, talons forward.
Cell 11: claws rake downward.
Cell 12: flaps back upright, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

## 9. Penjaga Benteng

Pasukan pilihan Drace. Musuh biasa, jadi wajahnya sengaja tertutup supaya beberapa ekor sekaligus tidak tampak kembar.

Warna kunci: #3E3356 violet grey, #26242E black steel, #C8CCD4 silver, #8E2438 crimson crest, #5A5C68 grey.

### Penjaga Benteng: sprite pertarungan

Simpan → `assets/sprites/mon_ch5_keep_guard_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW character; nothing of the body, face, armour or weapon in the attached sheet remains.
CHARACTER: an elite human fortress guard, tall and disciplined, the face fully hidden by a closed black steel helmet with a beak-like visor and a short crimson crest. Wearing black steel half-plate over a dark violet-grey padded coat, a silver raven emblem on the chest, a short oversized dark cloak, black gauntlets and greaves. No bright or saturated green anywhere on the figure.
WEAPON: one long fortress spear with a leaf-shaped steel head and a plain dark shaft, held with both hands. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #3E3356 violet grey, #26242E black steel, #C8CCD4 silver, #8E2438 crimson crest, #5A5C68 grey.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: tight guard facing left, the spear levelled toward the left at chest height. Only a small breathing movement from cell to cell, the feet never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: pulls the spear back to the hip.
Cell 6: knees bend, shoulder turned to the front.
Cell 7: the spear fully drawn back, cloak lifting.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: short marching step forward.
Cell 10: HIT: a straight thrust to the left, both arms extended.
Cell 11: holds the spear out for one beat.
Cell 12: pulls it back to the chest, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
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
