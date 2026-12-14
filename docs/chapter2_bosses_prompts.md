# Master Prompt Visual: Boss Chapter 2

Prompt battle sheet untuk tiga boss baru, beserta cara memasangnya ke `data/json/monsters.json`. Prompt ditulis dalam bahasa Inggris supaya lebih patuh di Leonardo AI dan Nano Banana. Tiap blok sudah lengkap: salin, tempel, jalankan.

- [1. Cara pakai](#1-cara-pakai)
- [2. Prompt boss](#2-prompt-boss)
- [3. Memasang ke monsters.json](#3-memasang-ke-monstersjson)

| Boss | ID | Data di `monsters.json` |
|---|---|---|
| Aether-Core Construct | `boss_aethelgard_construct` | Terpasang |
| Komandan Penyergap Elite Zepharion | `boss_ch2_misstown_commander` | Terpasang |
| Pyre-Warden Zepharion | `boss_ch2_sylvanveil_pyromancer` | Terpasang |

## 1. Cara pakai

1. Jalankan prompt bossnya dengan rasio 4:3. Ukuran yang disarankan 2304x1728 (sel 576x576).
2. Simpan hasilnya sebagai **`.jpeg`** di `assets/sprites/` dengan nama yang tertulis di atas promptnya. Jangan menyimpan gambar mentah langsung sebagai `.png`.
3. Jalankan `python tools/build_sprite_sheets.py` dari folder proyek. Skrip itu membuang latar hijau, mengecilkan tiap sel menjadi 128x128, lalu menulis `.png` yang dibaca game.
4. Buka proyek di Godot supaya file barunya diimpor.
5. Ubah entri bossnya menurut [bagian 3](#3-memasang-ke-monstersjson).

**Arti tiap sel di game**

| Baris | Sel | Nomor frame | Dipakai untuk |
|---|---|---|---|
| 1 | 1-4 | 0-3 | Diam dan bernapas, berulang |
| 2 | 5-8 | 4-7 | Ancang-ancang |
| 3 | 9-12 | 8-11 | Mengayun, kena, gerak lanjutan, kembali bersiap |

Baris 2 dan 3 dimainkan saat boss menyerang biasa atau memakai skill. Saat merapal sihir, yang dimainkan adalah baris 2 lalu sel 10 (`cast` di `battle_sprite`).

**Arah hadap:** semua sel digambar menghadap **kiri**. Di arena, musuh berdiri di sisi kiri dan party di kanan, jadi game mencerminkannya otomatis lewat `"drawn_direction": -1`. Jangan mencerminkan gambarnya sendiri.

**Skala:** Construct tetap digambar memenuhi selnya seperti boss lain. Ukuran raksasa 1,8 kali diatur `battle_sprite.proportion`, bukan dari gambar.

**Periksa sebelum menyimpan**

- Tepat 12 sel, satu tokoh per sel, ukurannya sama, dan tidak ada yang melewati batas sel.
- Kaki menjadi titik terbawah. Skrip menempelkan piksel terbawah ke tanah, jadi senjata yang lebih rendah dari kaki membuat tokoh melayang.
- Tidak ada warna hijau di badan. Hijau yang jauh lebih kuat daripada merah dan birunya ikut terhapus bersama latar.
- Tidak ada teks, garis kotak, bayangan di lantai, atau cahaya yang mewarnai latar.

**Negative prompt** (untuk alat yang punya kolomnya, misalnya Leonardo AI):

```text
text, letters, numbers, watermark, logo, grid lines, cell borders, frame, cast shadow, drop shadow, ground, floor, scenery, gradient background, checkerboard, glow on background, green clothing, green glow, facing right, extra limbs, duplicate character, cropped body, cropped weapon, inconsistent scale, detached particles, blurry, 3D render, photorealistic
```

## 2. Prompt boss

### 2.1 Aether-Core Construct (`boss_aethelgard_construct`)

Mesin batu pengangkut dari bengkel alkimia Aethelgard, umurnya setua temboknya. Bangun karena inti di dadanya kepanasan. Lawan di `ev_ch2_extra_04_aethelgard_reagent`.

Warna kunci: batu `#8C8577`, batu gelap `#4F4A45`, tembaga `#B06A3C`, besi `#3D424C`, inti `#5B6CFF` dan `#A45CFF`.

**Simpan gambar mentah** → `assets/sprites/boss_aethelgard_construct_battle_sheet.jpeg`

**Hasil skrip, dibaca game** → `assets/sprites/boss_aethelgard_construct_battle_sheet.png` (512x384)

```text
16-bit and 32-bit HD-2D JRPG boss sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CHARACTER: a colossal alchemical golem built two hundred years ago to haul fortress stone. Hulking silhouette, very wide shoulders, tiny head sunk between them, short thick legs, long heavy arms that almost reach the knees. Body of weathered grey-brown stone blocks held together by riveted dark iron bands and copper plates. In the center of the chest sits one large faceted blue-violet crystal core, glowing, behind a cracked round iron ring. Two glowing blue-violet slits for eyes. On its back a cluster of four bent copper steam pipes of different lengths, rising behind the shoulders. Both forearms are massive carved stone blocks engraved with glowing blue-violet rune lines, ending in blunt three-fingered stone fists.
WEAPON: none. It fights with its stone fists. Both fists, the core, the pipes and the rune engravings keep the same design and size in every cell.
PALETTE: #8C8577, #4F4A45, #B06A3C, #3D424C, #5B6CFF, #A45CFF. The copper is plain orange-brown metal with no verdigris and no green tarnish.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward unseen opponents beyond the left edge. Never flip, never turn toward the right or toward the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body golem per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 88% of the cell and figure width at most 80% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
A fist may rest at foot level but must never go lower than the feet.
Row 1, IDLE AND BREATHING (4 frames, seamless loop, feet never move):
  1. heavy stance facing left, knees bent, both fists hanging in front, core at medium glow
  2. same stance, chest blocks shift up slightly, core a little brighter
  3. top of the breath, shoulders raised, pipes tilted back, core brightest of this row
  4. settling back down toward frame 1, core dimming
Row 2, WIND-UP AND SKILL CASTING (4 consecutive frames, cells 5 to 8):
  5. leans back, both forearms crossing in front of the chest, rune lines begin to light up
  6. arms open wide, chest pushed forward, core clearly brighter, rune lines fully lit
  7. both fists lift above the shoulders, weight on the back foot, small white steam puffs touching the pipe mouths
  8. highest point: fists joined overhead, body arched back, core and runes at maximum brightness, the whole figure still inside the cell
Row 3, HEAVY ULTIMATE ATTACK (4 consecutive frames continuing from cell 8, cells 9 to 12):
  9. steps toward the left, joined fists start to fall, torso bending forward
  10. impact: both fists slammed down in front of the feet on the left side, back hunched, core flaring almost white
  11. holding the slam, head down, shoulders sinking, rune lines fading
  12. pushing itself back upright to the stance of cell 1, core back to medium glow
EFFECTS: none detached from the body. No slash trails, no shockwaves, no explosions, no flying debris, no loose sparks, no motion blur; the game draws those separately.
VIEW: top-down 35-degree isometric JRPG camera, body upright. Gigantic monster proportions: small head, enormous torso and arms, about 3 heads tall, it must read as nearly twice the size of a normal soldier.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any green on the character.
```

Periksa khusus:

- Kristal dan ukiran tetap biru-ungu. Cahayanya tidak mewarnai latar hijau di sekelilingnya.
- Uap menempel di mulut pipa. Kepulan yang lepas dari badan bisa terbuang atau tampil sebagai serpihan.
- Tembaganya tidak berkarat hijau; warna itu ikut terhapus bersama latar.

### 2.2 Komandan Penyergap Elite Zepharion (`boss_ch2_misstown_commander`)

Pemimpin barisan baju besi hitam yang menunggu di balik gerbang Misstown. Mengambil alih pengepungan setelah Jenderal Vane pergi ke hutan (`ch2_ev08`).

Warna kunci: zirah `#24242B`, merah tua `#7A1620`, jambul `#B3202C`, baja `#A9B0BC`, emas kusam `#9A7A3A`.

**Simpan gambar mentah** → `assets/sprites/boss_ch2_misstown_commander_battle_sheet.jpeg`

**Hasil skrip, dibaca game** → `assets/sprites/boss_ch2_misstown_commander_battle_sheet.png` (512x384)

```text
16-bit and 32-bit HD-2D JRPG boss sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CHARACTER: the elite ambush commander of the Zepharion empire, a tall broad-shouldered adult knight. Heavy full plate armor in near-black steel with dark crimson lacquered edges, layered pauldrons, a closed helmet with a narrow horizontal visor slit and a tall crimson horsehair crest running from front to back. A long tattered crimson war cape fastened at both shoulders, reaching the calves. Dark crimson tabard with a plain black diamond emblem, dull gold buckles, black gauntlets, armored boots. No shield. The face is never visible.
WEAPON: one two-handed greatsword, broad straight steel blade about as long as he is tall from foot to shoulder, black crossguard, crimson wrapped grip. Same design and same length in every cell.
PALETTE: #24242B, #7A1620, #B3202C, #A9B0BC, #9A7A3A.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward unseen opponents beyond the left edge. Never flip, never turn toward the right or toward the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height including the helmet crest about 80% of the cell, empty margin on every side. Nothing may touch or cross a cell border.
The greatsword must stay fully inside its own cell and its tip must never point lower than the feet.
Row 1, IDLE AND BREATHING (4 frames, seamless loop, feet never move):
  1. wide stance facing left, greatsword held in both hands at the waist, blade angled up toward the left, cape hanging
  2. same stance, shoulders rise slightly, cape edge lifts to the right
  3. top of the breath, crest and cape lifted a little more
  4. settling back toward frame 1
Row 2, WIND-UP AND SKILL CASTING (4 consecutive frames, cells 5 to 8):
  5. draws the sword back to the right side, left shoulder forward
  6. blade rises behind the shoulder, weight shifting to the back foot, cape swinging
  7. deepest wind-up, sword high above and behind the helmet, body coiled
  8. front foot steps left, sword starts to come over, cape trailing to the right
Row 3, HEAVY ULTIMATE ATTACK (4 consecutive frames continuing from cell 8, cells 9 to 12):
  9. overhead heavy cut halfway down, torso driving forward to the left
  10. impact: blade fully extended to the left at knee height, front knee bent deep, cape blown upward behind him
  11. follow-through, holding the low position, cape falling
  12. pulling the sword back up to the stance of cell 1
EFFECTS: none detached from the body. No slash trails, no shockwaves, no explosions, no flying debris, no loose sparks, no motion blur; the game draws those separately.
VIEW: top-down 35-degree isometric JRPG camera, body upright, chibi JRPG heroic proportions about 4 heads tall, imposing and heavy.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any green on the character.
```

Periksa khusus:

- Ujung pedang tetap di dalam sel, terutama di sel 7, 8, dan 10. Yang terpotong garis sel akan tampak patah di game.
- Tidak membawa perisai, supaya tidak tertukar dengan Kapten Garrison Zepharion dari Chapter 1.
- Jubahnya tidak lebih rendah dari telapak kaki.

### 2.3 Pyre-Warden Zepharion (`boss_ch2_sylvanveil_pyromancer`)

Komandan Pembakar Kabut, pemimpin operasi pembakaran Sylvanveil (`ch2_ev12`). Bekerja seperti tukang: tenang, teliti, dan tidak peduli apa yang dibakarnya.

Warna kunci: jubah arang `#3A3230`, pelat besi `#6B6A70`, merah bara `#8E2A1C`, api `#FF8A2A` dan `#FFD25A`, kuningan `#A8823C`.

**Simpan gambar mentah** → `assets/sprites/boss_ch2_sylvanveil_pyromancer_battle_sheet.jpeg`

**Hasil skrip, dibaca game** → `assets/sprites/boss_ch2_sylvanveil_pyromancer_battle_sheet.png` (512x384)

```text
16-bit and 32-bit HD-2D JRPG boss sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, battle sprite.
CHARACTER: the Pyre-Warden of the Zepharion empire, commander of the fog-burning operation, a lean adult man. Long heavy charcoal fireproof coat covered with overlapping scorched iron plates on the chest, shoulders and forearms, ember-red lining, high collar. A smooth iron breathing mask with two round amber glass lenses covers the whole face, under a deep charcoal hood with a burnt hem. On his back two upright brass alchemical fire tanks with round gauges, joined to the staff hand's gauntlet by one short ribbed leather hose that stays close to the body. Thick leather gloves, iron-shod boots, soot stains.
WEAPON: one iron fire staff, slightly taller than he is, topped by an open iron cage with red-hot rune engravings and a small compact flame burning inside the cage. Same design, same length and same flame size in every cell unless a frame says otherwise.
PALETTE: #3A3230, #6B6A70, #8E2A1C, #FF8A2A, #FFD25A, #A8823C.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward unseen opponents beyond the left edge. Never flip, never turn toward the right or toward the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure per cell, centered horizontally, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 78% of the cell, leaving room for the staff, empty margin on every side. Nothing may touch or cross a cell border.
The staff must stay fully inside its own cell and must never point lower than the feet. The flame always stays attached to the cage.
Row 1, IDLE AND BREATHING (4 frames, seamless loop, feet never move):
  1. calm upright stance facing left, staff held vertical in the front hand, other hand on the tank valve
  2. same stance, flame leans slightly, coat hem moves
  3. top of the breath, lenses catch the light, flame a little taller
  4. settling back toward frame 1
Row 2, WIND-UP AND SKILL CASTING (4 consecutive frames, cells 5 to 8):
  5. turns the valve, hose tightening, rune engravings on the staff brighten
  6. staff tilts back to the right, both hands on it, flame grows to twice its size but stays joined to the cage
  7. staff raised high over the back shoulder, body turned away, coat opening
  8. weight moves to the front foot, staff starts to swing toward the left, flame bent backward
Row 3, HEAVY ULTIMATE ATTACK (4 consecutive frames continuing from cell 8, cells 9 to 12):
  9. staff sweeps forward to the left, body leaning in
  10. ultimate release: staff thrust straight to the left, arms fully extended, cage white-hot, flame at its largest but still joined to the cage and fully inside the cell
  11. holding the thrust, flame shrinking, smoke-dark coat settling
  12. drawing the staff back upright to the stance of cell 1, flame small again
EFFECTS: none detached from the body. No slash trails, no shockwaves, no explosions, no flying debris, no loose sparks, no motion blur; the game draws those separately.
VIEW: top-down 35-degree isometric JRPG camera, body upright, chibi JRPG heroic proportions about 4 heads tall.
BACKGROUND: flat solid chroma green #00FF00 in every cell. No grid lines, no borders, no frame numbers, no text, no logo, no cast shadow, no ground, no scenery, no glow spilling onto the background. Do not use any green on the character.
```

Periksa khusus:

- Api selalu menempel di ujung tongkat. Percikan yang lepas bisa terbuang atau tampil sebagai serpihan.
- Tidak ada semburan api panjang ke kiri; efek tembakannya digambar game.
- Tabung api tetap dua buah di semua sel.

## 3. Memasang ke monsters.json

Ketiga boss sudah terpasang. Bila gambarnya dibuat ulang, cukup timpa file `.jpeg`-nya dan jalankan lagi `python tools/build_sprite_sheets.py`; datanya tidak perlu diubah.

### 3.1 Daftar file

| ID di `monsters.json` | Gambar mentah | `assets.battle_sheet` |
|---|---|---|
| `boss_aethelgard_construct` | `boss_aethelgard_construct_battle_sheet.jpeg` | `res://assets/sprites/boss_aethelgard_construct_battle_sheet.png` |
| `boss_ch2_misstown_commander` | `boss_ch2_misstown_commander_battle_sheet.jpeg` | `res://assets/sprites/boss_ch2_misstown_commander_battle_sheet.png` |
| `boss_ch2_sylvanveil_pyromancer` | `boss_ch2_sylvanveil_pyromancer_battle_sheet.jpeg` | `res://assets/sprites/boss_ch2_sylvanveil_pyromancer_battle_sheet.png` |

### 3.2 Bagian gambar

Contoh dari Construct:

```json
{
  "battle_sprite": {
    "hframes": 4,
    "vframes": 3,
    "proportion": [
      1.8,
      1.8
    ],
    "stance": [
      0,
      1,
      2,
      3
    ],
    "windup": [
      4,
      5,
      6,
      7
    ],
    "strike": [
      8,
      9,
      10
    ],
    "cast": [
      4,
      5,
      6,
      7,
      9
    ],
    "recover": 11,
    "stance_fps": 3,
    "drawn_direction": -1
  },
  "assets": {
    "battle_sheet": "res://assets/sprites/boss_aethelgard_construct_battle_sheet.png",
    "sprite_sheet": "res://assets/sprites/enemy_rock_golem_sheet.png"
  }
}
```

| Kunci | Arti |
|---|---|
| `hframes`, `vframes` | Susunan sheet, 4 x 3 |
| `proportion` | Pengali `[lebar, tinggi]` di arena. Opsional; hanya Construct yang memakainya |
| `stance` | Diam dan bernapas |
| `windup`, `strike`, `recover` | Ancang-ancang; mengayun, kena, gerak lanjutan; kembali bersiap |
| `cast` | Merapal sihir; frame terakhirnya ditahan saat sihirnya meledak. Opsional; Komandan tidak punya sihir |
| `drawn_direction` | `-1` karena digambar menghadap kiri; game yang mencerminkannya |

`sprite_sheet` adalah wujud boss di peta saat dialog. File-nya (`{id}_sheet.png`) disusun dari battle sheet oleh `python tools/build_placeholder_sprites.py`, jadi jalankan skrip itu juga setelah mengganti gambar boss.

### 3.3 Tempat tampil

| Boss | Pertarungan | Dialog |
|---|---|---|
| Construct | `enc_ch2_aethelgard_boss` | `ev_ch2_extra_04_aethelgard_reagent` |
| Komandan | `battle_ch2_misstown_gate` | `ch2_ev08_misstown_ambush` |
| Pyre-Warden | `battle_ch2_sylvanveil_rearguard` | `ch2_ev12b_sylvanveil_last_line` |
