# Master Prompt Visual: Monster Liar Chapter 2

Prompt battle sheet untuk enam monster baru wilayah Barat. Prompt ditulis dalam bahasa Inggris supaya lebih patuh di Leonardo AI dan Nano Banana. Tiap blok sudah lengkap: salin, tempel, jalankan.

- [1. Cara pakai](#1-cara-pakai)
- [2. Prompt monster](#2-prompt-monster)
- [3. Daftar file](#3-daftar-file)
- [4. Memasang ke monsters.json](#4-memasang-ke-monstersjson)

Potret dialog tidak diperlukan karena keenamnya tidak punya dialog.

## 1. Cara pakai

1. Jalankan prompt monsternya dengan rasio 4:3. Ukuran yang disarankan 2304x1728 (sel 576x576).
2. Lampirkan `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg` sebagai referensi **gaya dan susunan grid saja**, supaya hasilnya serasi dengan boss Chapter 2.
3. Simpan hasilnya sebagai **`.jpeg`** di `assets/sprites/` dengan nama yang tertulis di atas promptnya. Jangan menyimpan gambar mentah langsung sebagai `.png`.
4. Jalankan `python tools/build_sprite_sheets.py`, lalu `python tools/build_placeholder_sprites.py` dari folder proyek. Yang pertama membuang latar hijau dan menulis battle sheet `.png`; yang kedua menyusun wujud petanya dari battle sheet itu.
5. Buka proyek di Godot supaya file barunya diimpor.
6. Datanya sudah terpasang, jadi `monsters.json` tidak perlu diubah saat gambarnya dibuat ulang. Isinya dijelaskan di [bagian 4](#4-memasang-ke-monstersjson).

**Arti tiap sel di game**

| Baris | Sel | Nomor frame | Dipakai untuk |
|---|---|---|---|
| 1 | 1-4 | 0-3 | Diam dan bernapas, berulang |
| 2 | 5-8 | 4-7 | Ancang-ancang |
| 3 | 9-12 | 8-11 | Mengayun, kena, gerak lanjutan, kembali bersiap |

**Arah hadap:** semua sel digambar menghadap **kiri**. Di arena, musuh berdiri di sisi kiri dan party di kanan, jadi game mencerminkannya otomatis lewat `"drawn_direction": -1`. Jangan mencerminkan gambarnya sendiri.

**Periksa sebelum menyimpan**

- Tepat 12 sel, satu monster per sel, ukurannya sama, dan tidak ada yang melewati batas sel.
- Kaki atau cakar kaki menjadi titik terbawah. Skrip menempelkan piksel terbawah ke tanah, jadi ekor atau senjata yang lebih rendah membuat badannya melayang.
- Tidak ada warna hijau di badan. Hijau yang jauh lebih kuat daripada merah dan birunya ikut terhapus bersama latar.
- Tidak ada teks, garis kotak, bayangan di lantai, atau cahaya yang mewarnai latar.

**Bila grid meleset** (paling sering pada hewan berkaki empat), kirim perintah ini bersama gambarnya:

```text
Keep the exact same design, colors and pixel art style. Redraw it as a strict 4 columns x 3 rows grid of 12 equal square cells on a flat solid #00FF00 background, 4:3 landscape. Every cell shows the same creature at the same scale, facing left, feet on the same baseline, with empty margin on every side. Row 1 is idle breathing, row 2 is the wind-up, row 3 is the attack and return to idle. Nothing crosses a cell border.
```

**Negative prompt** (untuk alat yang punya kolomnya, misalnya Leonardo AI):

```text
text, letters, numbers, watermark, logo, grid lines, cell borders, frame, cast shadow, drop shadow, ground, floor, scenery, gradient background, checkerboard, glow on background, green fur, green clothing, green glow, moss, leaves, facing right, extra limbs, extra legs, duplicate character, cropped body, cropped weapon, cropped wings, inconsistent scale, detached particles, transparent mist, blurry, 3D render, photorealistic
```

## 2. Prompt monster

### 2.1 Smuggler Cutthroat (`mon_ch2_harbor_bandit`)

Penyelundup yang menguasai jalan di luar Misstown sejak pelabuhan dijaga ketat. Muncul di Lv 8-9, menyerang dari baris depan.

Warna kunci: mantel biru laut `#2F4A66`, biru tua `#1E2C40`, krem kotor `#C9B48E`, kulit cokelat `#7A4E30`, merah syal `#A63A34`, baja `#AEB6C0`.

**Simpan gambar mentah** → `assets/sprites/mon_ch2_harbor_bandit_battle_sheet.jpeg`

**Hasil skrip, dibaca game** → `assets/sprites/mon_ch2_harbor_bandit_battle_sheet.png` (512x384)

```text
16-bit and 32-bit HD-2D JRPG monster sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CHARACTER: a wiry adult dock smuggler and knife fighter. Faded navy-blue sailor coat with the sleeves torn off at the elbows, over a dirty cream shirt. A red scarf covers the mouth and nose, a dark navy bandana is tied over short messy black hair, sharp narrowed brown eyes stay visible. Wide brown leather belt with two small pouches and one coil of rope on the hip, loose dark trousers tucked into worn brown sea boots, bandaged forearms. No hood, no cape, no armor.
WEAPON: one heavy hooked smuggler's knife, broad single-edged steel blade about as long as his forearm, wrapped leather grip, held in the hand closer to the left edge. The other hand is empty. Same design and same length in every cell.
PALETTE: #2F4A66, #1E2C40, #C9B48E, #7A4E30, #A63A34, #AEB6C0.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward unseen opponents beyond the left edge. Never flip, never turn toward the right or toward the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
The knife must stay fully inside its own cell and must never point lower than the feet.
Row 1, IDLE AND BREATHING (4 frames, seamless loop, feet never move):
  1. low crouched stance facing left, knees bent, knife held forward at chest height, empty hand low behind him
  2. same stance, shoulders rise slightly, scarf end lifts to the right
  3. top of the breath, weight shifts a little to the front foot, knife tip tilts up
  4. settling back toward frame 1
Row 2, WIND-UP (4 consecutive frames, cells 5 to 8):
  5. sinks lower, knife hand pulls back to the right hip
  6. body twists away, shoulder facing left, empty hand reaches forward as a guard
  7. deepest wind-up, knife drawn far back behind the hip, back heel raised
  8. springs off the back foot toward the left, knife arm starting forward
Row 3, ATTACK (4 consecutive frames continuing from cell 8, cells 9 to 12):
  9. lunging slash halfway, torso driving to the left, arm swinging across
  10. impact: front knee bent deep, knife arm fully extended to the left at waist height, scarf blown to the right
  11. follow-through, knife carried past the body, head low
  12. pulling back into the crouched stance of cell 1
EFFECTS: none detached from the body. No slash trails, no shockwaves, no dust, no flying debris, no loose sparks, no motion blur; the game draws those separately.
VIEW: top-down 35-degree isometric JRPG camera, body upright, chibi JRPG proportions about 3.5 heads tall, lean and quick.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any green on the character.
```

Periksa khusus:

- Wajahnya tertutup syal dan kepalanya memakai bandana, bukan tudung, supaya tidak tertukar dengan Bandit Scout dari Chapter 1.
- Pisaunya hanya satu di semua sel.

### 2.2 Bristleback Charger (`mon_ch2_plains_boar`)

Babi hutan raksasa di padang Vaelen. Muncul di Lv 9-10; lambat, tetapi serudukannya berat.

Warna kunci: bulu karat `#9A4F2C`, cokelat tua `#4E2A1E`, duri `#2B2023`, gading `#E8DCC0`, moncong `#B07864`, mata `#FFB13A`.

**Simpan gambar mentah** → `assets/sprites/mon_ch2_plains_boar_battle_sheet.jpeg`

**Hasil skrip, dibaca game** → `assets/sprites/mon_ch2_plains_boar_battle_sheet.png` (512x384)

```text
16-bit and 32-bit HD-2D JRPG monster sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CHARACTER: a huge battle-scarred wild boar of the open steppe, massive humped shoulders, short thick legs, small hindquarters. Coarse rust-brown fur, darker on the legs and belly. A tall ridge of long stiff blackish bristles like quills runs from between the ears to the middle of the back. Two pairs of curved ivory tusks, the lower pair very large, one of them chipped. Broad scarred snout, small amber eyes, torn ear, dried mud on the hooves.
WEAPON: none. It attacks with its tusks. The tusks, the chipped tip and the bristle ridge keep the same design and size in every cell.
PALETTE: #9A4F2C, #4E2A1E, #2B2023, #E8DCC0, #B07864, #FFB13A.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward unseen opponents beyond the left edge. Never flip, never turn toward the right or toward the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body boar per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, total height including the bristles about 72% of the cell and total length from snout to tail at most 86% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
The snout and the tusks may come close to hoof level but must never go lower than the hooves.
Row 1, IDLE AND BREATHING (4 frames, seamless loop, feet never move):
  1. stands on all four hooves facing left, head lowered, tusks forward
  2. same stance, flanks expand, bristles lift slightly
  3. top of the breath, bristles fully raised, ears pinned back
  4. settling back toward frame 1
Row 2, WIND-UP (4 consecutive frames, cells 5 to 8):
  5. head dips, front left hoof scrapes the ground
  6. hoof pulled back, shoulders drop, bristles rising
  7. deepest wind-up, whole body pushed back onto the hind legs, head tucked low, bristles fully spread
  8. hind legs push off, body stretching toward the left
Row 3, ATTACK (4 consecutive frames continuing from cell 8, cells 9 to 12):
  9. charging, front hooves off the ground, hind hooves still at the baseline, head low
  10. impact: front hooves planted, neck thrown upward to the left, tusks hooking up at their highest point
  11. follow-through, head high and turned slightly, bristles swept to the right
  12. dropping back to the stance of cell 1
EFFECTS: none detached from the body. No slash trails, no shockwaves, no dust, no flying debris, no loose sparks, no motion blur; the game draws those separately.
VIEW: top-down 35-degree isometric JRPG camera, heavy four-legged beast seen from slightly above, chunky JRPG monster proportions with an oversized head and shoulders.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any green on the character.
```

Periksa khusus:

- Di sel 9 kaki belakangnya tetap di garis tanah. Kalau keempat kakinya terangkat, skrip menurunkannya ke tanah.
- Empat taring di semua sel, satu di antaranya gompal.
- Badannya tidak terpotong di sisi kiri atau kanan sel.

### 2.3 Gale-Wing Raptor (`mon_ch2_steppe_hawk`)

Burung pemangsa stepa Vaelen yang menunggangi angin. Muncul di Lv 10-11; paling cepat di antara keenamnya dan bisa menyerang baris belakang.

Warna kunci: bulu emas `#C8923A`, cokelat bulu `#6B4426`, krem dada `#EAD9B0`, ujung sayap `#2E3A5C`, paruh dan cakar `#3A3436`, mata `#FF8A2A`.

**Simpan gambar mentah** → `assets/sprites/mon_ch2_steppe_hawk_battle_sheet.jpeg`

**Hasil skrip, dibaca game** → `assets/sprites/mon_ch2_steppe_hawk_battle_sheet.png` (512x384)

```text
16-bit and 32-bit HD-2D JRPG monster sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CHARACTER: a giant bird of prey as tall as a man's chest, hawk build with a strong hooked dark beak and fierce orange eyes. Golden-brown feathers, cream breast with dark brown bars, slate-blue flight feathers at the wing tips, a swept-back crest of three long feathers on the head, fan-shaped tail. Thick feathered thighs and very large dark talons.
WEAPON: none. It attacks with its talons. Crest, tail and talons keep the same design and size in every cell.
PALETTE: #C8923A, #6B4426, #EAD9B0, #2E3A5C, #3A3436, #FF8A2A.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward unseen opponents beyond the left edge. Never flip, never turn toward the right or toward the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body raptor per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, height from the talons to the crest about 60% of the cell in the idle cells, raised wings may reach 88% of the cell, wing span never wider than 86% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
The talons are always the lowest point of the bird. Wing tips and tail must never go lower than the talons.
Row 1, IDLE AND BREATHING (4 frames, seamless loop, feet never move):
  1. perched low on both talons facing left, wings half open and raised behind the body, head forward
  2. same pose, wings open a little wider, chest feathers puffed
  3. top of the breath, wings at the widest of this row, crest raised
  4. wings folding back toward frame 1
Row 2, WIND-UP (4 consecutive frames, cells 5 to 8):
  5. crouches on both legs, wings rising
  6. wings swept straight up, beak open in a shriek, body leaning back
  7. deepest wind-up, wings high and arched back, one leg drawn up with the talons spread, standing on the other leg
  8. pushes off toward the left, wings starting the downbeat, trailing talon at the baseline
Row 3, ATTACK (4 consecutive frames continuing from cell 8, cells 9 to 12):
  9. body tilted back, both talons swinging forward to the left, wings spread behind
  10. impact: both talons fully extended to the left and open, wings stretched up and back
  11. follow-through, talons closed, wings sweeping down but still above the talons
  12. landing back in the pose of cell 1
EFFECTS: none detached from the body. No slash trails, no shockwaves, no dust, no flying debris, no loose sparks, no motion blur; the game draws those separately.
VIEW: top-down 35-degree isometric JRPG camera, large bird seen from slightly above, bold readable JRPG monster silhouette.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any green on the character.
```

Periksa khusus:

- Cakarnya menjadi titik terendah di semua sel. Skrip menempelkan piksel terbawah ke tanah, jadi sayap atau ekor yang lebih rendah membuat badannya melompat-lompat. Karena itu ia digambar bertengger, bukan terbang tinggi.
- Sayapnya berbulu, bukan selaput.
- Ujung sayap biru tua tidak bergeser menjadi hijau kebiruan.

### 2.4 Aether-Drenched Hound (`mon_ch2_rune_hound`)

Anjing perang yang lepas dan terlalu lama minum dari saluran pembuangan Aether di sekitar Aethelgard. Muncul di Lv 11-12.

Warna kunci: bulu abu kebiruan `#3E4A63`, bulu gelap `#232838`, besi rantai `#6E7480`, kristal `#6C7BFF`, ungu Aether `#A66CFF`, taring `#E6E2D6`.

**Simpan gambar mentah** → `assets/sprites/mon_ch2_rune_hound_battle_sheet.jpeg`

**Hasil skrip, dibaca game** → `assets/sprites/mon_ch2_rune_hound_battle_sheet.png` (512x384)

```text
16-bit and 32-bit HD-2D JRPG monster sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CHARACTER: a lean muscular war hound mutated by raw Aether. Short slate blue-gray fur, almost black on the back and legs. Jagged blue-violet crystal shards grow out of the spine and the shoulder nearest the viewer, and thin glowing blue-violet veins run from them down the neck and the front legs. Solid glowing violet eyes, bared teeth, cropped ears. A broken iron collar with three links of torn chain hangs at the neck, the only piece of gear left.
WEAPON: none. It attacks by biting. The crystals, the collar and the chain keep the same design, number and size in every cell.
PALETTE: #3E4A63, #232838, #6E7480, #6C7BFF, #A66CFF, #E6E2D6.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward unseen opponents beyond the left edge. Never flip, never turn toward the right or toward the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body hound per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, total height including the crystals about 72% of the cell and total length from nose to tail at most 86% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
The muzzle and the chain must never go lower than the paws.
Row 1, IDLE AND BREATHING (4 frames, seamless loop, feet never move):
  1. stands on all four paws facing left, head low, teeth bared, crystals at medium glow
  2. same stance, ribs expand, crystals slightly brighter
  3. top of the breath, hackles raised, crystals brightest of this row
  4. settling back toward frame 1
Row 2, WIND-UP (4 consecutive frames, cells 5 to 8):
  5. front legs spread, chest drops
  6. weight moves back, veins along the neck light up
  7. deepest wind-up, hindquarters low, jaws opening, crystals fully lit
  8. hind legs push off, body stretching toward the left, hind paws still at the baseline
Row 3, ATTACK (4 consecutive frames continuing from cell 8, cells 9 to 12):
  9. pouncing, front paws raised, jaws wide open, hind paws at the baseline
  10. impact: jaws snapping shut far to the left, neck fully extended, crystals flaring almost white
  11. follow-through, head jerking to the side, chain swinging, glow fading
  12. back to the stance of cell 1, crystals at medium glow
EFFECTS: none detached from the body. No slash trails, no shockwaves, no dust, no flying debris, no loose sparks, no motion blur; the game draws those separately.
VIEW: top-down 35-degree isometric JRPG camera, four-legged beast seen from slightly above, JRPG monster proportions with a slightly oversized head and chest.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any green on the character.
```

Periksa khusus:

- Cahayanya biru-ungu, bukan toska atau hijau.
- Kristal tetap menempel di badan dan cahayanya tidak mewarnai latar.
- Tidak memakai pelat baja, supaya tidak tertukar dengan Zepharion War Hound.

### 2.5 Sylvan Mist-Stalker (`mon_ch2_mist_stalker`)

Pemburu yang hidup di dalam kabut Sylvanveil, jarang terlihat utuh. Muncul di Lv 12-13; cakarnya menjangkau dari baris mana pun.

Warna kunci: bulu kelabu ungu `#8A82B8`, bayangan `#3C3658`, perut pucat `#D9D3E6`, tanduk `#B8A58A`, mata `#F4E58A`, cakar `#2A2638`.

**Simpan gambar mentah** → `assets/sprites/mon_ch2_mist_stalker_battle_sheet.jpeg`

**Hasil skrip, dibaca game** → `assets/sprites/mon_ch2_mist_stalker_battle_sheet.png` (512x384)

```text
16-bit and 32-bit HD-2D JRPG monster sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CHARACTER: a tall slender forest predator, a cross between a lynx and a wolf, with unusually long forelegs. Smoky lavender-gray fur with darker violet stripes, pale underside, a thick ruff around the neck and tufted ears. Two pale wooden antler-like horns with three short points each curve backward from the brow. Large pale-yellow eyes without pupils. Long dark hooked claws. The end of the long tail and the fur at the elbows fade into solid pale lavender wisps of mist that stay joined to the body.
WEAPON: none. It attacks with the claws of its long forelegs. The horns, stripes and claws keep the same design and size in every cell.
PALETTE: #8A82B8, #3C3658, #D9D3E6, #B8A58A, #F4E58A, #2A2638.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward unseen opponents beyond the left edge. Never flip, never turn toward the right or toward the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body stalker per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, total height including the horns about 80% of the cell and total length at most 86% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
The tail and the mist wisps must never go lower than the paws, and the wisps are opaque solid pixels, never transparent.
Row 1, IDLE AND BREATHING (4 frames, seamless loop, feet never move):
  1. low prowling stance facing left on all four paws, head level with the shoulders, tail curved up
  2. same stance, shoulder blades rise, tail tip sways
  3. top of the breath, ruff spread, eyes brighter
  4. settling back toward frame 1
Row 2, WIND-UP (4 consecutive frames, cells 5 to 8):
  5. one long foreleg lifts, head turning to the prey
  6. rises on the hind legs, foreleg drawn back over the shoulder
  7. deepest wind-up, standing on the hind legs, both claws raised high, back arched
  8. falls forward to the left, claws starting down, hind paws at the baseline
Row 3, ATTACK (4 consecutive frames continuing from cell 8, cells 9 to 12):
  9. raking claw halfway down, body stretched to the left
  10. impact: foreleg fully extended to the left at knee height, claws spread, ruff blown back
  11. follow-through, claw swept past the body, head low, tail high
  12. returning to the prowling stance of cell 1
EFFECTS: none detached from the body. No slash trails, no shockwaves, no dust, no flying debris, no loose sparks, no motion blur; the game draws those separately.
VIEW: top-down 35-degree isometric JRPG camera, long-limbed beast seen from slightly above, elegant and eerie JRPG monster silhouette.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any green on the character.
```

Periksa khusus:

- Kabutnya menyatu dengan ekor dan siku, dan tidak tembus pandang. Kabut tipis akan bercampur hijau latar lalu terbuang.
- Tidak ada lumut atau daun di tanduk dan bulunya.
- Tanduknya tetap di dalam sel saat ia berdiri di sel 6-7.

### 2.6 Zepharion Recon Trooper (`mon_ch2_zeph_vanguard`)

Regu pengintai yang berjalan di depan pasukan Zepharion menuju Sylvanveil. Muncul di Lv 12-13; paling tebal HP dan DEF-nya.

Warna kunci: zirah `#2B2B33`, merah tua `#7A1620`, abu jubah `#5A5560`, baja `#A9B0BC`, kulit `#6B4A34`, lensa `#E0A23A`.

**Simpan gambar mentah** → `assets/sprites/mon_ch2_zeph_vanguard_battle_sheet.jpeg`

**Hasil skrip, dibaca game** → `assets/sprites/mon_ch2_zeph_vanguard_battle_sheet.png` (512x384)

```text
16-bit and 32-bit HD-2D JRPG monster sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CHARACTER: a Zepharion imperial scout soldier, athletic adult. Light blackened-steel breastplate and shin guards over a dark crimson padded coat, one segmented pauldron on the left shoulder only. Open-faced blackened helmet with a short neck guard and no crest, brass scouting goggles with round amber lenses pulled down over the eyes, a dark crimson cloth covering the mouth. A short hooded ash-gray travel cape reaching the waist, a rolled map case across the lower back, leather gloves, light boots. A plain black diamond emblem on the chest.
WEAPON: one straight infantry spear about as long as the soldier is tall, dark wooden shaft, narrow steel leaf-shaped head, short crimson cord below the head. Held with both hands. Same design and same length in every cell.
PALETTE: #2B2B33, #7A1620, #5A5560, #A9B0BC, #6B4A34, #E0A23A.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward unseen opponents beyond the left edge. Never flip, never turn toward the right or toward the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body soldier per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 72% of the cell, leaving room for the spear, empty margin on every side. Nothing may touch or cross a cell border.
The spear must stay fully inside its own cell, drawn diagonally or foreshortened where needed, and neither end may point lower than the feet.
Row 1, IDLE AND BREATHING (4 frames, seamless loop, feet never move):
  1. alert stance facing left, spear held diagonally across the body, tip up toward the left
  2. same stance, shoulders rise slightly, cape edge lifts
  3. top of the breath, head turns a little to scan, goggles catch the light
  4. settling back toward frame 1
Row 2, WIND-UP (4 consecutive frames, cells 5 to 8):
  5. spear lowered to hip height, tip toward the left
  6. front foot slides left, rear hand pulls the shaft back to the right
  7. deepest wind-up, body turned sideways, spear drawn back close to the body, knees bent
  8. back foot pushes off, spear starting forward
Row 3, ATTACK (4 consecutive frames continuing from cell 8, cells 9 to 12):
  9. thrust halfway, torso leaning to the left
  10. impact: long lunge, both arms extended, spear thrust to the left at chest height, cape blown to the right
  11. holding the lunge, spear tip dipping slightly
  12. drawing back to the alert stance of cell 1
EFFECTS: none detached from the body. No slash trails, no shockwaves, no dust, no flying debris, no loose sparks, no motion blur; the game draws those separately.
VIEW: top-down 35-degree isometric JRPG camera, body upright, chibi JRPG proportions about 3.5 heads tall, disciplined and solid.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any green on the character.
```

Periksa khusus:

- Ujung dan pangkal tombaknya tidak melewati batas sel, terutama di sel 7 dan 10.
- Helmnya tanpa jambul dan tanpa perisai, supaya beda dari Komandan Penyergap dan prajurit biasa.
- Tombaknya bermata satu.

## 3. Daftar file

Semua file ada di `assets/sprites/`. Dua kolom PNG dihasilkan skrip; Anda hanya membuat JPEG-nya.

| Monster | Gambar mentah dari AI | Battle sheet PNG (512x384) | Wujud peta PNG (512x1024) |
|---|---|---|---|
| Smuggler Cutthroat | `mon_ch2_harbor_bandit_battle_sheet.jpeg` | `mon_ch2_harbor_bandit_battle_sheet.png` | `mon_ch2_harbor_bandit_sheet.png` |
| Bristleback Charger | `mon_ch2_plains_boar_battle_sheet.jpeg` | `mon_ch2_plains_boar_battle_sheet.png` | `mon_ch2_plains_boar_sheet.png` |
| Gale-Wing Raptor | `mon_ch2_steppe_hawk_battle_sheet.jpeg` | `mon_ch2_steppe_hawk_battle_sheet.png` | `mon_ch2_steppe_hawk_sheet.png` |
| Aether-Drenched Hound | `mon_ch2_rune_hound_battle_sheet.jpeg` | `mon_ch2_rune_hound_battle_sheet.png` | `mon_ch2_rune_hound_sheet.png` |
| Sylvan Mist-Stalker | `mon_ch2_mist_stalker_battle_sheet.jpeg` | `mon_ch2_mist_stalker_battle_sheet.png` | `mon_ch2_mist_stalker_sheet.png` |
| Zepharion Recon Trooper | `mon_ch2_zeph_vanguard_battle_sheet.jpeg` | `mon_ch2_zeph_vanguard_battle_sheet.png` | `mon_ch2_zeph_vanguard_sheet.png` |

## 4. Memasang ke monsters.json

Keenam monster sudah terpasang. Contoh dari Bristleback Charger:

```json
{
  "battle_sprite": {
    "hframes": 4,
    "vframes": 3,
    "proportion": [1.15, 1.15],
    "stance": [0, 1, 2, 3],
    "windup": [4, 5, 6, 7],
    "strike": [8, 9, 10],
    "cast": [4, 5, 6, 7, 9],
    "recover": 11,
    "stance_fps": 4,
    "drawn_direction": -1
  },
  "assets": {
    "battle_sheet": "res://assets/sprites/mon_ch2_plains_boar_battle_sheet.png",
    "sprite_sheet": "res://assets/sprites/mon_ch2_plains_boar_sheet.png"
  }
}
```

Nilai yang berbeda di tiap monster:

| Monster | `proportion` | `stance_fps` |
|---|---|---|
| Smuggler Cutthroat | tidak perlu | 5 |
| Bristleback Charger | `[1.15, 1.15]` | 4 |
| Gale-Wing Raptor | `[1.1, 1.1]` | 5 |
| Aether-Drenched Hound | `[1.1, 1.1]` | 4 |
| Sylvan Mist-Stalker | `[1.2, 1.2]` | 4 |
| Zepharion Recon Trooper | tidak perlu | 4 |

`proportion` mengatur ukurannya di arena, jadi semua monster tetap digambar memenuhi selnya.

Raptor memakai `stance` `[0, 1, 2, 1]` dan `recover` `0`, karena sayapnya terlipat di frame 3 dan 11. Bila gambarnya dibuat ulang dengan sayap terbuka di sana, kembalikan ke `[0, 1, 2, 3]` dan `11`.

Keenamnya belum punya sihir; `cast` sudah disiapkan bila nanti diberi Rune.
