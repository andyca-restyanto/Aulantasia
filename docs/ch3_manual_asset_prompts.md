# Prompt manual aset Chapter 3

Panduan membuat gambar Chapter 3 "Kebangkitan di Jantung Aulantasia" dengan tangan, lewat aplikasi gambar AI apa pun yang menerima gambar lampiran. Dipakai selama API key untuk `tools/nano_banana.py` belum ada. Ciri tiap karakter sama dengan `tools/nano_banana_ch3.json`, jadi hasil manual dan hasil skrip boleh dicampur. Bila ciri seorang karakter diubah, ubah di kedua berkas.

- [1. Yang perlu dibuat](#1-yang-perlu-dibuat)
- [2. Cara kerja](#2-cara-kerja)
- [3. Prompt empat arah lain](#3-prompt-empat-arah-lain)
- [4. Karakter lanjutan Chapter 2](#4-karakter-lanjutan-chapter-2)
- [5. Spesialis markas](#5-spesialis-markas)
- [6. Petarung baru](#6-petarung-baru)
- [7. Potret dialog](#7-potret-dialog)
- [8. Kuda](#8-kuda)
- [9. Kastil Aethel-Crown Level 1-5](#9-kastil-aethel-crown-level-1-5)
- [10. Area Central](#10-area-central)
- [11. Memasang ke Godot 4](#11-memasang-ke-godot-4)

## 1. Yang perlu dibuat

| Karakter | ID | Yang belum ada | Status |
|---|---|---|---|
| Talia | `char_ch2_talia` | Battle sheet | **Bisa terlewat:** hanya datang bila sub-story-nya di Chapter 2 selesai sebelum penyergapan Misstown |
| Thalion | `char_ch2_thalion` | Sudah lengkap | **Bisa terlewat:** hanya datang bila sub-story-nya di Chapter 2 selesai sebelum penyergapan Misstown |
| Bramwell | `char_ch2_bramwell` | Sudah lengkap | **Key Character**, bergabung lewat cerita |
| Elara | `char_ch2_elara` | Sudah lengkap | Bergabung lewat cerita |
| Lord Cassian Vance | `char_ch3_cassian` | 4 arah lain, 5 potret (arah depan sudah ada) | **Key Character**, bergabung lewat cerita |
| Garrick Stonehand | `char_ch3_stonehand` | 5 arah, 5 potret | Bergabung lewat cerita |
| Sera | `char_ch3_sera` | 5 arah, 5 potret | Bergabung otomatis |
| Toby | `char_ch3_toby` | 5 arah, 5 potret | Side-quest, tanpa batas waktu |
| Lady Evelyn | `char_ch3_evelyn` | 5 arah, 5 potret | **Bisa terlewat (1):** hilang sejak buku hitam Corvus dibacakan di Gildencross |
| Dorian | `char_ch3_dorian` | 5 arah, battle sheet, 5 potret | Bergabung otomatis |
| Archmage Vespera | `char_ch3_vespera` | 5 arah, battle sheet, 5 potret | Side-quest, tanpa batas waktu |
| Kaelen | `char_ch3_kaelen` | 5 arah, battle sheet, 5 potret | **Bisa terlewat (2):** hilang sejak Aethel-Crown direbut |
| Sister Helena | `char_ch3_helena` | 5 arah, battle sheet, 5 potret | **Bisa terlewat (3):** hilang sejak berangkat ke Northwatch |

Potret Raiden, Lyra, Mira, Yumi, dan Bramwell sudah lengkap. Prompt gambar ulangnya ada di bagian 7 bila dibutuhkan.

**Urutan yang disarankan:** Cassian dan Stonehand (paling sering tampil), Dorian dan battle sheet Talia, Sera, lalu Toby, Vespera, Evelyn, Kaelen, dan Helena. Konsep kuda, kastil, dan area paling akhir, karena game tidak memuatnya langsung.

## 2. Cara kerja

1. Buka percakapan baru untuk tiap karakter. Lampirkan gambar yang disebut di baris **Lampirkan**, lalu salin seluruh blok promptnya.
2. Pilih rasio 4:3 untuk sheet, 1:1 untuk potret, dan 16:9 untuk kastil dan area. Sheet minimal 1024x768.
3. Buat **arah depan** lebih dulu dan periksa. Gambar itu menjadi acuan semua arah lain dan battle sheet.
4. Buat empat arah lain dengan prompt di bagian 3.
5. Simpan dengan nama yang tertulis di baris **Simpan ke**, lalu ikuti bagian 11.

**Periksa tiap sheet sebelum lanjut:**

- [ ] Tepat 4 kolom x 3 baris, satu tokoh utuh per sel, tidak ada yang melewati batas sel.
- [ ] Latar hijau rata #00FF00, tanpa bayangan, garis kisi, teks, atau angka.
- [ ] Tinggi tokoh dan letak telapak kaki sama di 12 sel.
- [ ] Mata jelas dan sama besar, jari lengkap, badan tidak melebar (lebar tokoh paling banyak setengah tingginya).
- [ ] Di baris jalan dan lari, kaki yang menapak bergantian.
- [ ] Baju, rambut, dan benda yang dibawa sama di semua sel.

**Kalimat perbaikan**, dikirim di percakapan yang sama:

| Masalah | Kirim ini |
|---|---|
| Latar tidak rata | `Same image, but replace the background with perfectly flat solid #00FF00 in every cell. Change nothing else.` |
| Kaki selalu sama | `Same sheet, but in rows 2 and 3 the planted foot must alternate: cells 1 and 3 show opposite feet forward.` |
| Jumlah sel salah | `Redraw as exactly 4 columns x 3 rows, 12 equal square cells, one full figure per cell, same character.` |
| Wajah atau baju berubah | `Restore the face, hair and outfit exactly as in the attached reference sheet. Keep the poses.` |
| Tokoh terpotong | `Same sheet, but shrink every figure equally so it fills 85% of the cell height with empty margin on all sides.` |

## 3. Prompt empat arah lain

Berlaku untuk semua karakter, karena cirinya diambil dari lampiran. Arah kanan tidak perlu dibuat; game mencerminkan arah kiri.

**Lampirkan:** `{id}_overworld_sheet.jpeg` (arah depan) milik karakter itu.

### Serong depan kiri

**Simpan ke:** `assets/sprites/ch3/{id}_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter front view turned 45 degrees to the LEFT: face and chest are visible, pointing to the lower-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Samping kiri

**Simpan ke:** `assets/sprites/ch3/{id}_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: exact side profile facing LEFT: only one side of the face is visible.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Serong belakang kiri

**Simpan ke:** `assets/sprites/ch3/{id}_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter back view turned 45 degrees to the LEFT: mostly the back, with a sliver of the cheek on the left side, pointing to the upper-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Belakang

**Simpan ke:** `assets/sprites/ch3/{id}_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: straight back view: the face is not visible at all.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

## 4. Karakter lanjutan Chapter 2

Penampilannya sengaja tidak diganti, supaya pemain langsung mengenali mereka di markas. Yang benar-benar belum ada hanya battle sheet Talia.

> Prompt gambar ulang di bawah bersifat opsional. Gambar di `assets/sprites/ch3/` didahulukan dan dipakai di semua chapter, jadi hasilnya juga mengubah tampilan mereka di Chapter 2. Bila arah depan digambar ulang, keempat arah lain harus ikut dibuat ulang.

### Talia (`char_ch2_talia`)

- **Peran di markas:** Pedagang dan juru taksir, Trading Post
- **Pembeda visual:** Baret marun, pensil di telinga, buku kas di dada
- **Status:** **Bisa terlewat:** hanya datang bila sub-story-nya di Chapter 2 selesai sebelum penyergapan Misstown

**Battle sheet**

**Lampirkan, urutannya penting:** (1) `assets/sprites/char_ch2_talia_overworld_sheet.jpeg`, (2) `assets/sprites/char_ch2_bramwell_battle_sheet.jpeg`. **Simpan ke:** `assets/sprites/ch3/char_ch2_talia_battle_sheet.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
The FIRST attached sheet is the character: keep the same face, hair, outfit, colors, proportions and pixel size. The SECOND attached sheet shows ONLY the battle layout, camera angle and figure height; nothing of the man in it or of his flask remains.
CHARACTER: a 22-year-old human merchant girl, petite and lively, shoulder-length wavy honey-blond hair, bright hazel eyes, a pencil tucked behind one ear. Wearing a soft maroon beret, a cream blouse with puffed sleeves, a fitted maroon waistcoat with small brass buttons, a mustard-brown calf-length skirt, brown lace-up ankle boots, a coin pouch at the belt.
Ignore any item carried in the hands in the first sheet.
WEAPON: a small slim throwing knife with a plain steel blade and a maroon-wrapped handle, about as long as her hand; the ledger hangs closed at her belt. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #CFA35A, #7A2E3A, #F0E6D2, #9A7A3E, #4A3550.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop. Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames:
1. light ready stance facing left, knife held up between two fingers in the front hand, other hand on her hip
2. same stance, body sinks slightly on the inhale
3. same stance, lowest point of the breath
4. same stance, rising back toward frame 1
5. draws the knife back beside her ear
6. leans back, front arm pointing left as if measuring the distance
7. deepest wind-up, weight on the back foot
8. steps forward, throwing arm starts coming over
9. throwing arm whips forward to the left, knife still in hand
10. arm fully extended to the left, hand OPEN and EMPTY, the knife is already gone and NOT drawn anywhere
11. follow-through, body leaning forward, throwing hand still empty
12. a fresh knife already in hand, returning to stance
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural body proportions, natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

**Arah depan, gambar ulang (opsional)**

**Lampirkan:** `assets/sprites/char_ch2_talia_overworld_sheet.jpeg`. **Simpan ke:** `assets/sprites/ch3/char_ch2_talia_overworld_sheet.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
Redraw the SAME character as in the attached sheet with the same face, hair, outfit, colors, pixel size and 4 x 3 layout, pose by pose. Only clean up the drawing: natural proportions, clear eyes, consistent lighting.
CHARACTER: a 22-year-old human merchant girl, petite and lively, shoulder-length wavy honey-blond hair, bright hazel eyes, a pencil tucked behind one ear. Wearing a soft maroon beret, a cream blouse with puffed sleeves, a fitted maroon waistcoat with small brass buttons, a mustard-brown calf-length skirt, brown lace-up ankle boots, a coin pouch at the belt.
HANDS: a thick closed ledger book with a dark plum cover, held flat against her chest with one arm in every cell; the other arm is empty and swings naturally. NO weapon anywhere.
PALETTE: #CFA35A, #7A2E3A, #F0E6D2, #9A7A3E, #4A3550.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; the feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose. Free arms swing opposite to the legs.
Row 3, RUN (4 frames, seamless loop): 1 left foot driving forward with a long stride, 2 passing pose, 3 right foot driving forward with a long stride, 4 passing pose. The torso leans forward while the chest keeps facing the same direction.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural body proportions, natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Thalion (`char_ch2_thalion`)

- **Peran di markas:** Pelatih pemanah, Balkon Panahan
- **Pembeda visual:** Jubah hijau redup, tabung panah di punggung
- **Status:** **Bisa terlewat:** hanya datang bila sub-story-nya di Chapter 2 selesai sebelum penyergapan Misstown

**Arah depan, gambar ulang (opsional)**

**Lampirkan:** `assets/sprites/char_ch2_thalion_overworld_sheet.jpeg`. **Simpan ke:** `assets/sprites/ch3/char_ch2_thalion_overworld_sheet.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
Redraw the SAME character as in the attached sheet with the same face, hair, outfit, colors, pixel size and 4 x 3 layout, pose by pose. Only clean up the drawing: natural proportions, clear eyes, consistent lighting.
CHARACTER: an elf archer who looks in his mid-twenties, tall and lean, long pointed elf ears, straight ash-blond hair tied low behind the neck with loose strands framing the face, narrow grey-violet eyes, sharp calm features. Wearing a muted forest-green hooded cloak reaching the calves with the hood DOWN on the shoulders, a dark brown leather jerkin over a grey-beige tunic, brown leather bracers on both forearms, dark grey trousers, soft tall brown boots, a brown quiver worn centered on the back.
HANDS: completely empty and relaxed. NO bow and NO visible arrows; only the closed quiver on the back.
PALETTE: #C9B98C, #465A40, #5A3F2A, #B5AA94, #45464C.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; the feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose. Free arms swing opposite to the legs.
Row 3, RUN (4 frames, seamless loop): 1 left foot driving forward with a long stride, 2 passing pose, 3 right foot driving forward with a long stride, 4 passing pose. The torso leans forward while the chest keeps facing the same direction.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural body proportions, natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

**Battle sheet, gambar ulang**

**Lampirkan:** `assets/sprites/char_ch2_thalion_battle_sheet.jpeg`. **Simpan ke:** `assets/sprites/ch3/char_ch2_thalion_battle_sheet.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
Redraw the SAME character as in the attached battle sheet with the same face, hair, outfit, weapon, colors, pixel size and 4 x 3 layout, pose by pose. Only clean up the drawing: natural proportions, clear eyes, consistent lighting.
CHARACTER: an elf archer who looks in his mid-twenties, tall and lean, long pointed elf ears, straight ash-blond hair tied low behind the neck with loose strands framing the face, narrow grey-violet eyes, sharp calm features. Wearing a muted forest-green hooded cloak reaching the calves with the hood DOWN on the shoulders, a dark brown leather jerkin over a grey-beige tunic, brown leather bracers on both forearms, dark grey trousers, soft tall brown boots, a brown quiver worn centered on the back.
WEAPON: an arcane longbow of pale runewood with faint silver-blue runes along the limbs; the bow is no taller than three quarters of his body height.
PALETTE: #C9B98C, #465A40, #5A3F2A, #B5AA94, #45464C.
DIRECTION: every one of the 12 cells faces LEFT. Never flip.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural body proportions, natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Bramwell (`char_ch2_bramwell`)

- **Peran di markas:** Alkemis, Alchemy Lab
- **Pembeda visual:** Mantel oker berujung gosong, botol kecil di selempang, kacamata bundar
- **Status:** **Key Character**, bergabung lewat cerita

**Arah depan, gambar ulang (opsional)**

**Lampirkan:** `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg`. **Simpan ke:** `assets/sprites/ch3/char_ch2_bramwell_overworld_sheet.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
Redraw the SAME character as in the attached sheet with the same face, hair, outfit, colors, pixel size and 4 x 3 layout, pose by pose. Only clean up the drawing: natural proportions, clear eyes, consistent lighting.
CHARACTER: a 41-year-old human alchemist, thin and slightly stooped, messy curly reddish-brown hair sticking out at the sides, light stubble, round wire-rimmed glasses, curious amber-brown eyes, faint soot smudges on the cheeks. Wearing a knee-length ochre coat with singed hems and rolled cuffs, a cream shirt with a loose dark-brown neck ribbon, a brown leather bandolier of small corked vials across the chest, dark brown trousers, scuffed ankle boots, thick brown work gloves.
HANDS: completely empty and relaxed. NO weapon anywhere: not in hand, not on the belt, not on the back.
PALETTE: #8A4F30, #C08A3A, #EFE6CF, #6A4527, #D8C24A.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; the feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose. Free arms swing opposite to the legs.
Row 3, RUN (4 frames, seamless loop): 1 left foot driving forward with a long stride, 2 passing pose, 3 right foot driving forward with a long stride, 4 passing pose. The torso leans forward while the chest keeps facing the same direction.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural body proportions, natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

**Battle sheet, gambar ulang**

**Lampirkan:** `assets/sprites/char_ch2_bramwell_battle_sheet.jpeg`. **Simpan ke:** `assets/sprites/ch3/char_ch2_bramwell_battle_sheet.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
Redraw the SAME character as in the attached battle sheet with the same face, hair, outfit, weapon, colors, pixel size and 4 x 3 layout, pose by pose. Only clean up the drawing: natural proportions, clear eyes, consistent lighting.
CHARACTER: a 41-year-old human alchemist, thin and slightly stooped, messy curly reddish-brown hair sticking out at the sides, light stubble, round wire-rimmed glasses, curious amber-brown eyes, faint soot smudges on the cheeks. Wearing a knee-length ochre coat with singed hems and rolled cuffs, a cream shirt with a loose dark-brown neck ribbon, a brown leather bandolier of small corked vials across the chest, dark brown trousers, scuffed ankle boots, thick brown work gloves.
WEAPON: one round glass alchemy flask filled with amber-yellow liquid, about the size of his fist, cork sealed.
PALETTE: #8A4F30, #C08A3A, #EFE6CF, #6A4527, #D8C24A.
DIRECTION: every one of the 12 cells faces LEFT. Never flip.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural body proportions, natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Elara (`char_ch2_elara`)

- **Peran di markas:** Penjaga kabut, Mist Observatory
- **Pembeda visual:** Gaun putih biru langit, mahkota tipis berpermata biru
- **Status:** Bergabung lewat cerita

**Arah depan, gambar ulang (opsional)**

**Lampirkan:** `assets/sprites/char_ch2_elara_overworld_sheet.jpeg`. **Simpan ke:** `assets/sprites/ch3/char_ch2_elara_overworld_sheet.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
Redraw the SAME character as in the attached sheet with the same face, hair, outfit, colors, pixel size and 4 x 3 layout, pose by pose. Only clean up the drawing: natural proportions, clear eyes, consistent lighting.
CHARACTER: an elf mist mage who looks in her early twenties, slender and graceful, long pointed elf ears, very long straight silver-white hair reaching the waist with a soft pale-blue tint at the tips, calm ice-blue eyes, fair skin. Wearing a flowing ankle-length white gown with sky-blue panels down the front and wide sky-blue sleeve cuffs, a thin silver circlet with one small pale-blue gem at the center of the forehead, a narrow silver belt, soft white shoes.
HANDS: completely empty and relaxed. NO weapon anywhere: not in hand, not on the belt, not on the back.
PALETTE: #E4EAF2, #F2F4F8, #8EBFE6, #B8C2CE, #A9DDF5.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; the feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose. Free arms swing opposite to the legs.
Row 3, RUN (4 frames, seamless loop): 1 left foot driving forward with a long stride, 2 passing pose, 3 right foot driving forward with a long stride, 4 passing pose. The torso leans forward while the chest keeps facing the same direction.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural body proportions, natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

**Battle sheet, gambar ulang**

**Lampirkan:** `assets/sprites/char_ch2_elara_battle_sheet.jpeg`. **Simpan ke:** `assets/sprites/ch3/char_ch2_elara_battle_sheet.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
Redraw the SAME character as in the attached battle sheet with the same face, hair, outfit, weapon, colors, pixel size and 4 x 3 layout, pose by pose. Only clean up the drawing: natural proportions, clear eyes, consistent lighting.
CHARACTER: an elf mist mage who looks in her early twenties, slender and graceful, long pointed elf ears, very long straight silver-white hair reaching the waist with a soft pale-blue tint at the tips, calm ice-blue eyes, fair skin. Wearing a flowing ankle-length white gown with sky-blue panels down the front and wide sky-blue sleeve cuffs, a thin silver circlet with one small pale-blue gem at the center of the forehead, a narrow silver belt, soft white shoes.
WEAPON: a tall slender mist staff of pale willow wood whose top curls around one pale-blue crystal; the staff is no taller than she is.
PALETTE: #E4EAF2, #F2F4F8, #8EBFE6, #B8C2CE, #A9DDF5.
DIRECTION: every one of the 12 cells faces LEFT. Never flip.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural body proportions, natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

## 5. Spesialis markas

Mereka tidak ikut bertarung, jadi tidak butuh battle sheet. Setelah arah depan jadi, lanjut ke bagian 3.

### Lord Cassian Vance (`char_ch3_cassian`)

- **Peran di markas:** Ahli strategi, Komandan Dewan Perang, Meja Peta Taktis
- **Pembeda visual:** Mantel bangsawan biru tua bersulam emas, gulungan peta taktis, tatapan tajam
- **Status:** **Key Character**, bergabung lewat cerita

**Arah depan**

Sudah ada dan layak dipakai, jadi bisa langsung ke bagian 3. Prompt ini hanya untuk menggantinya.

**Lampirkan:** `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg` (acuan gaya dan pose saja). **Simpan ke:** `assets/sprites/ch3/char_ch3_cassian_overworld_sheet.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, body proportions, figure height, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, glasses or clothes in the attached sheet remains.
CHARACTER: a 38-year-old nobleman and master strategist, tall, slim and upright, neat swept-back black hair with a grey streak at each temple, short trimmed goatee, sharp wise grey eyes, calm commanding look. Wearing a long midnight-navy nobleman's coat with a high stand collar and antique-gold embroidery along the edges and cuffs, a silver-grey waistcoat, a white cravat, a short half-cape on his left shoulder, slim charcoal trousers, polished black knee boots.
HANDS: a rolled parchment map held at his side in his left hand in every cell; the right hand is empty. No weapon.
PALETTE: #1F2A4A navy, #B8964A antique gold, #A9AFBA silver grey, #2A2A30 charcoal, #E9DFC6 parchment.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; the feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose. Free arms swing opposite to the legs.
Row 3, RUN (4 frames, seamless loop): 1 left foot driving forward with a long stride, 2 passing pose, 3 right foot driving forward with a long stride, 4 passing pose. The torso leans forward while the chest keeps facing the same direction.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural body proportions, natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Garrick Stonehand (`char_ch3_stonehand`)

- **Peran di markas:** Empu senjata, kepala bengkel tempa, Bengkel Tempa Utama
- **Pembeda visual:** Celemek kulit tempa, palu besi berat, bekas jelaga
- **Status:** Bergabung lewat cerita

**Arah depan**

**Lampirkan:** `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg` (acuan gaya dan pose saja). **Simpan ke:** `assets/sprites/ch3/char_ch3_stonehand_overworld_sheet.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, body proportions, figure height, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, glasses or clothes in the attached sheet remains.
CHARACTER: a 57-year-old master weaponsmith, stocky and very muscular with a broad chest and thick forearms, bald on top with a full iron-grey beard tied once at the end, heavy brows, warm brown eyes, soot smudges on his cheeks and arms. Wearing a thick scorched dark-brown leather forge apron over a sleeveless rust-red shirt, wide leather wrist guards, a tool belt with tongs, coarse grey trousers, heavy steel-capped boots.
HANDS: a short-handled heavy iron forging hammer held at his side in his right hand in every cell, its head above knee height; the left hand is empty.
PALETTE: #5A3A26 leather, #8A3B2A rust red, #7C7F86 iron grey, #3A3A40 soot, #D9A27A skin.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; the feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose. Free arms swing opposite to the legs.
Row 3, RUN (4 frames, seamless loop): 1 left foot driving forward with a long stride, 2 passing pose, 3 right foot driving forward with a long stride, 4 passing pose. The torso leans forward while the chest keeps facing the same direction.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural body proportions, natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Sera (`char_ch3_sera`)

- **Peran di markas:** Kurir cepat dan kurator peta, Pos Kurir
- **Pembeda visual:** Jaket perjalanan biru, tas kurir dengan dua gulungan peta
- **Status:** Bergabung otomatis

**Arah depan**

**Lampirkan:** `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg` (acuan gaya dan pose saja). **Simpan ke:** `assets/sprites/ch3/char_ch3_sera_overworld_sheet.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, body proportions, figure height, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, glasses or clothes in the attached sheet remains.
CHARACTER: a 23-year-old young woman, an express courier and map keeper, lean and athletic, sun-tanned, a youthful, clearly feminine face with smooth skin, a soft jawline and no wrinkles, auburn hair in a practical high ponytail with a few loose strands, bright alert amber eyes, confident quick look. Wearing a short sky-blue travel jacket with rolled sleeves over a cream shirt, a light tan scarf, fitted brown trousers with knee patches, light laced running boots, a large leather courier satchel worn across the body with two map scrolls sticking out of it.
HANDS: both hands empty and swinging freely; the satchel stays on her left hip. No weapon.
PALETTE: #9A4F2C auburn, #5C86A8 sky blue, #EFE3C8 cream, #B89468 tan, #5B4030 brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; the feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose. Free arms swing opposite to the legs.
Row 3, RUN (4 frames, seamless loop): 1 left foot driving forward with a long stride, 2 passing pose, 3 right foot driving forward with a long stride, 4 passing pose. The torso leans forward while the chest keeps facing the same direction.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural body proportions, natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Toby (`char_ch3_toby`)

- **Peran di markas:** Pengrajin perahu dan mekanik jembatan, Bengkel Dermaga dan Rekayasa
- **Pembeda visual:** Celemek kanvas, kacamata kerja, meteran gulung
- **Status:** Side-quest, tanpa batas waktu

**Arah depan**

**Lampirkan:** `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg` (acuan gaya dan pose saja). **Simpan ke:** `assets/sprites/ch3/char_ch3_toby_overworld_sheet.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, body proportions, figure height, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, glasses or clothes in the attached sheet remains.
CHARACTER: a cheerful 13-year-old apprentice boat builder and bridge mechanic, small and wiry with a boyish face, messy sandy-blond hair held by a pair of brass work goggles pushed up on the forehead, big friendly hazel eyes, a smear of wood dust on one cheek. Wearing a worn canvas carpenter apron with a folding ruler and pencils in the front pocket over a striped blue-and-cream shirt with rolled sleeves, a tool belt with a small mallet, patched brown knee-length trousers, thick socks, sturdy little boots.
HANDS: a rolled measuring tape in his right hand in every cell; the left hand is empty. No weapon.
PALETTE: #C9A060 sandy blond, #B59A70 canvas, #4F6F94 blue, #EDE2C8 cream, #B08A45 brass.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; the feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose. Free arms swing opposite to the legs.
Row 3, RUN (4 frames, seamless loop): 1 left foot driving forward with a long stride, 2 passing pose, 3 right foot driving forward with a long stride, 4 passing pose. The torso leans forward while the chest keeps facing the same direction.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural body proportions, natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Lady Evelyn (`char_ch3_evelyn`)

- **Peran di markas:** Bangsawan pembelot, kepala perbendaharaan, Ruang Perbendaharaan
- **Pembeda visual:** Gaun burgundy dan emas, buku kas, kunci brankas
- **Status:** **Bisa terlewat (1):** hilang sejak buku hitam Corvus dibacakan di Gildencross

**Arah depan**

**Lampirkan:** `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg` (acuan gaya dan pose saja). **Simpan ke:** `assets/sprites/ch3/char_ch3_evelyn_overworld_sheet.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, body proportions, figure height, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, glasses or clothes in the attached sheet remains.
CHARACTER: an elegant 64-year-old noblewoman, slender with very upright posture, silver-white hair in a neat high chignon with a gold comb, fine wrinkles, shrewd watchful dark-brown eyes, a faint knowing smile. Wearing a long burgundy court gown with a high collar and antique-gold brocade panels, narrow sleeves with gold cuffs, a short burgundy shoulder cape with gold trim, a ring of vault keys on a gold chain at the waist.
HANDS: a closed dark account book with gold corners held against her chest with her left arm in every cell; the right hand is empty. No weapon.
PALETTE: #6E1F33 burgundy, #B8964A antique gold, #E4E2E0 silver white, #3A2028 dark plum, #F0DCC8 skin.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; the feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose. Free arms swing opposite to the legs.
Row 3, RUN (4 frames, seamless loop): 1 left foot driving forward with a long stride, 2 passing pose, 3 right foot driving forward with a long stride, 4 passing pose. The torso leans forward while the chest keeps facing the same direction.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural body proportions, natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

## 6. Petarung baru

Mereka juga punya ruangan di markas. Di peta mereka tidak membawa senjata; senjatanya hanya ada di battle sheet.

### Dorian (`char_ch3_dorian`)

- **Peran di markas:** Pengawal kavaleri, kepala logistik, Gudang Logistik dan Dapur Umum
- **Pembeda visual:** Zirah kavaleri menengah, tabard kuning mustar berlambang matahari
- **Status:** Bergabung otomatis

**Arah depan**

**Lampirkan:** `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg` (acuan gaya dan pose saja). **Simpan ke:** `assets/sprites/ch3/char_ch3_dorian_overworld_sheet.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, body proportions, figure height, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, glasses or clothes in the attached sheet remains.
CHARACTER: a 34-year-old cavalry guard captain, tall and broad-shouldered with a firm upright stance, short wheat-brown hair, light stubble, steady blue-grey eyes, a thin old scar across the chin. Wearing medium cavalry armour: a plain steel breastplate with a small sun emblem, one steel pauldron on the left shoulder, a mustard-yellow tabard with a wheat-coloured hem, brown leather sleeves and gloves, tan riding trousers, tall brown riding boots with steel knee guards.
HANDS: both hands empty. No weapon and no shield.
PALETTE: #A8843C mustard, #9AA3AE steel, #6B4A30 leather, #C2AA7C tan, #8A6A42 wheat brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; the feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose. Free arms swing opposite to the legs.
Row 3, RUN (4 frames, seamless loop): 1 left foot driving forward with a long stride, 2 passing pose, 3 right foot driving forward with a long stride, 4 passing pose. The torso leans forward while the chest keeps facing the same direction.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural body proportions, natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

**Battle sheet**

**Lampirkan, urutannya penting:** (1) `assets/sprites/ch3/char_ch3_dorian_overworld_sheet.jpeg`, (2) `assets/sprites/char_ch2_bramwell_battle_sheet.jpeg`. **Simpan ke:** `assets/sprites/ch3/char_ch3_dorian_battle_sheet.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
The FIRST attached sheet is the character: keep the same face, hair, outfit, colors, proportions and pixel size. The SECOND attached sheet shows ONLY the battle layout, camera angle and figure height; nothing of the man in it or of his flask remains.
CHARACTER: a 34-year-old cavalry guard captain, tall and broad-shouldered with a firm upright stance, short wheat-brown hair, light stubble, steady blue-grey eyes, a thin old scar across the chin. Wearing medium cavalry armour: a plain steel breastplate with a small sun emblem, one steel pauldron on the left shoulder, a mustard-yellow tabard with a wheat-coloured hem, brown leather sleeves and gloves, tan riding trousers, tall brown riding boots with steel knee guards.
Ignore any item carried in the hands in the first sheet.
WEAPON: a straight one-handed cavalry sword in the front hand and a small round steel shield with a sun emblem on the rear arm. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #A8843C mustard, #9AA3AE steel, #6B4A30 leather, #C2AA7C tan, #8A6A42 wheat brown.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop. Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames:
1. braced stance facing left, sword raised at chest height, shield close to the body
2. same stance, body sinks slightly on the inhale
3. same stance, lowest point of the breath
4. same stance, rising back toward frame 1
5. shield comes forward, sword pulls back to the hip
6. torso twists away from the enemy, sword drawn back
7. deepest coil behind the shield, weight on the back leg
8. front foot pushes off, hips begin to turn
9. broad slash across to the left
10. full extension to the left, sword at the end of its cut
11. follow-through, sword low in front but above the feet, shield guarding
12. pulling the sword back to the braced stance
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural body proportions, natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Archmage Vespera (`char_ch3_vespera`)

- **Peran di markas:** Peneliti Rune kuno, Sanctuary Rune
- **Pembeda visual:** Jubah ungu bersulam Rune perak, botol kristal di selempang
- **Status:** Side-quest, tanpa batas waktu

**Arah depan**

**Lampirkan:** `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg` (acuan gaya dan pose saja). **Simpan ke:** `assets/sprites/ch3/char_ch3_vespera_overworld_sheet.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, body proportions, figure height, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, glasses or clothes in the attached sheet remains.
CHARACTER: a 61-year-old archmage and scholar of ancient runes, tall and dignified, long straight steel-grey hair falling behind the shoulders with a dark violet streak, thin round gold spectacles, calm piercing violet eyes, refined aged face. Wearing a long deep-violet scholar robe with indigo lining, silver rune embroidery along the hem and wide sleeves, a high collar, a broad silver sash with small crystal vials, soft dark boots.
HANDS: both hands empty, sleeves hanging naturally. No staff.
PALETTE: #4B3472 deep violet, #2B2F5C indigo, #B9BDC9 silver, #7FB2D9 crystal blue, #8C8F99 steel grey.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; the feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose. Free arms swing opposite to the legs.
Row 3, RUN (4 frames, seamless loop): 1 left foot driving forward with a long stride, 2 passing pose, 3 right foot driving forward with a long stride, 4 passing pose. The torso leans forward while the chest keeps facing the same direction.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural body proportions, natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

**Battle sheet**

**Lampirkan, urutannya penting:** (1) `assets/sprites/ch3/char_ch3_vespera_overworld_sheet.jpeg`, (2) `assets/sprites/char_ch2_bramwell_battle_sheet.jpeg`. **Simpan ke:** `assets/sprites/ch3/char_ch3_vespera_battle_sheet.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
The FIRST attached sheet is the character: keep the same face, hair, outfit, colors, proportions and pixel size. The SECOND attached sheet shows ONLY the battle layout, camera angle and figure height; nothing of the man in it or of his flask remains.
CHARACTER: a 61-year-old archmage and scholar of ancient runes, tall and dignified, long straight steel-grey hair falling behind the shoulders with a dark violet streak, thin round gold spectacles, calm piercing violet eyes, refined aged face. Wearing a long deep-violet scholar robe with indigo lining, silver rune embroidery along the hem and wide sleeves, a high collar, a broad silver sash with small crystal vials, soft dark boots.
Ignore any item carried in the hands in the first sheet.
WEAPON: a slender dark-wood staff topped with one pale-blue crystal lens inside a silver ring; the staff is no taller than she is. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #4B3472 deep violet, #2B2F5C indigo, #B9BDC9 silver, #7FB2D9 crystal blue, #8C8F99 steel grey.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop. Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames:
1. upright casting stance facing left, staff held vertical in front, free hand open toward the left
2. same stance, body sinks slightly on the inhale
3. same stance, lowest point of the breath
4. same stance, rising back toward frame 1
5. free hand draws back toward the crystal
6. staff tilts back over the shoulder, body turning away
7. staff raised, both hands on it, sleeves falling open
8. weight moves to the front foot, staff starts to swing down
9. staff sweeps forward to the left
10. staff pointed straight to the left, arm fully extended; the crystal is brighter but NOTHING leaves it
11. holding the point, sleeves settling
12. drawing the staff back upright to the casting stance
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural body proportions, natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Kaelen (`char_ch3_kaelen`)

- **Peran di markas:** Pemanah bayangan, mantan pengawal Konsil, Lapangan Panah
- **Pembeda visual:** Mantel gelap bertudung, pelindung lengan pemanah, tabung panah
- **Status:** **Bisa terlewat (2):** hilang sejak Aethel-Crown direbut

**Arah depan**

**Lampirkan:** `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg` (acuan gaya dan pose saja). **Simpan ke:** `assets/sprites/ch3/char_ch3_kaelen_overworld_sheet.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, body proportions, figure height, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, glasses or clothes in the attached sheet remains.
CHARACTER: a 27-year-old shadow archer and former council guard, lean and agile, chin-length dark ash-brown hair partly covering one brow, narrow cool teal eyes, a serious guarded face that is fully visible. Wearing a dark charcoal hooded tactical coat with the hood down, muted wine-red lining, a fitted black leather chest guard, an archer bracer on the left forearm, dark grey trousers, soft black boots, a quiver of arrows on the back.
HANDS: both hands empty; only the quiver is on the back, no bow.
PALETTE: #2E3138 charcoal, #6A2B36 wine red, #1E1E22 black leather, #6F5A4A ash brown, #8FA3A8 steel teal.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; the feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose. Free arms swing opposite to the legs.
Row 3, RUN (4 frames, seamless loop): 1 left foot driving forward with a long stride, 2 passing pose, 3 right foot driving forward with a long stride, 4 passing pose. The torso leans forward while the chest keeps facing the same direction.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural body proportions, natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

**Battle sheet**

**Lampirkan, urutannya penting:** (1) `assets/sprites/ch3/char_ch3_kaelen_overworld_sheet.jpeg`, (2) `assets/sprites/char_ch2_bramwell_battle_sheet.jpeg`. **Simpan ke:** `assets/sprites/ch3/char_ch3_kaelen_battle_sheet.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
The FIRST attached sheet is the character: keep the same face, hair, outfit, colors, proportions and pixel size. The SECOND attached sheet shows ONLY the battle layout, camera angle and figure height; nothing of the man in it or of his flask remains.
CHARACTER: a 27-year-old shadow archer and former council guard, lean and agile, chin-length dark ash-brown hair partly covering one brow, narrow cool teal eyes, a serious guarded face that is fully visible. Wearing a dark charcoal hooded tactical coat with the hood down, muted wine-red lining, a fitted black leather chest guard, an archer bracer on the left forearm, dark grey trousers, soft black boots, a quiver of arrows on the back.
Ignore any item carried in the hands in the first sheet.
WEAPON: a dark recurve bow with plain steel tips; the bow is no taller than three quarters of his body height. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #2E3138 charcoal, #6A2B36 wine red, #1E1E22 black leather, #6F5A4A ash brown, #8FA3A8 steel teal.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop. Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames:
1. low side-on archer stance facing left, bow lowered diagonally in the front hand, rear hand near the quiver
2. same stance, body sinks slightly on the inhale
3. same stance, lowest point of the breath
4. same stance, rising back toward frame 1
5. pulls an arrow from the quiver
6. arrow nocked, bow rising toward the left
7. bow raised to the left, string half drawn
8. full draw, string at the cheek, aiming left
9. string just released, fingers open, arrow still touching the bow
10. bow arm straight to the left, string slack, the arrow is already gone and NOT drawn anywhere
11. follow-through, rear hand drifting behind the ear
12. lowering the bow back to the stance
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural body proportions, natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

### Sister Helena (`char_ch3_helena`)

- **Peran di markas:** Pendeta pelindung pengungsi, Kapel Pemulihan
- **Pembeda visual:** Jubah krem berlambang matahari, lentera pemulihan
- **Status:** **Bisa terlewat (3):** hilang sejak berangkat ke Northwatch

**Arah depan**

**Lampirkan:** `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg` (acuan gaya dan pose saja). **Simpan ke:** `assets/sprites/ch3/char_ch3_helena_overworld_sheet.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, body proportions, figure height, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, glasses or clothes in the attached sheet remains.
CHARACTER: a 31-year-old priestess who protects refugees, average build, gentle oval face, soft honey-brown hair mostly under a short cream veil, kind calm brown eyes, a serene smile. Wearing a long cream-white healer habit with a pale-gold sun emblem on the chest, a soft sage-grey mantle over the shoulders, a simple rope belt with a small bandage pouch, wrapped forearms, sturdy brown travel boots.
HANDS: a small brass healing lantern with a soft amber flame held at her side in her right hand in every cell, with no glow around it; the left hand is empty. No weapon.
PALETTE: #F1E9D8 cream, #C9A95A pale gold, #8B9488 sage grey, #A87B4C honey brown, #6B4A30 leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; the feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose. Free arms swing opposite to the legs.
Row 3, RUN (4 frames, seamless loop): 1 left foot driving forward with a long stride, 2 passing pose, 3 right foot driving forward with a long stride, 4 passing pose. The torso leans forward while the chest keeps facing the same direction.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural body proportions, natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

**Battle sheet**

**Lampirkan, urutannya penting:** (1) `assets/sprites/ch3/char_ch3_helena_overworld_sheet.jpeg`, (2) `assets/sprites/char_ch2_bramwell_battle_sheet.jpeg`. **Simpan ke:** `assets/sprites/ch3/char_ch3_helena_battle_sheet.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, character sprite sheet, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
The FIRST attached sheet is the character: keep the same face, hair, outfit, colors, proportions and pixel size. The SECOND attached sheet shows ONLY the battle layout, camera angle and figure height; nothing of the man in it or of his flask remains.
CHARACTER: a 31-year-old priestess who protects refugees, average build, gentle oval face, soft honey-brown hair mostly under a short cream veil, kind calm brown eyes, a serene smile. Wearing a long cream-white healer habit with a pale-gold sun emblem on the chest, a soft sage-grey mantle over the shoulders, a simple rope belt with a small bandage pouch, wrapped forearms, sturdy brown travel boots.
Ignore any item carried in the hands in the first sheet.
WEAPON: a sturdy wooden pilgrim staff-mace whose head is a small brass sun lantern; it is no taller than her shoulder. Same design and same size in every cell where it is visible. It stays fully inside its own cell and never points lower than the feet.
PALETTE: #F1E9D8 cream, #C9A95A pale gold, #8B9488 sage grey, #A87B4C honey brown, #6B4A30 leather.
DIRECTION: every one of the 12 cells is a three-quarter side view facing LEFT, toward an unseen enemy beyond the left edge. Never flip.
Cells 1 to 4 (row 1) are the BATTLE STANCE loop. Cells 5 to 12 (rows 2 and 3) are ONE ATTACK in 8 consecutive frames:
1. calm guarded stance facing left, staff-mace held across the body in both hands
2. same stance, body sinks slightly on the inhale
3. same stance, lowest point of the breath
4. same stance, rising back toward frame 1
5. mace pulls back past the hip
6. mace lifts over the rear shoulder, body turning away
7. deepest wind-up, both hands on the shaft, weight on the back leg
8. front foot steps in, mace starts to come down
9. mace swings down and across to the left
10. full extension to the left, mace head at chest height
11. follow-through, mace low in front but above the feet
12. drawing the mace back across the body to the stance
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural body proportions, natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

## 7. Potret dialog

Potret **tidak** memakai latar hijau. Game menampilkannya apa adanya di kotak dialog, jadi latar hijau akan ikut terlihat. Ke-70 potret lama berupa lukisan anime berlatar abu-abu terang, dan prompt di bawah mengikuti itu supaya potret baru tidak tampak asing.

Simpan sebagai `.jpg` atau `.png`, jangan `.jpeg`, karena berkas `.jpeg` tidak ikut diekspor. Ukurannya minimal 512x512.

Ingin potret pixel art? Ganti baris `STYLE:` di prompt mana pun dengan baris ini. Ganti semua potret sekaligus, karena campuran dua gaya akan terlihat jelas saat dua tokoh berbicara.

```text
STYLE: dialogue portrait in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, large detailed pixel art bust, clean hand-placed pixels, dark outline, rich cel-shaded ramps, natural proportions and natural clearly drawn eyes of equal size.
```

### Empat emosi lain

Buat `neutral` dulu. Untuk emosi lain, lampirkan potret `neutral` itu dan pakai salah satu prompt ini. Nama berkasnya `{id}_{emosi}.jpg`, di folder yang sama dengan `neutral`-nya.

**`angry`**

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: brows drawn down and together, eyes narrowed and fixed, jaw tight, lips pressed or slightly parted.
Keep the eyes natural and equal in size. No tears streaming, no comic symbols, no text, no frame.
```

**`sad`**

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: inner brows raised, gaze lowered to the side, eyes slightly wet, lips closed and turned down.
Keep the eyes natural and equal in size. No tears streaming, no comic symbols, no text, no frame.
```

**`surprised`**

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: brows high, eyes wide open, small open mouth, head pulled back a little.
Keep the eyes natural and equal in size. No tears streaming, no comic symbols, no text, no frame.
```

**`happy`**

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: relaxed brows, warm eyes, a natural smile that fits the person's age and character.
Keep the eyes natural and equal in size. No tears streaming, no comic symbols, no text, no frame.
```

### Key Character yang potretnya sudah ada

Kelimanya sudah lengkap dan dipakai sejak Chapter 1 atau 2. Simpan gambar ulangnya di `assets/portraits/ch3/`, bukan menimpa berkas lama, supaya chapter sebelumnya tidak berubah. Game belum membaca folder itu; isinya jadi bahan perbandingan dulu.

**Raiden**

**Lampirkan:** `assets/portraits/hero_01_neutral.jpg`. **Simpan ke:** `assets/portraits/ch3/hero_01_neutral.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference for the face, hair, outfit, colors and brush style. Redraw the SAME person, a little more weathered by travel: slight dust and wear on the clothes, nothing else changed.
CHARACTER: an 18-year-old young man, messy layered short dark brown hair with bangs falling to the left, sky blue eyes, thin blue headband, high-collared cobalt blue tunic, brown leather vest, ivory scarf, fingerless leather gloves. Show only the head and upper chest; ignore clothing details below the chest.
EXPRESSION: steady and a little tired, the look of someone people now turn to for an answer; lips closed.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

**Lyra**

**Lampirkan:** `assets/portraits/char_ch2_lyra_neutral.jpg`. **Simpan ke:** `assets/portraits/ch3/char_ch2_lyra_neutral.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference for the face, hair, outfit, colors and brush style. Redraw the SAME person, a little more weathered by travel: slight dust and wear on the clothes, nothing else changed.
CHARACTER: a 19-year-old half-elf guide with short pointed elf ears, chin-length ash-brown hair with one small side braid, warm amber-brown eyes, a muted moss-green scarf, a laced brown leather vest over a cream short-sleeved shirt, leather bracers. Show only the head and upper chest; ignore clothing details below the chest.
EXPRESSION: alert and curious, reading the other person closely, a hint of a smile.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

**Mira**

**Lampirkan:** `assets/portraits/char_05_neutral.jpg`. **Simpan ke:** `assets/portraits/ch3/char_05_neutral.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference for the face, hair, outfit, colors and brush style. Redraw the SAME person, a little more weathered by travel: slight dust and wear on the clothes, nothing else changed.
CHARACTER: a woman in her early twenties, soft pink wavy shoulder-length bob hair, light violet eyes, a cream healer dress with a white apron, a rose-pink shawl, blue dewdrop earrings, a leather strap with a small silver leaf. Show only the head and upper chest; ignore clothing details below the chest.
EXPRESSION: kind but determined, worried for someone she cannot see; soft closed mouth.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

**Yumi**

**Lampirkan:** `assets/portraits/char_02_neutral.jpg`. **Simpan ke:** `assets/portraits/ch3/char_02_neutral.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference for the face, hair, outfit, colors and brush style. Redraw the SAME person, a little more weathered by travel: slight dust and wear on the clothes, nothing else changed.
CHARACTER: a 17-year-old girl, long honey-blonde hair in a side braid over one shoulder, turquoise eyes, a silver wing-shaped hairpin, a modest teal and white travel robe with wind-pattern embroidery on the collar. Show only the head and upper chest; ignore clothing details below the chest.
EXPRESSION: attentive and stubborn, gentle eyes, small closed mouth.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

**Bramwell**

**Lampirkan:** `assets/portraits/char_ch2_bramwell_neutral.jpg`. **Simpan ke:** `assets/portraits/ch3/char_ch2_bramwell_neutral.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
Use the attached portrait as the exact reference for the face, hair, outfit, colors and brush style. Redraw the SAME person, a little more weathered by travel: slight dust and wear on the clothes, nothing else changed.
CHARACTER: a 41-year-old human alchemist, thin and slightly stooped, messy curly reddish-brown hair sticking out at the sides, light stubble, round wire-rimmed glasses, curious amber-brown eyes, faint soot smudges on the cheeks. Wearing a knee-length ochre coat with singed hems and rolled cuffs, a cream shirt with a loose dark-brown neck ribbon, a brown leather bandolier of small corked vials across the chest, dark brown trousers, scuffed ankle boots, thick brown work gloves. Show only the head and upper chest; ignore clothing details below the chest.
EXPRESSION: nervous and excited at once, as if about to explain an invention; crooked small smile.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

### Sembilan karakter baru

Versi lengkap dengan lima emosi untuk tiap karakter ada di [ch3_dialogue_portrait_prompts.md](ch3_dialogue_portrait_prompts.md).

Cassian adalah Key Character, jadi dahulukan. Selama potret mereka belum ada, game menampilkan kotak warna polos.

**Lord Cassian Vance**

**Lampirkan:** (1) `assets/sprites/ch3/char_ch3_cassian_overworld_sheet.jpeg` untuk ciri tokoh, (2) `assets/portraits/hero_01_neutral.jpg` untuk gaya lukisan. **Simpan ke:** `assets/portraits/ch3/char_ch3_cassian_neutral.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains.
CHARACTER: a 38-year-old nobleman and master strategist, tall, slim and upright, neat swept-back black hair with a grey streak at each temple, short trimmed goatee, sharp wise grey eyes, calm commanding look. Wearing a long midnight-navy nobleman's coat with a high stand collar and antique-gold embroidery along the edges and cuffs, a silver-grey waistcoat, a white cravat, a short half-cape on his left shoulder, slim charcoal trousers, polished black knee boots. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #1F2A4A navy, #B8964A antique gold, #A9AFBA silver grey, #2A2A30 charcoal, #E9DFC6 parchment.
EXPRESSION: calm and commanding, sharp wise eyes that have already thought two steps ahead; the faintest dry smile.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

**Garrick Stonehand**

**Lampirkan:** (1) `assets/sprites/ch3/char_ch3_stonehand_overworld_sheet.jpeg` untuk ciri tokoh, (2) `assets/portraits/hero_01_neutral.jpg` untuk gaya lukisan. **Simpan ke:** `assets/portraits/ch3/char_ch3_stonehand_neutral.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains.
CHARACTER: a 57-year-old master weaponsmith, stocky and very muscular with a broad chest and thick forearms, bald on top with a full iron-grey beard tied once at the end, heavy brows, warm brown eyes, soot smudges on his cheeks and arms. Wearing a thick scorched dark-brown leather forge apron over a sleeveless rust-red shirt, wide leather wrist guards, a tool belt with tongs, coarse grey trousers, heavy steel-capped boots. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #5A3A26 leather, #8A3B2A rust red, #7C7F86 iron grey, #3A3A40 soot, #D9A27A skin.
EXPRESSION: stern and honest, heavy brows, the weight of a guilty conscience.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

**Sera**

**Lampirkan:** (1) `assets/sprites/ch3/char_ch3_sera_overworld_sheet.jpeg` untuk ciri tokoh, (2) `assets/portraits/hero_01_neutral.jpg` untuk gaya lukisan. **Simpan ke:** `assets/portraits/ch3/char_ch3_sera_neutral.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains.
CHARACTER: a 23-year-old young woman, an express courier and map keeper, lean and athletic, sun-tanned, a youthful, clearly feminine face with smooth skin, a soft jawline and no wrinkles, auburn hair in a practical high ponytail with a few loose strands, bright alert amber eyes, confident quick look. Wearing a short sky-blue travel jacket with rolled sleeves over a cream shirt, a light tan scarf, fitted brown trousers with knee patches, light laced running boots, a large leather courier satchel worn across the body with two map scrolls sticking out of it. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #9A4F2C auburn, #5C86A8 sky blue, #EFE3C8 cream, #B89468 tan, #5B4030 brown.
EXPRESSION: quick, confident and ready to leave, a light half-smile.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

**Toby**

**Lampirkan:** (1) `assets/sprites/ch3/char_ch3_toby_overworld_sheet.jpeg` untuk ciri tokoh, (2) `assets/portraits/hero_01_neutral.jpg` untuk gaya lukisan. **Simpan ke:** `assets/portraits/ch3/char_ch3_toby_neutral.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains.
CHARACTER: a cheerful 13-year-old apprentice boat builder and bridge mechanic, small and wiry with a boyish face, messy sandy-blond hair held by a pair of brass work goggles pushed up on the forehead, big friendly hazel eyes, a smear of wood dust on one cheek. Wearing a worn canvas carpenter apron with a folding ruler and pencils in the front pocket over a striped blue-and-cream shirt with rolled sleeves, a tool belt with a small mallet, patched brown knee-length trousers, thick socks, sturdy little boots. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #C9A060 sandy blond, #B59A70 canvas, #4F6F94 blue, #EDE2C8 cream, #B08A45 brass.
EXPRESSION: open, friendly and eager, a small proud grin with closed mouth.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

**Lady Evelyn**

**Lampirkan:** (1) `assets/sprites/ch3/char_ch3_evelyn_overworld_sheet.jpeg` untuk ciri tokoh, (2) `assets/portraits/hero_01_neutral.jpg` untuk gaya lukisan. **Simpan ke:** `assets/portraits/ch3/char_ch3_evelyn_neutral.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains.
CHARACTER: an elegant 64-year-old noblewoman, slender with very upright posture, silver-white hair in a neat high chignon with a gold comb, fine wrinkles, shrewd watchful dark-brown eyes, a faint knowing smile. Wearing a long burgundy court gown with a high collar and antique-gold brocade panels, narrow sleeves with gold cuffs, a short burgundy shoulder cape with gold trim, a ring of vault keys on a gold chain at the waist. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #6E1F33 burgundy, #B8964A antique gold, #E4E2E0 silver white, #3A2028 dark plum, #F0DCC8 skin.
EXPRESSION: watchful and clever, one brow slightly raised, a faint knowing smile.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

**Dorian**

**Lampirkan:** (1) `assets/sprites/ch3/char_ch3_dorian_overworld_sheet.jpeg` untuk ciri tokoh, (2) `assets/portraits/hero_01_neutral.jpg` untuk gaya lukisan. **Simpan ke:** `assets/portraits/ch3/char_ch3_dorian_neutral.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains.
CHARACTER: a 34-year-old cavalry guard captain, tall and broad-shouldered with a firm upright stance, short wheat-brown hair, light stubble, steady blue-grey eyes, a thin old scar across the chin. Wearing medium cavalry armour: a plain steel breastplate with a small sun emblem, one steel pauldron on the left shoulder, a mustard-yellow tabard with a wheat-coloured hem, brown leather sleeves and gloves, tan riding trousers, tall brown riding boots with steel knee guards. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #A8843C mustard, #9AA3AE steel, #6B4A30 leather, #C2AA7C tan, #8A6A42 wheat brown.
EXPRESSION: steady and dutiful, chin up, calm eyes.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

**Archmage Vespera**

**Lampirkan:** (1) `assets/sprites/ch3/char_ch3_vespera_overworld_sheet.jpeg` untuk ciri tokoh, (2) `assets/portraits/hero_01_neutral.jpg` untuk gaya lukisan. **Simpan ke:** `assets/portraits/ch3/char_ch3_vespera_neutral.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains.
CHARACTER: a 61-year-old archmage and scholar of ancient runes, tall and dignified, long straight steel-grey hair falling behind the shoulders with a dark violet streak, thin round gold spectacles, calm piercing violet eyes, refined aged face. Wearing a long deep-violet scholar robe with indigo lining, silver rune embroidery along the hem and wide sleeves, a high collar, a broad silver sash with small crystal vials, soft dark boots. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #4B3472 deep violet, #2B2F5C indigo, #B9BDC9 silver, #7FB2D9 crystal blue, #8C8F99 steel grey.
EXPRESSION: composed and intimidating, a scholar mildly interrupted.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

**Kaelen**

**Lampirkan:** (1) `assets/sprites/ch3/char_ch3_kaelen_overworld_sheet.jpeg` untuk ciri tokoh, (2) `assets/portraits/hero_01_neutral.jpg` untuk gaya lukisan. **Simpan ke:** `assets/portraits/ch3/char_ch3_kaelen_neutral.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains.
CHARACTER: a 27-year-old shadow archer and former council guard, lean and agile, chin-length dark ash-brown hair partly covering one brow, narrow cool teal eyes, a serious guarded face that is fully visible. Wearing a dark charcoal hooded tactical coat with the hood down, muted wine-red lining, a fitted black leather chest guard, an archer bracer on the left forearm, dark grey trousers, soft black boots, a quiver of arrows on the back. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #2E3138 charcoal, #6A2B36 wine red, #1E1E22 black leather, #6F5A4A ash brown, #8FA3A8 steel teal.
EXPRESSION: guarded and cool, measuring the viewer, lips closed.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

**Sister Helena**

**Lampirkan:** (1) `assets/sprites/ch3/char_ch3_helena_overworld_sheet.jpeg` untuk ciri tokoh, (2) `assets/portraits/hero_01_neutral.jpg` untuk gaya lukisan. **Simpan ke:** `assets/portraits/ch3/char_ch3_helena_neutral.jpg`

```text
STYLE: dialogue portrait for a game in 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster; the portrait itself is a hand-painted 1990s JRPG bust illustration with crisp cel-shaded lineart, painterly watercolor shading, natural proportions and natural clearly drawn eyes of equal size.
The FIRST attached image shows the character: keep the same face, age, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains.
CHARACTER: a 31-year-old priestess who protects refugees, average build, gentle oval face, soft honey-brown hair mostly under a short cream veil, kind calm brown eyes, a serene smile. Wearing a long cream-white healer habit with a pale-gold sun emblem on the chest, a soft sage-grey mantle over the shoulders, a simple rope belt with a small bandage pouch, wrapped forearms, sturdy brown travel boots. Show only the head and upper chest; ignore clothing details below the chest.
PALETTE: #F1E9D8 cream, #C9A95A pale gold, #8B9488 sage grey, #A87B4C honey brown, #6B4A30 leather.
EXPRESSION: serene and warm, quietly tired, gentle closed smile.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no scenery.
```

## 8. Kuda

Acuannya `assets/references/horse_reference.jpeg` (bukan `.png`). Semua kuda di game digambar `tools/build_horse_sprites.py` dan penunggangnya `tools/build_rider_sprites.py`, jadi gambar dari prompt ini adalah **acuan bentuk dan warna** untuk kedua skrip itu. Jangan menaruhnya sebagai `prop_horse_*.png`.

**Lampirkan untuk semua prompt kuda:** `assets/references/horse_reference.jpeg`. Rasio 4:3.

### Kuda perang Solis-Acre

**Simpan ke:** `assets/references/ch3/horse_solis_war.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, top-down 35-degree isometric camera.
Use the attached image as the exact reference for the horse: same build, head shape, mane, shading, outline and pixel size.
SUBJECT: a bay cavalry war horse of Solis-Acre, strong and well groomed, warm brown coat, black mane, tail and lower legs; a brown leather saddle and bridle, a mustard-yellow saddle cloth with a wheat-coloured hem and one small plain sun emblem. No rider.
LAYOUT: 2 columns x 2 rows, one full horse per cell, identical scale, hooves on the same baseline, all facing LEFT: 1 standing calmly, 2 head lowered and grazing, 3 walking, 4 galloping with all legs gathered.
ANATOMY: realistic horse proportions exactly like the attached reference: deep chest, long neck, four correctly jointed legs, natural clearly drawn dark eyes, dark hooves.
BACKGROUND: perfectly flat solid chroma green #00FF00 everywhere. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the subject.
```

### Kuda perang, lima arah

Lampirkan juga hasil prompt sebelumnya.

**Simpan ke:** `assets/references/ch3/horse_solis_war_turnaround.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, top-down 35-degree isometric camera.
Use the attached image as the exact reference for the horse: same build, head shape, mane, shading, outline and pixel size.
SUBJECT: a bay cavalry war horse of Solis-Acre, strong and well groomed, warm brown coat, black mane, tail and lower legs; a brown leather saddle and bridle, a mustard-yellow saddle cloth with a wheat-coloured hem and one small plain sun emblem. No rider.
LAYOUT: one row of 5 full horses standing still, identical scale, hooves on the same baseline, in this order: exact left side profile, three-quarter front facing lower-left, straight front, three-quarter back facing upper-left, straight back.
ANATOMY: realistic horse proportions exactly like the attached reference: deep chest, long neck, four correctly jointed legs, natural clearly drawn dark eyes, dark hooves.
BACKGROUND: perfectly flat solid chroma green #00FF00 everywhere. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the subject.
```

### Kuda gerobak Konsil

Penarik gerobak pengungsi di Valenport dan Solis-Acre.

**Simpan ke:** `assets/references/ch3/horse_council_cart.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, top-down 35-degree isometric camera.
Use the attached image as the exact reference for the horse: same build, head shape, mane, shading, outline and pixel size.
SUBJECT: a heavy dapple-gray cart horse that pulls the council wagons: broad chest, thick legs, tired lowered head; a worn dark leather harness with a padded collar and short cut traces, a small plain navy cloth badge on the collar. No cart, no rider.
LAYOUT: 2 columns x 2 rows, one full horse per cell, identical scale, hooves on the same baseline, all facing LEFT: 1 standing calmly, 2 head lowered and grazing, 3 walking, 4 galloping with all legs gathered.
ANATOMY: realistic horse proportions exactly like the attached reference: deep chest, long neck, four correctly jointed legs, natural clearly drawn dark eyes, dark hooves.
BACKGROUND: perfectly flat solid chroma green #00FF00 everywhere. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the subject.
```

### Dorian berkuda

Dorian memimpin kavaleri di War Battle. Lampirkan juga `assets/sprites/ch3/char_ch3_dorian_overworld_sheet.jpeg`.

**Simpan ke:** `assets/references/ch3/rider_dorian.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, top-down 35-degree isometric camera.
Use the attached image as the exact reference for the horse: same build, head shape, mane, shading, outline and pixel size.
SUBJECT: a bay cavalry war horse of Solis-Acre, strong and well groomed, warm brown coat, black mane, tail and lower legs; a brown leather saddle and bridle, a mustard-yellow saddle cloth with a wheat-coloured hem and one small plain sun emblem. In the saddle sits a 34-year-old cavalry guard captain, tall and broad-shouldered with a firm upright stance, short wheat-brown hair, light stubble, steady blue-grey eyes, a thin old scar across the chin. Wearing medium cavalry armour: a plain steel breastplate with a small sun emblem, one steel pauldron on the left shoulder, a mustard-yellow tabard with a wheat-coloured hem, brown leather sleeves and gloves, tan riding trousers, tall brown riding boots with steel knee guards.
LAYOUT: 3 columns x 1 row, one horse with its rider per cell, identical scale, hooves on the same baseline, all facing LEFT: 1 standing, 2 galloping with the rider leaning forward, 3 rearing up with the rider holding the reins. The rider carries no weapon.
ANATOMY: realistic horse proportions exactly like the attached reference: deep chest, long neck, four correctly jointed legs, natural clearly drawn dark eyes, dark hooves.
BACKGROUND: perfectly flat solid chroma green #00FF00 everywhere. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the subject.
```

## 9. Kastil Aethel-Crown Level 1-5

Level, jumlah rekrutan, dan area yang terbuka mengikuti `data/json/castle.json`. Gambar kastil dan area adalah konsep, jadi latarnya **bukan** hijau. Rasio 16:9, disimpan di `assets/references/ch3/`.

Kerjakan berurutan: lampirkan gambar luar Level 1 saat membuat Level 2, dan seterusnya, supaya bentuk bukit dan menaranya tetap sama.

### Level 1 (1-10 rekrutan)

Terbuka: Aula utama, satu tempat istirahat, meja peta taktis.

**Luar.** Tanpa lampiran. **Simpan ke:** `assets/references/ch3/castle_level_1_exterior.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, environment concept art: pixel art textures on real 3D volumes, crisp pixel edges, warm lantern light against cool shadows, soft bloom, tilt-shift depth of field, top-down 35-degree isometric camera. Natural building proportions: a door is a little taller than a person.
SCENE: an ancient ruined stone fortress on a rocky hill in the middle of a calm lake in the green heart of the continent, reached by one narrow stone causeway. Half of its towers have collapsed, roofs are open to the sky, moss and ivy cover the walls, rubble blocks both wings. Only the central great hall is lived in: patched with fresh planks, its windows glowing warm, thin smoke rising. Two old sky-blue rune crystals shine beside the main gate. A few tents and one campfire stand in the courtyard.
FRAME: 16:9 landscape, the whole place visible, full painted environment edge to edge. No green screen, no characters in close-up (tiny people are allowed only where stated), no text, no letters on signs, no user interface, no border.
```

**Dalam: Aula utama.** Tanpa lampiran. **Simpan ke:** `assets/references/ch3/castle_level_1_interior.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, environment concept art: pixel art textures on real 3D volumes, crisp pixel edges, warm lantern light against cool shadows, soft bloom, tilt-shift depth of field, top-down 35-degree isometric camera. Natural building proportions: a door is a little taller than a person.
SCENE: the great hall of a half-ruined castle, cutaway view without the front wall: cracked flagstone floor, mossy stone walls, tall glowing windows, a stone hearth with blankets and simple bedrolls beside it, one large wooden table with a tactical map, crates and barrels. The doorways to the stairs and to both wings are choked with fallen rock and wooden barricades.
MATERIALS: the same grey flagstones, rough stone walls with a wooden top beam and warm window light in every room of this castle.
FRAME: 16:9 landscape, the whole place visible, full painted environment edge to edge. No green screen, no characters in close-up (tiny people are allowed only where stated), no text, no letters on signs, no user interface, no border.
```

### Level 2 (11-25 rekrutan)

Terbuka: Lantai dua dan sayap kiri.

**Luar.** **Lampirkan:** `assets/references/ch3/castle_level_1_exterior.jpeg`. **Simpan ke:** `assets/references/ch3/castle_level_2_exterior.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, environment concept art: pixel art textures on real 3D volumes, crisp pixel edges, warm lantern light against cool shadows, soft bloom, tilt-shift depth of field, top-down 35-degree isometric camera. Natural building proportions: a door is a little taller than a person.
Use the attached image as the exact reference: the SAME castle, the same rocky hill, lake, causeway, main gate with two rune crystals, camera angle and framing. Show it after more rebuilding.
CHANGES: The LEFT wing is now rebuilt with clean stone and a new slate roof, a forge chimney smoking at its end; the second floor above the great hall is restored with lit windows and a small archery balcony. The right wing is still collapsed. The tents are fewer, supply carts stand in the courtyard.
FRAME: 16:9 landscape, the whole place visible, full painted environment edge to edge. No green screen, no characters in close-up (tiny people are allowed only where stated), no text, no letters on signs, no user interface, no border.
```

**Dalam: Sayap kiri dan lantai dua.** Tanpa lampiran. **Simpan ke:** `assets/references/ch3/castle_level_2_interior.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, environment concept art: pixel art textures on real 3D volumes, crisp pixel edges, warm lantern light against cool shadows, soft bloom, tilt-shift depth of field, top-down 35-degree isometric camera. Natural building proportions: a door is a little taller than a person.
SCENE: the rebuilt left wing and second floor of the castle as one long cutaway row of rooms divided by low stone partitions: a weapon forge with furnace and anvils, a boat workshop with a small wooden rowboat and stacked logs, an alchemy bench with glass vessels, a trading counter with shelves, a supply store with a hearth and cooking table, a rune sanctuary with pale-blue crystals on pedestals, a treasury desk, a small chapel with torches.
MATERIALS: the same grey flagstones, rough stone walls with a wooden top beam and warm window light in every room of this castle.
FRAME: 16:9 landscape, the whole place visible, full painted environment edge to edge. No green screen, no characters in close-up (tiny people are allowed only where stated), no text, no letters on signs, no user interface, no border.
```

### Level 3 (26-50 rekrutan)

Terbuka: Lantai tiga, ruang bawah tanah, sayap kanan.

**Luar.** **Lampirkan:** `assets/references/ch3/castle_level_2_exterior.jpeg`. **Simpan ke:** `assets/references/ch3/castle_level_3_exterior.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, environment concept art: pixel art textures on real 3D volumes, crisp pixel edges, warm lantern light against cool shadows, soft bloom, tilt-shift depth of field, top-down 35-degree isometric camera. Natural building proportions: a door is a little taller than a person.
Use the attached image as the exact reference: the SAME castle, the same rocky hill, lake, causeway, main gate with two rune crystals, camera angle and framing. Show it after more rebuilding.
CHANGES: The RIGHT wing is now rebuilt too, so the castle is symmetrical again; a third floor with a glass-roofed observatory rises over the centre. At the foot of the rock, by the water line, an arched water gate opens into an underground dock with one small sailing boat. Gardens begin to grow on the slope.
FRAME: 16:9 landscape, the whole place visible, full painted environment edge to edge. No green screen, no characters in close-up (tiny people are allowed only where stated), no text, no letters on signs, no user interface, no border.
```

**Dalam: Dermaga bawah tanah.** Tanpa lampiran. **Simpan ke:** `assets/references/ch3/castle_level_3_interior.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, environment concept art: pixel art textures on real 3D volumes, crisp pixel edges, warm lantern light against cool shadows, soft bloom, tilt-shift depth of field, top-down 35-degree isometric camera. Natural building proportions: a door is a little taller than a person.
SCENE: the underground harbour beneath the castle, cutaway view: a vaulted stone cavern with dark blue lake water, a wooden pier with a moored rowboat, fishing nets, barrels and crates, torches reflecting on the water, a stone staircase leading up, an arched water gate with daylight behind it.
MATERIALS: the same grey flagstones, rough stone walls with a wooden top beam and warm window light in every room of this castle.
FRAME: 16:9 landscape, the whole place visible, full painted environment edge to edge. No green screen, no characters in close-up (tiny people are allowed only where stated), no text, no letters on signs, no user interface, no border.
```

### Level 4 (51-80 rekrutan)

Terbuka: Lantai empat, perluasan lantai 1-3.

**Luar.** **Lampirkan:** `assets/references/ch3/castle_level_3_exterior.jpeg`. **Simpan ke:** `assets/references/ch3/castle_level_4_exterior.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, environment concept art: pixel art textures on real 3D volumes, crisp pixel edges, warm lantern light against cool shadows, soft bloom, tilt-shift depth of field, top-down 35-degree isometric camera. Natural building proportions: a door is a little taller than a person.
Use the attached image as the exact reference: the SAME castle, the same rocky hill, lake, causeway, main gate with two rune crystals, camera angle and framing. Show it after more rebuilding.
CHANGES: A fourth floor with a high banner terrace crowns the centre, and the lower three floors are visibly wider with new side halls. Watchtowers stand repaired at the corners of the outer wall, a small market street fills the courtyard, boats cross the lake. Plain deep-blue banners without any symbol hang from the walls.
FRAME: 16:9 landscape, the whole place visible, full painted environment edge to edge. No green screen, no characters in close-up (tiny people are allowed only where stated), no text, no letters on signs, no user interface, no border.
```

**Dalam: Lantai empat.** Tanpa lampiran. **Simpan ke:** `assets/references/ch3/castle_level_4_interior.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, environment concept art: pixel art textures on real 3D volumes, crisp pixel edges, warm lantern light against cool shadows, soft bloom, tilt-shift depth of field, top-down 35-degree isometric camera. Natural building proportions: a door is a little taller than a person.
SCENE: the fourth floor of the castle, cutaway view: a wide council terrace with tall arched windows looking over the lake, a long wooden table with many different chairs, bookshelves, plain deep-blue banners, potted trees, polished stone floor with a purple carpet runner.
MATERIALS: the same grey flagstones, rough stone walls with a wooden top beam and warm window light in every room of this castle.
FRAME: 16:9 landscape, the whole place visible, full painted environment edge to edge. No green screen, no characters in close-up (tiny people are allowed only where stated), no text, no letters on signs, no user interface, no border.
```

### Level 5 (81-108 rekrutan)

Terbuka: Perluasan terakhir lantai 1-4, kastil selesai.

**Luar.** **Lampirkan:** `assets/references/ch3/castle_level_4_exterior.jpeg`. **Simpan ke:** `assets/references/ch3/castle_level_5_exterior.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, environment concept art: pixel art textures on real 3D volumes, crisp pixel edges, warm lantern light against cool shadows, soft bloom, tilt-shift depth of field, top-down 35-degree isometric camera. Natural building proportions: a door is a little taller than a person.
Use the attached image as the exact reference: the SAME castle, the same rocky hill, lake, causeway, main gate with two rune crystals, camera angle and framing. Show it after more rebuilding.
CHANGES: The castle is complete: every tower stands, all four floors have their extensions, clean pale stone with slate-blue roofs and thin gold trim, bridges between the towers, terraced gardens and small houses covering the hill, a full harbour at the water gate, hundreds of warm windows mirrored in the lake at dusk, tiny people everywhere. A soft pale-blue light glows at the top of the central tower.
FRAME: 16:9 landscape, the whole place visible, full painted environment edge to edge. No green screen, no characters in close-up (tiny people are allowed only where stated), no text, no letters on signs, no user interface, no border.
```

**Dalam: Aula utama yang sudah selesai.** **Lampirkan:** `assets/references/ch3/castle_level_1_interior.jpeg`. **Simpan ke:** `assets/references/ch3/castle_level_5_interior.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, environment concept art: pixel art textures on real 3D volumes, crisp pixel edges, warm lantern light against cool shadows, soft bloom, tilt-shift depth of field, top-down 35-degree isometric camera. Natural building proportions: a door is a little taller than a person.
SCENE: the finished great hall of the castle, cutaway view: the same hall and the same map table as before, now with a repaired vaulted ceiling, clean flagstones with a long purple carpet, a large stone tablet wall with rows of small softly glowing blue stars, bright hearths, long shared tables with food, open passages to both wings and stairs, tiny people of many different origins.
MATERIALS: the same grey flagstones, rough stone walls with a wooden top beam and warm window light in every room of this castle.
FRAME: 16:9 landscape, the whole place visible, full painted environment edge to edge. No green screen, no characters in close-up (tiny people are allowed only where stated), no text, no letters on signs, no user interface, no border.
```

## 10. Area Central

Isinya mengikuti kota yang sudah ada di `scenes/world/chapter3/`, jadi konsepnya bisa dipakai sebagai acuan memperindah scene tanpa mengubah tata letak. Frostgate dan Hearthwell tidak disertakan karena sudah jadi di Chapter 2. Semua tanpa lampiran.

### Peta wilayah Central

`CentralMap.tscn`. **Simpan ke:** `assets/references/ch3/central_overview.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, environment concept art: pixel art textures on real 3D volumes, crisp pixel edges, warm lantern light against cool shadows, soft bloom, tilt-shift depth of field, top-down 35-degree isometric camera. Natural building proportions: a door is a little taller than a person.
SCENE: a bird-eye diorama map of one inland region ringed by mountains. A round lake with a ruined castle on a rock lies exactly in the centre. Far right: a snowy mountain pass town. Centre right: a walled white city. Bottom centre: huge golden wheat fields with barns. Lower left: a smoky valley town with giant furnaces. Upper left: a very tall pale tower above low clouds. Upper right: a rich city with a canal. Top centre: a great wall gate in a snowy gorge. Dirt roads connect all of them.
FRAME: 16:9 landscape, the whole place visible, full painted environment edge to edge. No green screen, no characters in close-up (tiny people are allowed only where stated), no text, no letters on signs, no user interface, no border.
```

### Valenport

Kota arsip dan hukum, `Valenport.tscn`. **Simpan ke:** `assets/references/ch3/area_valenport.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, environment concept art: pixel art textures on real 3D volumes, crisp pixel edges, warm lantern light against cool shadows, soft bloom, tilt-shift depth of field, top-down 35-degree isometric camera. Natural building proportions: a door is a little taller than a person.
SCENE: a strict and orderly city of archives and courts in clear daylight: white plaster buildings with slate-blue and red roofs, straight cobblestone streets, a council hall with a round brass bell tower in the middle, tidy lawns, street lamps in even rows, a high crenellated grey wall, notice boards with blank papers, several covered refugee carts waiting near a well.
FRAME: 16:9 landscape, the whole place visible, full painted environment edge to edge. No green screen, no characters in close-up (tiny people are allowed only where stated), no text, no letters on signs, no user interface, no border.
```

### Solis-Acre

Lumbung pangan, `SolisAcre.tscn`. **Simpan ke:** `assets/references/ch3/area_solis_acre.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, environment concept art: pixel art textures on real 3D volumes, crisp pixel edges, warm lantern light against cool shadows, soft bloom, tilt-shift depth of field, top-down 35-degree isometric camera. Natural building proportions: a door is a little taller than a person.
SCENE: the widest farmland of the continent in warm late-afternoon light: endless golden wheat, huge dark-wood barns with slate roofs, a white windmill with a red cap, a horse stable with a thatched roof, hay sheaves, wooden fences, dirt roads, a small well. Two distant barns are scorched black along one side.
FRAME: 16:9 landscape, the whole place visible, full painted environment edge to edge. No green screen, no characters in close-up (tiny people are allowed only where stated), no text, no letters on signs, no user interface, no border.
```

### Ironhollow

Kota tempa, `Ironhollow.tscn`. **Simpan ke:** `assets/references/ch3/area_ironhollow.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, environment concept art: pixel art textures on real 3D volumes, crisp pixel edges, warm lantern light against cool shadows, soft bloom, tilt-shift depth of field, top-down 35-degree isometric camera. Natural building proportions: a door is a little taller than a person.
SCENE: a foundry town in a smoky rust-brown valley: giant rough stone furnaces glowing orange, tall chimneys, ore piles with pale-blue crystals, ore carts on rails, a row of long black iron cannon barrels lying in the yard, dark slate roofs, soot on the cobblestones, dark pines on the ridge, hazy orange sky.
FRAME: 16:9 landscape, the whole place visible, full painted environment edge to edge. No green screen, no characters in close-up (tiny people are allowed only where stated), no text, no letters on signs, no user interface, no border.
```

### Caelum-Spire

Menara Rune, `CaelumSpire.tscn`. **Simpan ke:** `assets/references/ch3/area_caelum_spire.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, environment concept art: pixel art textures on real 3D volumes, crisp pixel edges, warm lantern light against cool shadows, soft bloom, tilt-shift depth of field, top-down 35-degree isometric camera. Natural building proportions: a door is a little taller than a person.
SCENE: a misty highland settlement of scholars around one enormous round stone tower that rises out of the picture into the clouds, topped far above by a glass lens chamber: floating pale-blue rune crystals beside its door, rune pedestals along the path, a few slate-roofed houses, dark pines, cool blue-green evening light, and at the side one large cream-white healer tent with a campfire.
FRAME: 16:9 landscape, the whole place visible, full painted environment edge to edge. No green screen, no characters in close-up (tiny people are allowed only where stated), no text, no letters on signs, no user interface, no border.
```

### Gildencross, kota atas

Kota bankir, `Gildencross.tscn`. **Simpan ke:** `assets/references/ch3/area_gildencross.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, environment concept art: pixel art textures on real 3D volumes, crisp pixel edges, warm lantern light against cool shadows, soft bloom, tilt-shift depth of field, top-down 35-degree isometric camera. Natural building proportions: a door is a little taller than a person.
SCENE: a wealthy banking city at golden hour: pale marble paving, crystal street lamps, a stone bank with a golden door and cream banners, an auction house with a round brass bell tower, elegant market stalls with cream awnings, a deep blue canal crossing the front with one wooden footbridge, a darker quay with crates on the near side.
FRAME: 16:9 landscape, the whole place visible, full painted environment edge to edge. No green screen, no characters in close-up (tiny people are allowed only where stated), no text, no letters on signs, no user interface, no border.
```

### Gildencross, pasar bawah jembatan

Pasar gelap, `interiors/GildencrossMarket.tscn`. **Simpan ke:** `assets/references/ch3/area_gildencross_undermarket.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, environment concept art: pixel art textures on real 3D volumes, crisp pixel edges, warm lantern light against cool shadows, soft bloom, tilt-shift depth of field, top-down 35-degree isometric camera. Natural building proportions: a door is a little taller than a person.
SCENE: a hidden market under a bridge, cutaway view: low damp stone vault, worn flagstones, one torch and a few shaded lanterns, crooked counters, shelves full of pawned objects, one cream-awning stall, a square drain with dark water behind an iron grate, a half-hidden doorway.
FRAME: 16:9 landscape, the whole place visible, full painted environment edge to edge. No green screen, no characters in close-up (tiny people are allowed only where stated), no text, no letters on signs, no user interface, no border.
```

### Reruntuhan Aethel-Crown

Dungeon sebelum menjadi markas, `AethelCrownRuins.tscn` sampai `AethelCrownThrone.tscn`. **Simpan ke:** `assets/references/ch3/area_aethel_crown_ruins.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, environment concept art: pixel art textures on real 3D volumes, crisp pixel edges, warm lantern light against cool shadows, soft bloom, tilt-shift depth of field, top-down 35-degree isometric camera. Natural building proportions: a door is a little taller than a person.
SCENE: the inside of a three-hundred-year-old ruined fortress, cutaway view: broken stone corridors with fallen pillars, roots through the ceiling, old armour stands, dusty bookshelves, pale-blue rune crystals as the only light, leading to a throne hall where a huge stone guardian statue with faintly glowing blue cracks kneels before an empty stone seat.
FRAME: 16:9 landscape, the whole place visible, full painted environment edge to edge. No green screen, no characters in close-up (tiny people are allowed only where stated), no text, no letters on signs, no user interface, no border.
```

### Gerbang Northwatch

Perbatasan Utara, `NorthwatchGate.tscn`. **Simpan ke:** `assets/references/ch3/area_northwatch.jpeg`

```text
STYLE: 16-bit and 32-bit HD-2D JRPG pixel art style like Suikoden II Remaster, environment concept art: pixel art textures on real 3D volumes, crisp pixel edges, warm lantern light against cool shadows, soft bloom, tilt-shift depth of field, top-down 35-degree isometric camera. Natural building proportions: a door is a little taller than a person.
SCENE: a massive border gate in a snowy mountain gorge at blue dawn: a high crenellated stone wall squeezed between two cliffs, a heavy timber gate flanked by two round towers, a thatched winch house, a red-roofed wooden watchtower, purple-cloth barricades, grey army tents, carts and log piles in knee-deep snow, one muddy road, dark snowy pines.
FRAME: 16:9 landscape, the whole place visible, full painted environment edge to edge. No green screen, no characters in close-up (tiny people are allowed only where stated), no text, no letters on signs, no user interface, no border.
```

## 11. Memasang ke Godot 4

Jalankan semua perintah dari folder proyek. Butuh Python dengan Pillow dan NumPy.

### Sheet karakter

- [ ] Gambar mentahnya `.jpeg` berlatar hijau di `assets/sprites/ch3/`. Skrip tidak membaca `.png` di sana. Bila aplikasinya menghasilkan PNG, ubah dulu (jangan hanya mengganti akhiran):

  ```powershell
  python -c "from PIL import Image; Image.open('unduhan.png').convert('RGB').save('assets/sprites/ch3/char_ch3_sera_overworld_sheet.jpeg', quality=95)"
  ```

- [ ] PNG-nya tidak transparan. Latar transparan berubah hitam saat dijadikan JPEG dan tidak bisa dibuang skrip.
- [ ] Kelima arah sudah ada: `_overworld_sheet`, `_overworld_frontleft`, `_overworld_left`, `_overworld_backleft`, `_overworld_back`.
- [ ] Jalankan `python tools/build_sprite_sheets.py`. Baris `BUAT` berarti jadi, `TUNGGU` menyebut arah yang belum ada.
- [ ] Hasilnya `assets/sprites/{id}_overworld_sheet.png` (512x1920) dan `{id}_battle_sheet.png` (512x384). Jangan menyuntingnya langsung.
- [ ] Buka Godot dan tunggu impornya selesai. Setelan bawaan proyek sudah benar: Compress Mode `Lossless`, Mipmaps mati, Detect 3D `Disabled`. Filter Nearest dipasang kode, jadi tidak perlu diatur per berkas.
- [ ] Di game, periksa karakternya di kotanya dan di kastil: telapak kaki menyentuh tanah, tidak ada tepi hijau, tingginya sebanding dengan Raiden.

Path-nya sudah tertulis di `characters.json`, jadi tidak ada data yang perlu diubah. Selama sheet petanya belum lengkap, game memakai sprite pinjaman.

### Potret

- [ ] Persegi, minimal 512x512, berlatar abu-abu, berakhiran `.jpg` atau `.png`.
- [ ] Namanya `assets/portraits/{id}_{neutral,angry,sad,surprised,happy}.jpg`.
- [ ] Minimal `neutral` ada. Emosi yang belum ada memakai `neutral`.
- [ ] Jangan menyimpan `.png` dan `.jpg` dengan nama yang sama; game memilih `.png`.

### Konsep kuda, kastil, dan area

- [ ] Disimpan sebagai `.jpeg` di `assets/references/ch3/` (buat foldernya dulu), supaya tidak ikut diekspor.
- [ ] Tidak dipasang ke scene. Bentuk kuda diubah lewat `tools/build_horse_sprites.py`, lalu jalankan juga `tools/build_rider_sprites.py`.

### Setelah API key ada

`python tools/nano_banana.py batch --dry-run` menampilkan sheet karakter yang masih kurang. Gambar manual yang sudah tersimpan dengan nama di atas dilewati. Potret, kuda, kastil, dan area tidak ada di konfigurasi skrip itu, jadi tetap memakai dokumen ini.
