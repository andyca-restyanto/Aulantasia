# Prompt Visual: Monster Baru Chapter 6

Prompt sprite pertarungan untuk 16 musuh biasa Chapter 6. Berkas lain: [Rekrutan](chapter6_characters_prompts.md) · [NPC](chapter6_npcs_prompts.md) · [Monster](chapter6_monsters_prompts.md) · [Bos](chapter6_bosses_prompts.md).

- [Daftar monster](#daftar-monster)
- [Cara pakai](#cara-pakai)
- [Perbaikan](#perbaikan)
- [Memasang ke game](#memasang-ke-game)

## Daftar monster

| Nama | ID | Kelompok |
|---|---|---|
| Ngengat Kelabu | `mon_ch6_gray_moth` | Rumah Kaca Kelabu (Sylvanveil) |
| Penjaga Duri | `mon_ch6_thorn_warden` | Rumah Kaca Kelabu (Sylvanveil) |
| Ubur-Ubur Spora | `mon_ch6_spore_jelly` | Rumah Kaca Kelabu (Sylvanveil) |
| Zirah Penunggang | `mon_ch6_tomb_armor` | Makam Penunggang (Vaelen) |
| Arwah Pelana | `mon_ch6_tomb_wraith` | Makam Penunggang (Vaelen) |
| Siput Besi | `mon_ch6_forge_snail` | Bengkel Dalam (Aethelgard) |
| Arwah Percikan | `mon_ch6_spark_wraith` | Bengkel Dalam (Aethelgard) |
| Lamprey Kanal | `mon_ch6_canal_lamprey` | Kanal Bawah (Misstown) |
| Penyelundup Kanal | `mon_ch6_canal_smuggler` | Kanal Bawah (Misstown) |
| Prajurit Hadrik | `enemy_ch6_west_soldier` | Pasukan dan orang bayaran Hadrik |
| Pemanah Hadrik | `enemy_ch6_west_archer` | Pasukan dan orang bayaran Hadrik |
| Pemburu Rune | `enemy_ch6_rune_hunter` | Pasukan dan orang bayaran Hadrik |
| Tukang Pukul | `enemy_ch6_thug` | Pasukan dan orang bayaran Hadrik |
| Zirah Latihan | `enemy_ch6_training_tank` | Monster latihan Madoc (opsional) |
| Arwah Latihan | `enemy_ch6_training_mage` | Monster latihan Madoc (opsional) |
| Serigala Latihan | `enemy_ch6_training_fast` | Monster latihan Madoc (opsional) |

Kerjakan dulu sembilan monster dungeon (`mon_ch6_*`), yang sekarang masih warna ulang monster lama. Pasukan Hadrik menyusul, dan monster latihan Madoc opsional karena gambar pinjamannya masih pantas.

## Cara pakai

1. Lampirkan gambar yang disebut di tiap prompt. Lampiran sheet komandan hanya untuk **gaya dan susunan kisi**.
2. Rasio 4:3, mis. 2304x1728, simpan `.jpeg`. Semua sel menghadap **kiri**; game yang mencerminkannya.
3. Ukuran monster diatur game (`proportion` di `monsters.json`), jadi semuanya digambar setinggi 78% sel.

**Periksa sebelum menyimpan:** tepat 12 sel berukuran sama, telapak kaki sejajar di tiap baris, tidak ada hijau di badan, dan tidak ada teks maupun bayangan lantai. Tidak ada bagian yang tembus pandang, karena latar hijau akan ikut terlihat di sana.

Semua gambar di berkas ini juga bisa dibuat lewat OpenRouter. Tanpa `--dry-run`, tiap gambar memotong saldo (sekitar $0,042), dan yang sudah ada dilewati:

```
python tools/openrouter_ch6.py --group monsters --dry-run
```

## Rumah Kaca Kelabu (Sylvanveil)

### Ngengat Kelabu (`mon_ch6_gray_moth`)

Menebar serbuk yang menghabiskan MP Rune. Bukan ngengat kertas Chapter 3: badannya gemuk berbulu dan sayapnya seperti kelopak layu.

Warna kunci: #C4C0C8 ash grey, #8A8690 shadow grey, #5A3A6E dark violet, #A83A3A dull red, #26242E black.

Simpan → `assets/sprites/ch6/mon_ch6_gray_moth_battle_sheet.jpeg`

Lampirkan → `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW creature or machine; nothing of the body, face, armour or weapon in that sheet remains.
CREATURE: a poison moth the size of a large dog, NOT a paper moth: a plump body of thick ash-grey fur, four broad drooping wings shaped like withered flower petals, opaque pale grey with dark violet veins and one eye-like violet spot on each upper wing, comb-shaped black antennae, two round dull-red eyes, six short furry legs. No bright or saturated green anywhere on the figure.
WEAPON: its powdery wings and a curled black proboscis. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #C4C0C8 ash grey, #8A8690 shadow grey, #5A3A6E dark violet, #A83A3A dull red, #26242E black.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are a seamless idle loop: hovering just above the baseline facing left, wings beating slowly: cell 1 wings up, cell 2 level, cell 3 down, cell 4 level.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: wings fold close to the body.
Cell 6: the body drops a little, head tucked.
Cell 7: both wings lift high behind it, violet spots facing left.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: lunges forward, wings sweeping down.
Cell 10: HIT: both wings clap forward to the left in front of the head, proboscis straight out.
Cell 11: the wings push down past the body.
Cell 12: flutters back level, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Penjaga Duri (`mon_ch6_thorn_warden`)

Sering membalas penyerang jarak dekat. Dipanggil juga oleh Induk Bunga Kelabu.

Warna kunci: #5B4A6E briar purple, #2E2638 dark stem, #A8A4AC grey bud, #E0C868 pale yellow, #1E1A20 black thorn.

Simpan → `assets/sprites/ch6/mon_ch6_thorn_warden_battle_sheet.jpeg`

Lampirkan → `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW creature or machine; nothing of the body, face, armour or weapon in that sheet remains.
CREATURE: a humanoid guardian grown from a thorn bush, nobody inside: a hunched torso of braided dark-purple briar stems, a hood-like head made of one closed grey flower bud with two pale yellow slits, shoulders covered with long black thorns, one thick root-club arm and one arm ending in a hooked sickle of hardened thorn, legs of twisted roots. No bright or saturated green anywhere on the figure.
WEAPON: the hooked thorn sickle that is its right arm; it always stays attached to the body. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #5B4A6E briar purple, #2E2638 dark stem, #A8A4AC grey bud, #E0C868 pale yellow, #1E1A20 black thorn.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are a seamless idle loop: hunched guard facing left, the club arm raised like a shield, the sickle arm low, stems tightening and loosening slowly. Only a small movement from cell to cell. The feet or base never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: the club arm crosses the chest.
Cell 6: the torso twists to the right.
Cell 7: the sickle arm rises behind the bud head.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: the root legs drag one heavy step forward.
Cell 10: HIT: the sickle hooks across to the left at full reach.
Cell 11: the sickle ends low in front, thorns bristling.
Cell 12: untwists back into the guard, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Ubur-Ubur Spora (`mon_ch6_spore_jelly`)

Menyerap sihir. Tubuhnya digambar pekat supaya latar hijaunya tidak tembus.

Warna kunci: #A894B8 dusty lilac, #EFE2C4 cream, #6E6478 grey mauve, #D8803C dim orange, #3A2C44 dark violet.

Simpan → `assets/sprites/ch6/mon_ch6_spore_jelly_battle_sheet.jpeg`

Lampirkan → `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW creature or machine; nothing of the body, face, armour or weapon in that sheet remains.
CREATURE: a floating spore jelly like a swollen mushroom cap: a thick OPAQUE dome in dusty lilac with cream round spots, a frilled grey rim, one large dark pore in the front like a mouth with a dim orange core, eight thick rope-like tentacles in pale mauve, two of them longer. All parts are solid and opaque, nothing is see-through. No bright or saturated green anywhere on the figure.
WEAPON: its two long tentacles; they always stay attached to the body. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #A894B8 dusty lilac, #EFE2C4 cream, #6E6478 grey mauve, #D8803C dim orange, #3A2C44 dark violet.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are a seamless idle loop: floating just above the baseline facing left, the dome swelling and shrinking gently, tentacles hanging and swaying. Only a small movement from cell to cell. The lowest point stays at the same height.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: the dome flattens.
Cell 6: the tentacles curl up under the rim.
Cell 7: the dome swells to its widest, the two long tentacles pulled back to the right.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: tips forward, tentacles uncurling.
Cell 10: HIT: the two long tentacles whip out to the left at full length.
Cell 11: the tentacles drag down and in.
Cell 12: bobs upright again, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

## Makam Penunggang (Vaelen)

### Zirah Penunggang (`mon_ch6_tomb_armor`)

Bangkit sekali lagi setelah tumbang.

Warna kunci: #9A7A4E bronze brown, #5A4A38 dark bronze, #5A7A9A faded blue, #A8D0E8 pale blue light, #26242E darkness.

Simpan → `assets/sprites/ch6/mon_ch6_tomb_armor_battle_sheet.jpeg`

Lampirkan → `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW creature or machine; nothing of the body, face, armour or weapon in that sheet remains.
CREATURE: an empty suit of ancient plains-rider armour that walks by itself, nobody inside: a bronze-brown plate cuirass covered in dust, a horse-shaped crest with a broken horsehair plume on the closed helmet, only darkness and two pale blue lights inside the visor, a torn faded-blue saddle cloth hanging like a cape, one missing gauntlet with a hand of solid darkness in its place, cracked greaves with old spurs. No bright or saturated green anywhere on the figure.
WEAPON: one long old cavalry sabre with a nicked blade and a bronze guard, held in the front hand. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #9A7A4E bronze brown, #5A4A38 dark bronze, #5A7A9A faded blue, #A8D0E8 pale blue light, #26242E darkness.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are a seamless idle loop: stiff upright guard facing left, the sabre held forward and low, the plates shifting slightly as if breathing. Only a small movement from cell to cell. The feet or base never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: the helmet lifts, the visor lights sharpen.
Cell 6: the sabre arm pulls back stiffly.
Cell 7: the sabre rises above the shoulder, the saddle cloth lifting.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: falls forward into one heavy step.
Cell 10: HIT: the sabre slashes down to the left at full reach.
Cell 11: the blade hangs low, the empty armour bent over.
Cell 12: jerks upright, plates settling, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Arwah Pelana (`mon_ch6_tomb_wraith`)

Menyembuhkan kawannya dengan cahaya biru, jadi sebaiknya dikalahkan dulu.

Warna kunci: #3A4A6E dark blue blanket, #EDE4D0 ivory, #6A6E78 iron, #78B4E0 blue flame, #8A6A44 tassel brown.

Simpan → `assets/sprites/ch6/mon_ch6_tomb_wraith_battle_sheet.jpeg`

Lampirkan → `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW creature or machine; nothing of the body, face, armour or weapon in that sheet remains.
CREATURE: the ghost of a horse groom: a hooded robe made of an old dark-blue saddle blanket with frayed tassels, no legs, the robe tapering to a ragged tip that touches the baseline, a smooth horse-skull mask of ivory with two blue lights in the eye holes, long bony sleeves, a string of small tarnished stirrups around the neck. All parts are solid and opaque. No bright or saturated green anywhere on the figure.
WEAPON: an old iron stable lantern on a chain held in one bony hand, a blue flame inside the glass; the flame stays inside the lantern. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #3A4A6E dark blue blanket, #EDE4D0 ivory, #6A6E78 iron, #78B4E0 blue flame, #8A6A44 tassel brown.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are a seamless idle loop: drifting upright facing left, the lantern held in front, the ragged hem swaying. Only a small movement from cell to cell. The lowest point stays at the same height.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: the skull mask bows.
Cell 6: the lantern is drawn back to the right.
Cell 7: the lantern is lifted high, the blue flame larger inside the glass.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: glides forward, robe streaming back.
Cell 10: HIT: the lantern swings out to the left on its full chain.
Cell 11: the chain slackens, the lantern dips.
Cell 12: draws the lantern back to its chest, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

## Bengkel Dalam (Aethelgard)

### Siput Besi (`mon_ch6_forge_snail`)

Masuk ke cangkang untuk menahan serangan senjata.

Warna kunci: #4A4450 charcoal, #2A2830 black iron, #8E929C rivet steel, #D8702C hot orange, #6A4A3A rust.

Simpan → `assets/sprites/ch6/mon_ch6_forge_snail_battle_sheet.jpeg`

Lampirkan → `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW creature or machine; nothing of the body, face, armour or weapon in that sheet remains.
CREATURE: a heavy workshop snail as tall as a man's chest: a slick charcoal-grey body, a big spiral shell built of overlapping riveted black iron plates with narrow dull-orange hot seams, a chimney-like stub on top of the shell, two short eye stalks with orange eyes, a flat scraping mouth with an iron rim. No bright or saturated green anywhere on the figure.
WEAPON: the iron-plated shell and iron-rimmed mouth; no held weapon. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #4A4450 charcoal, #2A2830 black iron, #8E929C rivet steel, #D8702C hot orange, #6A4A3A rust.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are a seamless idle loop: sitting low facing left, eye stalks waving, the hot seams dimming and brightening slightly. Only a small movement from cell to cell. The feet or base never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: the eye stalks pull in.
Cell 6: the body squeezes back under the shell.
Cell 7: the shell tilts up and to the right.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: slides forward, the shell tipping over the head.
Cell 10: HIT: the front edge of the shell slams down to the left.
Cell 11: the shell rocks in place.
Cell 12: the head stretches out again, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Arwah Percikan (`mon_ch6_spark_wraith`)

Menyembuhkan kawannya. Lampiran acuannya jangan memakai Arwah Pelana, supaya keduanya tidak tampak sama.

Warna kunci: #2A2628 soot black, #E0702C orange, #6A4A34 scorched leather, #7A7E88 iron, #F0B45A hot yellow.

Simpan → `assets/sprites/ch6/mon_ch6_spark_wraith_battle_sheet.jpeg`

Lampirkan → `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW creature or machine; nothing of the body, face, armour or weapon in that sheet remains.
CREATURE: the ghost of a cannon founder made of furnace soot, NOT a blue robed ghost: a broad-shouldered torso of thick black soot with glowing orange cracks, a welded iron face mask with one narrow horizontal slit burning orange, a scorched leather apron, two huge heat-proof gloves, no legs, the soot body narrowing to a tapering tail that touches the baseline. All parts are solid and opaque. No bright or saturated green anywhere on the figure.
WEAPON: a pair of long iron foundry tongs gripping one round red-hot ember; the ember always stays in the tongs. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #2A2628 soot black, #E0702C orange, #6A4A34 scorched leather, #7A7E88 iron, #F0B45A hot yellow.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are a seamless idle loop: hovering heavily facing left, shoulders rising and falling, the tongs held in front with both gloves. Only a small movement from cell to cell. The lowest point stays at the same height.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: the shoulders hunch.
Cell 6: the tongs dip down to the right.
Cell 7: the tongs swing up behind the shoulder, the slit burning brighter.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: surges forward, the tail stretched back.
Cell 10: HIT: the tongs thrust out to the left at full reach, the ember still held.
Cell 11: the tongs drop low in front.
Cell 12: pulls the tongs back to the chest, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

## Kanal Bawah (Misstown)

### Lamprey Kanal (`mon_ch6_canal_lamprey`)

Mengisap darah. Dipanggil juga oleh Induk Lamprey.

Warna kunci: #46607A slate blue, #7A5A44 rusty brown, #B4B8BC pale belly, #8E2E3A dark red, #F4ECD8 ivory teeth.

Simpan → `assets/sprites/ch6/mon_ch6_canal_lamprey_battle_sheet.jpeg`

Lampirkan → `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW creature or machine; nothing of the body, face, armour or weapon in that sheet remains.
CREATURE: a thick canal lamprey rearing up in an S curve from its own coiled tail: slick slate-blue skin with rusty-brown blotches, a pale grey belly, a round dark-red sucker mouth ringed with three rows of ivory teeth, a row of seven small gill holes, two tiny white eyes, a torn dorsal fin with a broken rusty fish hook stuck in it, no legs. No bright or saturated green anywhere on the figure.
WEAPON: its round sucker mouth; no held weapon. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #46607A slate blue, #7A5A44 rusty brown, #B4B8BC pale belly, #8E2E3A dark red, #F4ECD8 ivory teeth.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are a seamless idle loop: swaying upright on its coiled tail facing left, the mouth opening and closing a little. Only a small movement from cell to cell. The feet or base never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: the neck pulls down.
Cell 6: the body coils back to the right like a spring.
Cell 7: the mouth opens to its widest, all teeth showing.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: shoots forward from the coil.
Cell 10: HIT: the open mouth clamps at the far left, neck stretched straight.
Cell 11: the head shakes, body arched.
Cell 12: slides back up into the S curve, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Penyelundup Kanal (`mon_ch6_canal_smuggler`)

Bandit manusia. Wajahnya tertutup supaya beberapa orang sekaligus tidak tampak kembar.

Warna kunci: #2E4E6A dark sea blue, #A8583A rust, #EFE2C4 cream, #6A6E78 iron, #3A302A dark rubber.

Simpan → `assets/sprites/ch6/mon_ch6_canal_smuggler_battle_sheet.jpeg`

Lampirkan → `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW character; nothing of the body, face, armour or weapon in that sheet remains.
CHARACTER: a human canal smuggler man, stocky, a waxed dark-teal-blue hooded raincoat with the hood up, a striped scarf of cream and rust covering the lower face, a coil of wet rope across the chest, a small crate-pry bar at the belt, rubber waders to the thigh. No bright or saturated green anywhere on the figure.
WEAPON: one large iron cargo hook with a wooden cross handle, held in the front hand. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #2E4E6A dark sea blue, #A8583A rust, #EFE2C4 cream, #6A6E78 iron, #3A302A dark rubber.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: loose bent-knee stance facing left, the hook held low and forward, the other hand on the rope. Only a small movement from cell to cell. The feet or base never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: spits aside and lowers the head.
Cell 6: swings the hook arm back.
Cell 7: the hook raised behind the ear, weight on the rear leg.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: two quick steps blended into one long stride.
Cell 10: HIT: the hook rips across to the left at full arm's length.
Cell 11: yanks the hook down and back.
Cell 12: shuffles back to the loose stance, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

## Pasukan dan orang bayaran Hadrik

### Prajurit Hadrik (`enemy_ch6_west_soldier`)

Pasangan sprite peta `npc_ch6_west_soldier`: buat sprite petanya dulu supaya seragamnya sama.

Warna kunci: #4D3A66 violet navy, #26242E black steel, #8C1C2B crimson, #A8AEB8 steel, #6A4A30 leather.

Simpan → `assets/sprites/ch6/enemy_ch6_west_soldier_battle_sheet.jpeg`

Lampirkan → `assets/sprites/ch6/npc_ch6_west_soldier_overworld_sheet.jpeg`, `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
The FIRST attached sheet is the character: keep the same face, hair, outfit, colors, proportions and pixel size. The SECOND attached sheet shows ONLY the battle layout, camera angle and pixel art style; nothing of the person in it remains.
CHARACTER: a human garrison soldier of the western governor, medium build, a steel kettle helmet and a dark scarf covering the lower face so only the eyes show, wearing a violet-navy uniform coat, a black steel breastplate with a small iron anchor emblem, a crimson sash, leather gloves, dark trousers and black boots. No bright or saturated green anywhere on the figure.
WEAPON: one broad straight soldier's sword held in the front hand and a small round black iron buckler on the other arm. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #4D3A66 violet navy, #26242E black steel, #8C1C2B crimson, #A8AEB8 steel, #6A4A30 leather.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: drilled guard stance facing left, buckler up, the sword upright beside it. Only a small movement from cell to cell. The feet or base never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: buckler pushed forward.
Cell 6: the sword draws back past the ear.
Cell 7: rises on the front foot, sword high.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: a short marching lunge.
Cell 10: HIT: a straight downward cut to the left at full reach.
Cell 11: the blade stops at knee height.
Cell 12: snaps back into the guard, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pemanah Hadrik (`enemy_ch6_west_archer`)

Seragamnya sama dengan Prajurit Hadrik.

Warna kunci: #4D3A66 violet navy, #26242E black leather, #8C1C2B crimson, #A8AEB8 steel, #6A4A30 bow wood.

Simpan → `assets/sprites/ch6/enemy_ch6_west_archer_battle_sheet.jpeg`

Lampirkan → `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW character; nothing of the body, face, armour or weapon in that sheet remains.
CHARACTER: a human garrison archer of the western governor, slim build, a dark hood over a light steel cap, a crimson scarf covering the lower face, wearing a violet-navy short uniform coat, a black leather chest guard with a small iron anchor emblem, one long leather arm guard, a quiver at the hip, dark trousers and boots. No bright or saturated green anywhere on the figure.
WEAPON: one long dark wooden bow with a pale string; the nocked arrow stays on the bow in every cell. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #4D3A66 violet navy, #26242E black leather, #8C1C2B crimson, #A8AEB8 steel, #6A4A30 bow wood.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: side stance facing left, the bow held low, the string hand resting on the nocked arrow. Only a small movement from cell to cell. The feet or base never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: raises the bow to the left.
Cell 6: sets the feet wider.
Cell 7: draws the string to the chest.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: full draw, cheek to the hand.
Cell 10: HIT: the string is released, bow arm straight to the left, the string hand open behind the ear, no flying arrow.
Cell 11: the bow dips forward.
Cell 12: lowers the bow, a new arrow on the string, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pemburu Rune (`enemy_ch6_rune_hunter`)

Pasangan sprite peta `npc_ch6_rune_hunter`.

Warna kunci: #8A2F3A crimson, #26242E black leather, #8E929C iron, #A8C4D8 glass, #C89A7A skin.

Simpan → `assets/sprites/ch6/enemy_ch6_rune_hunter_battle_sheet.jpeg`

Lampirkan → `assets/sprites/ch6/npc_ch6_rune_hunter_overworld_sheet.jpeg`, `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
The FIRST attached sheet is the character: keep the same face, hair, outfit, colors, proportions and pixel size. The SECOND attached sheet shows ONLY the battle layout, camera angle and pixel art style; nothing of the person in it remains.
CHARACTER: a lean human rune hunter, the face half hidden by a black leather mask over nose and mouth, cold light eyes, a deep crimson hood, wearing a black leather coat with iron studs, a chest strap with three empty glass rune capsules, a small iron anchor badge, dark gloves, black trousers and soft boots. No bright or saturated green anywhere on the figure.
WEAPON: two short curved daggers with dark blades, one in each hand. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #8A2F3A crimson, #26242E black leather, #8E929C iron, #A8C4D8 glass, #C89A7A skin.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: low knife-fighter stance facing left, one dagger forward, one reversed near the hip. Only a small movement from cell to cell. The feet or base never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: sinks lower, coat tails lifting.
Cell 6: crosses both daggers in front of the chest.
Cell 7: coils to the right, both blades back.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: dashes forward, body almost horizontal.
Cell 10: HIT: both daggers cut across to the left at full reach.
Cell 11: the arms cross past each other.
Cell 12: skips back into the stance, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Tukang Pukul (`enemy_ch6_thug`)

Pasangan sprite peta `npc_ch6_thug`.

Warna kunci: #34506E dark blue, #8A8078 grey scarf, #6A4A30 leather, #C89A7A skin, #6A6E78 iron.

Simpan → `assets/sprites/ch6/enemy_ch6_thug_battle_sheet.jpeg`

Lampirkan → `assets/sprites/ch6/npc_ch6_thug_overworld_sheet.jpeg`, `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
The FIRST attached sheet is the character: keep the same face, hair, outfit, colors, proportions and pixel size. The SECOND attached sheet shows ONLY the battle layout, camera angle and pixel art style; nothing of the person in it remains.
CHARACTER: a burly human hired thug man, thick neck, tanned skin, a flat broken nose, a shaved head with a dark cloth band, the lower face covered by a grey scarf, wearing a sleeveless dark-blue vest, leather arm wraps, a wide belt, brown trousers and heavy boots. No bright or saturated green anywhere on the figure.
WEAPON: one heavy wooden club with three iron bands, held in the front hand. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #34506E dark blue, #8A8078 grey scarf, #6A4A30 leather, #C89A7A skin, #6A6E78 iron.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop: slouching wide stance facing left, the club tapping the open palm of the other hand. Only a small movement from cell to cell. The feet or base never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: rolls the shoulders.
Cell 6: drags the club back to the right.
Cell 7: the club raised with both hands over the head.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: stomps forward.
Cell 10: HIT: the club smashes down in front on the left.
Cell 11: the club bounces up slightly, body bent.
Cell 12: shoulders the club and settles back, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

## Monster latihan Madoc (opsional)

### Zirah Latihan (`enemy_ch6_training_tank`)

Sekarang memakai gambar Crownless Armor. Digambar sebagai alat latihan supaya jelas bukan monster liar.

Warna kunci: #A8723C wood, #6A4A30 dark wood, #7A7E88 iron, #C8B490 rope, #B43A34 red paint.

Simpan → `assets/sprites/ch6/enemy_ch6_training_tank_battle_sheet.jpeg`

Lampirkan → `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW creature or machine; nothing of the body, face, armour or weapon in that sheet remains.
CREATURE: a walking wooden training golem built by a drill master, nobody inside: a barrel torso with thick iron hoops, a bucket helmet head with a painted white target ring, log arms ending in padded leather fists, stout log legs with rope joints, many old sword cuts. No bright or saturated green anywhere on the figure.
WEAPON: its two huge padded leather fists; no held weapon. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #A8723C wood, #6A4A30 dark wood, #7A7E88 iron, #C8B490 rope, #B43A34 red paint.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are a seamless idle loop: boxer guard facing left, both fists raised, the ropes creaking slightly. Only a small movement from cell to cell. The feet or base never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: lowers the bucket head.
Cell 6: pulls the rear fist back.
Cell 7: leans far to the right, the fist wound up.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: swings forward on one leg.
Cell 10: HIT: a straight heavy punch to the left at full reach.
Cell 11: the torso over-rotates.
Cell 12: rocks back into the guard, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Arwah Latihan (`enemy_ch6_training_mage`)

Sekarang memakai gambar Lantern Wraith. Sihirnya petir.

Warna kunci: #2E3A62 midnight blue, #E0C070 straw, #B4703C copper, #EFE2C4 paper, #E0A83C amber.

Simpan → `assets/sprites/ch6/enemy_ch6_training_mage_battle_sheet.jpeg`

Lampirkan → `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW creature or machine; nothing of the body, face, armour or weapon in that sheet remains.
CREATURE: a training spirit made from a straw figure on a wooden pole, no legs, the pole foot on the baseline: a straw body in a patched midnight-blue robe, a round paper-lantern head with a simple painted stern face, copper wire wound around both sleeves, small copper bells on the hem. No bright or saturated green anywhere on the figure.
WEAPON: a short copper rod with a round amber glass ball, held in the front sleeve. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #2E3A62 midnight blue, #E0C070 straw, #B4703C copper, #EFE2C4 paper, #E0A83C amber.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are a seamless idle loop: standing on its pole facing left, the robe and bells swaying. Only a small movement from cell to cell. The feet or base never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: the lantern head tilts down.
Cell 6: the rod pulls back to the right.
Cell 7: the rod is lifted high, the amber ball bright.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: the pole leans forward.
Cell 10: HIT: the rod points straight to the left at full reach.
Cell 11: the rod shakes, the bells swing.
Cell 12: tilts upright again, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Serigala Latihan (`enemy_ch6_training_fast`)

Sekarang memakai gambar Moonmad Wolf.

Warna kunci: #7A6A5A brown grey, #A8723C leather, #B43A34 red cloth, #A8AEB8 steel, #D8B04A yellow eyes.

Simpan → `assets/sprites/ch6/enemy_ch6_training_fast_battle_sheet.jpeg`

Lampirkan → `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, camera angle and the 4 x 3 battle layout. Replace the figure with a completely NEW creature or machine; nothing of the body, face, armour or weapon in that sheet remains.
CREATURE: a trained drill wolf, a real animal on four legs, not mad: lean, brown-grey short fur, a padded leather training vest with a stitched white target ring, a red neck cloth, leather boots on the front paws with blunt steel claws, alert yellow eyes, a docked torn ear. No bright or saturated green anywhere on the figure.
WEAPON: the blunt steel claws on its front paws; no held weapon. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #7A6A5A brown grey, #A8723C leather, #B43A34 red cloth, #A8AEB8 steel, #D8B04A yellow eyes.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are a seamless idle loop: standing on four legs facing left, head low, the tail moving slightly. Only a small movement from cell to cell. The feet or base never move.
Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames, each pose flowing into the next:
Cell 5: the front legs bend.
Cell 6: the body crouches back to the right.
Cell 7: coiled on the hind legs, front paws lifting.
Cell 8: the peak of the wind-up held for one beat, weight about to shift to the left.
Cell 9: leaps forward, body stretched.
Cell 10: HIT: both front paws rake down to the left at full reach.
Cell 11: lands low on the front paws.
Cell 12: steps back, head up, then settles into the pose of cell 1.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
EFFECTS: none detached from the body. No slash trails, no shockwaves, no flying sparks, no smoke clouds, no projectiles.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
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
   python tools/build_sprite_sheets.py --only mon_ch6_ enemy_ch6_
   ```

2. Arahkan data game dari gambar sementara ke gambar baru. Yang gambarnya belum ada dibiarkan, jadi aman dijalankan berulang:

   ```
   python tools/link_ch6_art.py
   ```

3. Lengkapi sisanya, lalu buka Godot supaya gambarnya diimpor.

   ```
   python tools/build_placeholder_sprites.py --only mon_ch6_ enemy_ch6_
   python tools/build_sprite_normals.py --only mon_ch6_ enemy_ch6_
   ```
