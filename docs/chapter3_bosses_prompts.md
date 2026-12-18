# Master Prompt Visual: Boss Chapter 3

Prompt battle sheet untuk tiga boss Chapter 3. Ketiganya sudah terpasang; prompt ini dipakai bila gambarnya ingin dibuat ulang. Tiap blok sudah lengkap: salin, tempel, jalankan.

- [1. Cara pakai](#1-cara-pakai)
- [2. Prompt boss](#2-prompt-boss)
- [3. Memasang ke game](#3-memasang-ke-game)

| Boss | ID | Status |
|---|---|---|
| Mandor Tungku Zepharion | `boss_ch3_furnace_overseer` | Terpasang |
| Penjaga Mahkota | `boss_ch3_crown_sentinel` | Terpasang |
| Panglima Gerbang Northwatch | `boss_ch3_northwatch_warden` | Terpasang |

Malakor tetap memakai gambar Chapter 1. Potret dialog ketiganya opsional dan tidak dibahas di sini; tanpa potret, dialognya tetap berjalan.

## 1. Cara pakai

1. Jalankan promptnya dengan rasio 4:3, disarankan 2304x1728 (sel 576x576). Lampirkan `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg` sebagai referensi **gaya dan susunan grid saja**, bukan bentuk tokohnya.
2. Simpan hasilnya sebagai **`.jpeg`** di `assets/sprites/ch3/` dengan nama di atas promptnya.
3. Pasang menurut [bagian 3](#3-memasang-ke-game).

Baris 1 dipakai untuk diam, baris 2 ancang-ancang, dan baris 3 mengayun, kena (sel 10), gerak lanjutan, lalu bersiap lagi. Semua sel menghadap **kiri**; game yang mencerminkannya.

**Periksa sebelum menyimpan**

- Tepat 12 sel, satu tokoh per sel, ukurannya sama, dan tidak ada yang melewati batas sel.
- Kaki menjadi titik terbawah. Senjata yang lebih rendah dari kaki membuat tokohnya melayang.
- Tidak ada warna hijau di badan, teks, garis kotak, bayangan lantai, atau cahaya yang mewarnai latar.

**Bila grid meleset**, kirim perintah ini bersama gambarnya:

```text
Keep the exact same design, colors and pixel art style. Redraw it as a strict 4 columns x 3 rows grid of 12 equal square cells on a flat solid #00FF00 background, 4:3 landscape. Every cell shows the same character at the same scale, facing left, feet on the same baseline, with empty margin on every side. Row 1 is idle breathing, row 2 is the wind-up, row 3 is the attack and return to idle. Nothing crosses a cell border.
```

**Negative prompt** (untuk alat yang punya kolomnya, misalnya Leonardo AI):

```text
text, letters, numbers, watermark, logo, grid lines, cell borders, frame, cast shadow, drop shadow, ground, floor, scenery, gradient background, checkerboard, glow on background, green clothing, green glow, facing right, extra limbs, duplicate character, cropped body, cropped weapon, inconsistent scale, detached particles, blurry, 3D render, photorealistic
```

## 2. Prompt boss

### 2.1 Mandor Tungku Zepharion (`boss_ch3_furnace_overseer`)

Pengawas pabrik Soul Cannon di Ironhollow. Pemarah dan suka membentak pekerjanya. Lawan di `battle_ch3_ironhollow_overseer`, diapit dua Zepharion Heavy Guard, jadi siluetnya harus jelas berbeda dari mereka: tanpa helm, tanpa perisai, bercelemek.

Warna kunci: celemek kulit `#6B3F2A`, besi jelaga `#34323A`, merah Zepharion `#8C3A1C`, bara `#FF7A2A`, kulit `#C98A66`, baja `#A9B0BC`.

**Simpan gambar mentah** → `assets/sprites/ch3/boss_ch3_furnace_overseer_battle_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG boss sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CHARACTER: the furnace foreman of the Zepharion empire, a huge barrel-chested middle-aged man with a thick neck, big belly and massive forearms. Bald head, thick black beard braided short and singed at the tips, heavy scowling eyebrows, round dark smelting goggles pushed up on the forehead, soot stains on the cheeks. A long scorched brown leather smith's apron over a dark rust-red work tunic, one heavy riveted soot-black iron shoulder plate on the left shoulder, thick iron-plated gauntlets up to the elbows, wide belt with a ring of big iron keys, heavy iron-capped boots. No helmet, no shield, no cape.
WEAPON: one long-handled two-handed furnace hammer, a blocky dark iron head as big as his torso, its striking face glowing orange like heated metal, dark wooden shaft with iron rings. Total length about three quarters of his height. Same design and same length in every cell.
PALETTE: #6B3F2A, #34323A, #8C3A1C, #FF7A2A, #C98A66, #A9B0BC.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward unseen opponents beyond the left edge. Never flip, never turn toward the right or toward the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
The hammer must stay fully inside its own cell, also when raised, and its head must never go lower than the boots.
Row 1, IDLE AND BREATHING (4 frames, seamless loop, feet never move):
  1. wide heavy stance facing left, hammer held across the belly in both hands, head of the hammer toward the left
  2. same stance, shoulders and belly rise slightly, beard lifts a little
  3. top of the breath, chest fullest, striking face glowing a little brighter
  4. settling back toward frame 1
Row 2, WIND-UP (4 consecutive frames, cells 5 to 8):
  5. drags the hammer back to the right side, left shoulder forward, teeth clenched
  6. hammer lifts behind the right shoulder, weight shifting to the back foot
  7. deepest wind-up, hammer held high behind the head, body coiled, striking face at its brightest
  8. front foot stamps to the left, hammer starts to come over
Row 3, HEAVY ULTIMATE ATTACK (4 consecutive frames continuing from cell 8, cells 9 to 12):
  9. hammer halfway down, torso driving forward to the left
  10. impact: hammer slammed down in front of him on the left at boot level, knees bent deep, apron swinging up
  11. leaning on the hammer, shoulders heaving, striking face dimming
  12. hauling the hammer back up to the stance of cell 1
EFFECTS: none detached from the body. No slash trails, no shockwaves, no explosions, no flying debris, no loose sparks, no motion blur; the game draws those separately.
VIEW: top-down 35-degree isometric JRPG camera, body upright, JRPG heroic proportions about 4 heads tall, wide and heavy.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any green on the character.
```

Periksa khusus:

- Kepala palu tetap utuh di sel 7, 8, dan 10, dan tidak lebih rendah dari sepatu.
- Cahaya bara hanya di muka palu. Tidak ada percikan lepas atau warna jingga di latar.
- Kepalanya botak dan terlihat, supaya tidak tertukar dengan Heavy Guard di sebelahnya.

### 2.2 Penjaga Mahkota (`boss_ch3_crown_sentinel`)

Penjaga batu di depan singgasana Aethel-Crown, setinggi tiga orang. Tenang dan sopan; ia menguji Raiden, bukan membencinya. Suaranya keluar dari dinding, jadi wajahnya tidak punya mulut. Menurut Bramwell ia mirip mesin di Aethelgard, tetapi bikinannya jauh lebih rapi. Lawan di `battle_ch3_crown_sentinel`, dan satu-satunya dari ketiganya yang merapal sihir.

Warna kunci: marmer `#C9D1DC`, batu teduh `#7F8DA3`, emas tua `#C9A24A`, biru malam `#2E3A5C`, inti `#8FD0FF` dan `#F2F8FF`.

**Simpan gambar mentah** → `assets/sprites/ch3/boss_ch3_crown_sentinel_battle_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG boss sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CHARACTER: an ancient royal guardian statue brought to life, colossal, dignified and calm. Tall noble silhouette like a cathedral column, straight back, long legs, broad square shoulders. Body of smooth pale blue-grey marble carved as ceremonial armor, precise seams, thin old-gold inlay lines, a few fine cracks and chipped edges from age. A smooth faceless stone mask with two narrow pale-blue glowing eyes and no mouth at all. A carved stone crown with five points grows out of the head, one point broken off. Carved marble skirt plates like a royal tabard with a plain sunrise relief in old gold. In the center of the chest a clear pale-blue crystal core set in a perfect gold ring. Very large carved forearms shaped like tower shields, ending in strong four-fingered stone hands. It must not look like a crude rock golem: no rubble, no pipes, no copper, no rivets, no iron bands.
WEAPON: none. It fights with its stone arms. Crown, core, gold lines and forearms keep the same design and size in every cell.
PALETTE: #C9D1DC, #7F8DA3, #C9A24A, #2E3A5C, #8FD0FF, #F2F8FF. No moss, no verdigris, no teal.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward unseen opponents beyond the left edge. Never flip, never turn toward the right or toward the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body statue per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height including the crown about 86% of the cell and figure width at most 80% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
A hand may rest at foot level but must never go lower than the feet.
Row 1, IDLE AND BREATHING (4 frames, seamless loop, feet never move):
  1. upright guard stance facing left, forearms held low in front like two shields, core at medium glow
  2. same stance, shoulder plates rise slightly, core a little brighter
  3. top of the breath, head lifted slightly, core brightest of this row
  4. settling back toward frame 1, core dimming
Row 2, WIND-UP AND SPELL CASTING (4 consecutive frames, cells 5 to 8):
  5. right hand placed over the chest core in a solemn salute, head slightly bowed
  6. both arms open to the sides, gold lines light up pale blue, core clearly brighter
  7. both hands lift above the shoulders, palms open, weight on the back foot
  8. highest point: hands joined overhead, body arched back, core and gold lines at maximum brightness, the whole figure still inside the cell
Row 3, HEAVY ULTIMATE ATTACK (4 consecutive frames continuing from cell 8, cells 9 to 12):
  9. one long step to the left, joined hands falling, torso bending forward
  10. impact: both forearms driven down in front of it on the left side, one knee bent deep, core flaring almost white
  11. holding the pose with head lowered, gold lines fading
  12. rising back upright to the stance of cell 1, core back to medium glow
EFFECTS: none detached from the body. No slash trails, no shockwaves, no explosions, no flying debris, no loose sparks, no motion blur; the game draws those separately.
VIEW: top-down 35-degree isometric JRPG camera, body upright. Colossal proportions: small crowned head, long body, about 5 heads tall, it must read as three times the height of a normal person.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any green on the character.
```

Periksa khusus:

- Gambar tetap memenuhi selnya seperti boss lain; ukuran raksasa 1,8 kali diatur `battle_sprite.proportion`.
- Tidak ada mulut, dan mahkotanya bagian dari kepala dengan satu ujung patah yang sama di semua sel.
- Intinya biru muda, bukan toska atau hijau, dan cahayanya tidak mewarnai latar.
- Sekilas tidak mirip Aether-Core Construct: ramping, pucat, tanpa pipa tembaga.

### 2.3 Panglima Gerbang Northwatch (`boss_ch3_northwatch_warden`)

Penjaga tuas gerbang bersalju di ujung utara Central. Pasukannya sudah mundur, ia tidak. Musuh yang memegang janji, jadi sikapnya tegak dan tenang, bukan kejam. Lawan di `battle_ch3_northwatch_warden`, di arena bersalju, diapit dua Zepharion Recon Trooper yang serba hitam.

Warna kunci: zirah putih `#D8DCE4`, bayangan zirah `#8A94A8`, biru baja `#3C4A66`, merah tua `#7A1620`, bulu kelabu `#6E6A70`, baja tombak `#A9B0BC`.

**Simpan gambar mentah** → `assets/sprites/ch3/boss_ch3_northwatch_warden_battle_sheet.jpeg`

```text
16-bit and 32-bit HD-2D JRPG boss sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CHARACTER: the veteran gate commander of the Northwatch, a tall, straight-backed adult knight. Heavy full plate armor in frost-white enamel with steel-blue shadows and dark seams, battered by years of service: scratches, dents and chipped enamel on the edges. A closed white helmet shaped like a watchtower, flat top with small battlement notches, one narrow dark visor slit; no plume and no horns. A thick grey wolf-fur collar, a short dark crimson half cape hanging only from the right shoulder to the waist, a steel-blue tabard with a plain white gate emblem, one large iron key on a chain at the belt, white armored boots. No shield. The face is never visible.
WEAPON: one heavy gate spear held in both hands, thick dark steel shaft and a broad white-steel leaf-shaped blade with a short crossbar. Total length no longer than the figure is tall. Same design and same length in every cell.
PALETTE: #D8DCE4, #8A94A8, #3C4A66, #7A1620, #6E6A70, #A9B0BC.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward unseen opponents beyond the left edge. Never flip, never turn toward the right or toward the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 74% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
The whole spear must stay inside its own cell in every frame, mostly by holding it diagonally; both ends are always visible, and neither end ever goes lower than the boots.
Row 1, IDLE AND BREATHING (4 frames, seamless loop, feet never move):
  1. firm guard stance facing left, spear held diagonally across the body, blade up toward the left, butt end behind the right hip
  2. same stance, shoulders rise slightly, fur collar and half cape stir to the right
  3. top of the breath, spear blade lifted a little
  4. settling back toward frame 1
Row 2, WIND-UP (4 consecutive frames, cells 5 to 8):
  5. spear drawn back along the right side, left shoulder forward, knees bending
  6. body turned into the wind-up, spear raised diagonally above the right shoulder
  7. deepest wind-up, spear drawn back behind the helmet, weight on the back foot, half cape swinging
  8. front foot drives left, spear swinging forward
Row 3, HEAVY ULTIMATE ATTACK (4 consecutive frames continuing from cell 8, cells 9 to 12):
  9. spear sweeping forward to the left at waist height, torso leaning in
  10. impact: long lunge to the left with the blade fully extended at chest height, hands moved back along the shaft so the body stays on the right half of the cell and the blade tip stays inside the cell
  11. holding the lunge, half cape falling, blade steady
  12. stepping back and raising the spear to the stance of cell 1
EFFECTS: none detached from the body. No slash trails, no shockwaves, no explosions, no flying debris, no loose sparks, no motion blur; the game draws those separately.
VIEW: top-down 35-degree isometric JRPG camera, body upright, JRPG heroic proportions about 4 heads tall, solid and immovable.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any green on the character.
```

Periksa khusus:

- Kedua ujung tombak utuh di semua sel, terutama 7, 8, dan 10. Ini bagian yang paling sering gagal.
- Zirahnya putih dengan garis tepi gelap, supaya tetap terbaca di atas salju.
- Tanpa jambul dan tanpa jubah panjang, supaya tidak tertukar dengan Komandan Misstown atau Kapten Zepharion.

## 3. Memasang ke game

`data/json/monsters.json` sudah lengkap, jadi gambar baru cukup menimpa `.jpeg` lamanya, lalu:

1. Jalankan `python tools/build_sprite_sheets.py`, lalu `python tools/build_placeholder_sprites.py` (menyusun wujud petanya dari battle sheet).
2. Buka proyek di Godot supaya file barunya diimpor.

Ukurannya diatur `proportion`: Mandor 1,1, Penjaga Mahkota 1,8, dan Panglima 1,15. Penjaga Mahkota memakai `cast` untuk pose merapalnya.

Wujud peta itu tidak punya gambar belakang, jadi di adegan jangan menghadapkan boss ke atas (`facing` 4).

| Boss | Pertarungan | Dialog |
|---|---|---|
| Mandor Tungku | `battle_ch3_ironhollow_overseer` | `ch3_ev08_ironhollow_furnace` |
| Penjaga Mahkota | `battle_ch3_crown_sentinel` | `ch3_ev13_crown_sentinel` |
| Panglima Gerbang | `battle_ch3_northwatch_warden` | `ch3_ev16b_gate_warden` |
