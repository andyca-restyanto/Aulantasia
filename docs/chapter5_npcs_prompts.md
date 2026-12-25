# Master Prompt Visual: NPC Chapter 5

Prompt sprite peta untuk NPC di delapan kota Selatan: 114 NPC, 51 di antaranya sudah selesai (✔) dan promptnya sudah dihapus. Karakter ada di [chapter5_characters_prompts.md](chapter5_characters_prompts.md), bos di [chapter5_bosses_prompts.md](chapter5_bosses_prompts.md).

Semua NPC ini sekarang memakai sprite lama yang diwarnai ulang dan sudah tampil normal, jadi gambarnya bisa dibuat bertahap. Maelis ada di berkas karakter karena ia juga anggota party.

**Penjaga toko dan penginapan tidak perlu digambar.** Di semua kota mereka memakai satu sprite per peran yang kelima arahnya sudah lengkap, dan hanya warna bajunya yang berbeda per kota. Karena itu 25 prompt penjaga (penginapan, toko item, equipment, dan Rune) dihapus dari dokumen ini. Sprite dan warnanya diatur di `data/json/keeper_looks.json`:

| Peran | Sprite yang dipakai |
|---|---|
| Penjaga penginapan | `npc_ch3_valenport_innkeeper` |
| Penjaga toko item | `npc_ch3_solis_innkeeper` |
| Penjaga toko equipment | `npc_ch3_ironhollow_armorer` |
| Penjaga toko Rune | `npc_ch3_spire_rune_seller` |

## Daftar isi

- [Daftar NPC cerita](#daftar-npc-cerita)
- [Cara pakai](#cara-pakai)
- [Meridian Gate](#meridian-gate) (18)
- [Amberfield](#amberfield) (16)
- [Willowmere](#willowmere) (10)
- [Dustmarch](#dustmarch) (11)
- [Cinderhold](#cinderhold) (14)
- [Deepanvil](#deepanvil) (18)
- [Palmreach](#palmreach) (15)
- [Ravenholt](#ravenholt) (12)
- [Empat arah lain](#empat-arah-lain)
- [Potret NPC](#potret-npc)
- [Perbaikan](#perbaikan)
- [Memasang ke game](#memasang-ke-game)

## Daftar NPC cerita

NPC cerita adalah yang berbicara di adegan cerita Chapter 5. Tandanya juga ada di tabel tiap kota dan di judul prompt NPC-nya. Cari ID-nya (Ctrl+F) untuk melompat ke promptnya.

| Tanda | Arti | Jumlah |
|---|---|---|
| ★ | Tokoh cerita utama: dahulukan | 39 |
| ☆ | Tokoh cerita pendukung: muncul di satu sampai tiga adegan | 24 |
| tanpa tanda | Pandai besi dan warga biasa | 51 |

Tanda ✔ (kolom Gambar: **lengkap**) berarti gambar kelima arahnya sudah jadi dan terpasang di game, jadi promptnya sudah dihapus dari dokumen ini.

**Meridian Gate**

| | NPC | ID | Peran | Story | Gambar |
|---|---|---|---|---|---|
| ★ | Wil | `npc_ch5_gate_wil` | Penjaga gerbang selatan | 5.1.1, 5.1.5, 5.1.6, 5.1.9, 5.8.8 | **lengkap** |
| ★ | Bu Doria | `npc_ch5_gate_doria` | Ibu dua anak dari Amberfield | 5.1.3 | **lengkap** |
| ★ | Pak Dario | `npc_ch5_southern_merchant` | Pedagang yang lolos dari Selatan | 5.0.1 | **lengkap** |
| ☆ | Jonas | `npc_ch5_gate_jonas` | Penjaga dermaga | 5.1.5 | **lengkap** |
| ☆ | Perla | `npc_ch5_gate_perla` | Penjaga jalan utara | 5.1.5 | **lengkap** |
| ☆ | Dirk | `npc_ch5_gate_dirk` | Penjaga gerbang timur | 5.1.5 | depan saja |
| ☆ | Kopral Enno | `npc_ch5_gate_jailer` | Penjaga pos | 5.1.4 | depan saja |
| ☆ | Pak Anselm | `npc_ch5_gate_anselm` | Petani dari Amberfield | 5.1.3 | depan saja |
| ☆ | Kakek Rufus | `npc_ch5_gate_rufus` | Pemain terompet tua | 5.1.3, 5.1.9 | depan saja |
| ☆ | Pak Merrit | `npc_ch5_gate_boatman` | Tukang perahu dermaga selatan | 5.1.8 | depan saja |
| ☆ | Tessa | `npc_ch5_southern_mother` | Pengungsi dari Amberfield | 5.1.9 | depan saja |

**Amberfield**

| | NPC | ID | Peran | Story | Gambar |
|---|---|---|---|---|---|
| ★ | Bu Marga | `npc_ch5_amber_marga` | Petani, pemilik ladang yang terbakar | 5.2.1, 5.2.8, 5.8.8 | **lengkap** |
| ★ | Kees | `npc_ch5_amber_kees` | Petani Barisan Sabit | 5.2.2, 5.2.9, 5.8.1 | **lengkap** |
| ★ | Pak Joren | `npc_ch5_amber_joren` | Penggiling, penjaga kincir | 5.2.5 | **lengkap** |
| ★ | Bu Sella | `npc_ch5_amber_sella` | Gembala, ibu Pim | 5.2.3 | **lengkap** |
| ★ | Pim | `npc_ch5_amber_pim` | Anak Bu Sella | 5.2.3 | **lengkap** |
| ★ | Baron Crane | `npc_ch5_baron_crane` | Ketua Liga Tuan Tanah | 5.2.6, 5.2.7 | **lengkap** |
| ☆ | Penjaga Liga | `npc_ch5_amber_guard` | Penjaga bayaran | 5.2.4 | **lengkap** |
| ☆ | Tuan Veldt | `npc_ch5_amber_landowner` | Tuan tanah | 5.2.6 | **lengkap** |
| ☆ | Nyonya Brill | `npc_ch5_amber_landlady` | Tuan tanah | 5.2.6 | **lengkap** |

**Willowmere**

| | NPC | ID | Peran | Story | Gambar |
|---|---|---|---|---|---|
| ★ | Pak Birger | `npc_ch5_willow_birger` | Kepala nelayan | 5.3.1, 5.3.6, 5.3.8, 5.8.8 | **lengkap** |
| ★ | Halvar | `npc_ch5_willow_halvar` | Nelayan | 5.3.1, 5.3.6 | **lengkap** |
| ★ | Nils | `npc_ch5_willow_nils` | Anak danau | 5.3.3 | **lengkap** |
| ★ | Tove | `npc_ch5_willow_tove` | Murid Maelis | 5.3.8 | **lengkap** |
| ☆ | Ida | `npc_ch5_willow_ida` | Murid Maelis | 5.3.8 | **lengkap** |
| ☆ | Pak Sten | `npc_ch5_willow_sten` | Pembuat jaring | 5.3.8 | **lengkap** |
| ☆ | Bu Ragna | `npc_ch5_willow_ragna` | Penyeberang danau | 5.3.8 | **lengkap** |
| ☆ | Nenek Alva | `npc_ch5_willow_alva` | Peramu | 5.3.8 | **lengkap** |
| ☆ | Pak Jorun | `npc_ch5_willow_jorun` | Tukang kendi | 5.3.8 | **lengkap** |

**Dustmarch**

| | NPC | ID | Peran | Story | Gambar |
|---|---|---|---|---|---|
| ★ | Pak Idris | `npc_ch5_dust_idris` | Kepala kafilah | 5.4.1, 5.4.2, 5.4.9 | **lengkap** |
| ★ | Tarek | `npc_ch5_dust_tarek` | Penjaga sumur | 5.4.2, 5.8.8 | **lengkap** |
| ★ | Nenek Safiya | `npc_ch5_dust_safiya` | Penghitung ember | 5.4.3 | **lengkap** |
| ★ | Yusra | `npc_ch5_dust_yusra` | Cucu Nenek Safiya | 5.4.3 | **lengkap** |

**Cinderhold**

| | NPC | ID | Peran | Story | Gambar |
|---|---|---|---|---|---|
| ★ | Brokk | `npc_ch5_cinder_brokk` | Pemimpin para pemogok | 5.5.1, 5.5.2, 5.5.4, 5.5.5, 5.5.7, 5.5.9, 5.8.8 | **lengkap** |
| ★ | Tetua Haldis | `npc_ch5_cinder_haldis` | Tetua Cinderhold | 5.5.2, 5.5.6 | **lengkap** |
| ★ | Gudrik | `npc_ch5_cinder_gudrik` | Pandai besi tua | 5.5.3 | **lengkap** |
| ★ | Letnan Kessel | `npc_ch5_cinder_kessel` | Perwira Marsekal Drace | 5.5.4 | **lengkap** |
| ☆ | Hilda | `npc_ch5_cinder_hilda` | Pembunyi lonceng | 5.5.4, 5.5.8 | **lengkap** |
| ☆ | Runa | `npc_ch5_cinder_runa` | Pembuat kendi | 5.5.4 | **lengkap** |
| ☆ | Stig | `npc_ch5_cinder_stig` | Juru masak | 5.5.4 | **lengkap** |

**Deepanvil**

| | NPC | ID | Peran | Story | Gambar |
|---|---|---|---|---|---|
| ★ | Thane Morgrund | `npc_ch5_deep_morgrund` | Thane tertua Deepanvil | 5.6.1, 5.6.2, 5.6.6 | depan saja |
| ★ | Sif | `npc_ch5_deep_sif` | Thane termuda | 5.6.9 (tampil, tanpa dialog) | depan saja |
| ★ | Thane Ulfa | `npc_ch5_deep_ulfa` | Thane klan penempa | 5.6.2, 5.6.6, 5.6.9, 5.7.4, 5.7.9, 5.8.8 | depan saja |
| ★ | Thane Sunniva | `npc_ch5_deep_sunniva` | Thane klan pencatat | 5.6.2 | depan saja |
| ★ | Thane Kettil | `npc_ch5_deep_kettil` | Thane klan penggali | 5.6.6 | depan saja |
| ★ | Thane Borek | `npc_ch5_deep_borek` | Thane klan lumbung | 5.6.2, 5.6.6, 5.6.9 | depan saja |
| ★ | Thane Torvald | `npc_ch5_deep_torvald` | Thane klan penjaga batu | 5.6.2, 5.6.6 | depan saja |
| ★ | Tikk | `npc_ch5_deep_tikk` | Utusan Kobold penagih sewa | 5.6.3 | depan saja |
| ☆ | Arnora | `npc_ch5_deep_arnora` | Juru tulis lorong | 5.6.3 | **belum** |
| ☆ | Nenek Solveig | `npc_ch5_deep_solveig` | Penyanyi tertua | 5.6.5 | depan saja |
| ☆ | Runa | `npc_ch5_deep_runolf` | Pemahat batu janji | 5.6.8 | depan saja |

**Palmreach**

| | NPC | ID | Peran | Story | Gambar |
|---|---|---|---|---|---|
| ★ | Syahbandar Lucan | `npc_ch5_palm_lucan` | Syahbandar Palmreach | 5.7.1, 5.7.2, 5.7.9, 5.8.8 | depan saja |
| ★ | Kakek Ormond | `npc_ch5_palm_ormond` | Penjaga mercusuar | 5.7.3 | depan saja |
| ★ | Emil | `npc_ch5_palm_emil` | Prajurit yang meletakkan senjata | 5.7.5 | depan saja |
| ★ | Tilda | `npc_ch5_palm_tilda` | Penjual tali | 5.7.8 | depan saja |
| ★ | Bosco | `npc_ch5_palm_bosco` | Petani tomat | 5.7.8 | depan saja |
| ★ | Pak Mako | `npc_ch5_palm_mako` | Pelaut tua | 5.7.8 | depan saja |
| ☆ | Prajurit Dermaga | `npc_ch5_palm_marine` | Prajurit armada Drusk | 5.7.2 | depan saja |

**Ravenholt**

| | NPC | ID | Peran | Story | Gambar |
|---|---|---|---|---|---|
| ★ | Wendel | `npc_ch5_raven_wendel` | Tukang lampu | 5.8.1, 5.8.9 | depan saja |
| ★ | Kakek Gohan | `npc_ch5_raven_gisela` | Penjaga gagak pos | 5.8.4, 5.8.5 | depan saja |
| ★ | Pak Albrecht | `npc_ch5_raven_bookbinder` | Penjilid buku | 5.8.3 | depan saja |
| ★ | Bu Rosamund | `npc_ch5_raven_tailor` | Penjahit | 5.8.8 | depan saja |
| ☆ | Prajurit Ravenholt | `npc_ch5_raven_soldier` | Prajurit pendudukan | 5.8.4 | **belum** |

## Cara pakai

1. Lampirkan `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg` sebagai acuan gaya dan kisi, lalu pakai prompt NPC-nya. Rasio 4:3, mis. 2304x1728, simpan `.jpeg`.
2. Untuk empat arah lain, lampirkan hasil langkah 1 dan pakai prompt **Arah lain** di bawah prompt depan NPC itu (satu prompt = satu gambar). Arah kanan dicerminkan oleh game.

48 NPC baru punya gambar depan, dan masing-masing punya empat prompt arah yang ditulis menurut gambar depannya, termasuk letak barang di sisi dekat, sisi jauh, dan punggung. NPC lain dibuatkan gambar depannya dulu, lalu memakai prompt umum di [Empat arah lain](#empat-arah-lain).

Lewat OpenRouter: `python tools/openrouter_ch5_npcs.py --star --directions frontleft left backleft back` (★ saja; ganti `--star` dengan `--story` untuk ★ dan ☆, dan tambahkan `--dry-run` untuk melihat daftarnya tanpa biaya).

**Mulai dari yang bertanda ★**, lalu ☆ (lihat [Daftar NPC cerita](#daftar-npc-cerita)). Mereka berbicara di cerita dan paling sering terlihat. Warga lain bisa menyusul.

Buat keempat arah satu NPC sekaligus: selama belum ada satu pun, game menghitung arah lainnya dari gambar depan, tetapi begitu ada satu gambar arah, arah yang belum ada hanya meminjam gambar terdekat.

| Bangsa | Tinggi di sel | Catatan |
|---|---|---|
| Manusia | 85% | |
| Dwarf | 68% | Badan pendek dan lebar, kepala utuh |
| Anak manusia | 62% | |
| Kobold | 58% | Lampirkan juga `assets/references/ch4/race_kobold.jpeg` untuk bentuk badan |
| Anak Dwarf | 52% | Tanpa jenggot |

Warna hijau di versi sementara diganti dengan warna lain di sini, karena hijau dihapus bersama latarnya.

## Meridian Gate

Ciri kota (sudah termasuk di prompt warganya): border town between Central and the South: practical wool and leather, travel-worn cloaks, slate blue and brick red.

| | NPC | ID | Peran | Bangsa |
|---|---|---|---|---|
|  | Bu Henrike | `npc_ch5_gate_smith` | Pandai besi gerbang | manusia |
| ★ ✔ | Wil | `npc_ch5_gate_wil` | Penjaga gerbang selatan | manusia |
| ☆ ✔ | Jonas | `npc_ch5_gate_jonas` | Penjaga dermaga | manusia |
| ☆ ✔ | Perla | `npc_ch5_gate_perla` | Penjaga jalan utara | manusia |
| ☆ | Dirk | `npc_ch5_gate_dirk` | Penjaga gerbang timur | manusia |
| ☆ | Kopral Enno | `npc_ch5_gate_jailer` | Penjaga pos | manusia |
| ☆ | Pak Anselm | `npc_ch5_gate_anselm` | Petani dari Amberfield | manusia |
| ★ ✔ | Bu Doria | `npc_ch5_gate_doria` | Ibu dua anak dari Amberfield | manusia |
| ☆ | Kakek Rufus | `npc_ch5_gate_rufus` | Pemain terompet tua | manusia |
| ☆ | Pak Merrit | `npc_ch5_gate_boatman` | Tukang perahu dermaga selatan | manusia |
| ★ ✔ | Pak Dario | `npc_ch5_southern_merchant` | Pedagang yang lolos dari Selatan | manusia |
| ☆ | Tessa | `npc_ch5_southern_mother` | Pengungsi dari Amberfield | manusia |
|  | Pengungsi Selatan | `npc_ch5_southern_refugee` | Pengungsi dari balik gerbang | manusia |
|  | Pak Otto | `npc_ch5_gate_tollkeeper` | Pensiunan penarik cukai | manusia |
|  | Bu Liesel | `npc_ch5_gate_seamster` | Penjahit | manusia |
|  | Pak Harun | `npc_ch5_gate_drover` | Penggiring sapi | manusia |
|  | Bu Agatha | `npc_ch5_gate_teacher` | Guru sekolah perbatasan | manusia |
|  | Pak Bastian | `npc_ch5_gate_brewer` | Pembuat minuman jahe | manusia |

### Bu Henrike (`npc_ch5_gate_smith`)

Simpan → `assets/sprites/npc_ch5_gate_smith_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a broad-shouldered woman of 45, short auburn hair under a soot-stained headband, strong bare forearms. Wearing brick-red work shirt with rolled sleeves, thick dark leather apron, heavy boots. Regional style of the town: border town between Central and the South: practical wool and leather, travel-worn cloaks, slate blue and brick red. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #7A3A2C brick red, #4A3428 leather, #8E929C iron.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_gate_smith_overworld_sheet`)

**frontleft** → simpan `npc_ch5_gate_smith_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: broad woman, short auburn hair, dark headband, brick-red shirt with rolled sleeves, thick leather apron, brown gloves.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_gate_smith_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: broad woman, short auburn hair, dark headband, brick-red shirt with rolled sleeves, thick leather apron, brown gloves.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_gate_smith_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: broad woman, short auburn hair, dark headband, brick-red shirt with rolled sleeves, thick leather apron, brown gloves.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
BACK: headband knot over the short auburn hair, crossed apron straps on the red shirt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_gate_smith_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: broad woman, short auburn hair, dark headband, brick-red shirt with rolled sleeves, thick leather apron, brown gloves.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
BACK: headband knot over the short auburn hair, crossed apron straps on the red shirt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Dirk (`npc_ch5_gate_dirk`) ☆

Seragamnya sama dengan Wil (`npc_ch5_gate_wil`); lampirkan juga gambar itu bila sudah jadi.

Simpan → `assets/sprites/npc_ch5_gate_dirk_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a tired gate guard of 35, short brown beard, heavy eyelids, stocky. Wearing blue-grey tabard over chain mail, dented iron shoulder guard, wedding ring on a cord. Regional style of the town: border town between Central and the South: practical wool and leather, travel-worn cloaks, slate blue and brick red. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #44587E blue, #8A8E98 steel, #5A4030 leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_gate_dirk_overworld_sheet`)

**frontleft** → simpan `npc_ch5_gate_dirk_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: guard, short brown hair and beard, brick-red scarf, blue tabard over chain mail, brown gloves.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: dented iron shoulder guard.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_gate_dirk_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: guard, short brown hair and beard, brick-red scarf, blue tabard over chain mail, brown gloves.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: dented iron shoulder guard.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_gate_dirk_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: guard, short brown hair and beard, brick-red scarf, blue tabard over chain mail, brown gloves.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: dented iron shoulder guard.
BACK: short brown hair, red scarf around the neck, blue tabard back, the strap of the shoulder guard.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_gate_dirk_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: guard, short brown hair and beard, brick-red scarf, blue tabard over chain mail, brown gloves.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: dented iron shoulder guard.
BACK: short brown hair, red scarf around the neck, blue tabard back, the strap of the shoulder guard.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Kopral Enno (`npc_ch5_gate_jailer`) ☆

Simpan → `assets/sprites/npc_ch5_gate_jailer_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a sleepy round-faced corporal of 40, thin moustache, untidy dark hair. Wearing dark indigo uniform coat buttoned wrong, a large ring of keys at the belt. Regional style of the town: border town between Central and the South: practical wool and leather, travel-worn cloaks, slate blue and brick red. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #3C4468 indigo, #B8923C brass, #2E2E38 black.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_gate_jailer_overworld_sheet`)

**frontleft** → simpan `npc_ch5_gate_jailer_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: corporal, untidy black hair, thin moustache, dark indigo uniform coat, blue and red scarf.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: large ring of keys at the belt and the scarf end.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_gate_jailer_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: corporal, untidy black hair, thin moustache, dark indigo uniform coat, blue and red scarf.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: large ring of keys at the belt and the scarf end.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_gate_jailer_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: corporal, untidy black hair, thin moustache, dark indigo uniform coat, blue and red scarf.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: large ring of keys at the belt and the scarf end.
BACK: untidy black hair, scarf around the neck, plain indigo coat back with a centre vent.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_gate_jailer_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: corporal, untidy black hair, thin moustache, dark indigo uniform coat, blue and red scarf.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: large ring of keys at the belt and the scarf end.
BACK: untidy black hair, scarf around the neck, plain indigo coat back with a centre vent.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Pak Anselm (`npc_ch5_gate_anselm`) ☆

Simpan → `assets/sprites/npc_ch5_gate_anselm_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a gentle farmer of 52, sunburnt face, bushy straw-coloured moustache. Wearing ochre work shirt, brown suspenders, a badly flattened straw hat. Regional style of the town: border town between Central and the South: practical wool and leather, travel-worn cloaks, slate blue and brick red. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #B47A34 ochre, #D8BC74 straw, #6A4A30 brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_gate_anselm_overworld_sheet`)

**frontleft** → simpan `npc_ch5_gate_anselm_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: farmer, battered straw hat, bushy blond moustache, ochre shirt, blue scarf, brown trousers.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: the hanging end of the blue scarf.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_gate_anselm_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: farmer, battered straw hat, bushy blond moustache, ochre shirt, blue scarf, brown trousers.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: the hanging end of the blue scarf.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_gate_anselm_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: farmer, battered straw hat, bushy blond moustache, ochre shirt, blue scarf, brown trousers.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: the hanging end of the blue scarf.
BACK: straw-blond hair under the hat brim, brown suspenders in a Y shape on the ochre shirt back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_gate_anselm_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: farmer, battered straw hat, bushy blond moustache, ochre shirt, blue scarf, brown trousers.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: the hanging end of the blue scarf.
BACK: straw-blond hair under the hat brim, brown suspenders in a Y shape on the ochre shirt back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Kakek Rufus (`npc_ch5_gate_rufus`) ☆

Simpan → `assets/sprites/npc_ch5_gate_rufus_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a merry old man of 74, bald crown with white tufts, big white moustache. Wearing rust-red band jacket with worn gold braid, a small dented brass trumpet hanging on a cord at the hip. Regional style of the town: border town between Central and the South: practical wool and leather, travel-worn cloaks, slate blue and brick red. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #A4542E rust, #C8963C brass, #E8E4DC white.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_gate_rufus_overworld_sheet`)

**frontleft** → simpan `npc_ch5_gate_rufus_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old man, bald crown with white tufts, round glasses, white moustache, blue scarf, rust-red band jacket with gold braid.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: small brass trumpet hanging at the hip.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_gate_rufus_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old man, bald crown with white tufts, round glasses, white moustache, blue scarf, rust-red band jacket with gold braid.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: small brass trumpet hanging at the hip.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_gate_rufus_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old man, bald crown with white tufts, round glasses, white moustache, blue scarf, rust-red band jacket with gold braid.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: small brass trumpet hanging at the hip.
BACK: bald crown with white tufts at the sides, blue scarf, trumpet cord running diagonally over the rust-red jacket back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_gate_rufus_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old man, bald crown with white tufts, round glasses, white moustache, blue scarf, rust-red band jacket with gold braid.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: small brass trumpet hanging at the hip.
BACK: bald crown with white tufts at the sides, blue scarf, trumpet cord running diagonally over the rust-red jacket back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Pak Merrit (`npc_ch5_gate_boatman`) ☆

Simpan → `assets/sprites/npc_ch5_gate_boatman_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a weathered river boatman of 48, short grey beard, squinting blue eyes. Wearing teal-grey oilskin vest over a knitted cream sweater, flat dark cap, bare forearms. Regional style of the town: border town between Central and the South: practical wool and leather, travel-worn cloaks, slate blue and brick red. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #3C6E74 teal grey, #E0D4B8 cream, #3A3A42 charcoal.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_gate_boatman_overworld_sheet`)

**frontleft** → simpan `npc_ch5_gate_boatman_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: boatman, dark flat cap, short grey beard, teal vest over a cream sweater, brick-red trousers.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_gate_boatman_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: boatman, dark flat cap, short grey beard, teal vest over a cream sweater, brick-red trousers.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_gate_boatman_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: boatman, dark flat cap, short grey beard, teal vest over a cream sweater, brick-red trousers.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
BACK: grey hair under the flat cap, plain teal vest back, rolled sweater sleeves.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_gate_boatman_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: boatman, dark flat cap, short grey beard, teal vest over a cream sweater, brick-red trousers.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
BACK: grey hair under the flat cap, plain teal vest back, rolled sweater sleeves.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Tessa (`npc_ch5_southern_mother`) ☆

Simpan → `assets/sprites/npc_ch5_southern_mother_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: an exhausted refugee woman of 30, tangled auburn hair, soot on one cheek. Wearing burnt-orange wool dress with a singed hem, grey blanket around the shoulders. Regional style of the town: border town between Central and the South: practical wool and leather, travel-worn cloaks, slate blue and brick red. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #B0502E burnt orange, #8E8C8C grey, #5A3C2C brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_southern_mother_overworld_sheet`)

**frontleft** → simpan `npc_ch5_southern_mother_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: woman, tangled auburn hair, soot on one cheek, grey blanket around the shoulders, burnt-orange dress.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: the hanging end of the grey blanket.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_southern_mother_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: woman, tangled auburn hair, soot on one cheek, grey blanket around the shoulders, burnt-orange dress.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: the hanging end of the grey blanket.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_southern_mother_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: woman, tangled auburn hair, soot on one cheek, grey blanket around the shoulders, burnt-orange dress.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: the hanging end of the grey blanket.
BACK: tangled auburn hair, the grey blanket covering the shoulders and upper back, singed dress hem.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_southern_mother_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: woman, tangled auburn hair, soot on one cheek, grey blanket around the shoulders, burnt-orange dress.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: the hanging end of the grey blanket.
BACK: tangled auburn hair, the grey blanket covering the shoulders and upper back, singed dress hem.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Pengungsi Selatan (`npc_ch5_southern_refugee`)

Simpan → `assets/sprites/npc_ch5_southern_refugee_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a thin young refugee man of 25, messy brown hair, hollow cheeks. Wearing dusty golden-brown tunic, torn trousers, a small bundle tied on the back. Regional style of the town: border town between Central and the South: practical wool and leather, travel-worn cloaks, slate blue and brick red. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #C08A3C gold brown, #7A5C40 brown, #A8A094 dust.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_southern_refugee_overworld_sheet`)

**frontleft** → simpan `npc_ch5_southern_refugee_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: thin young man, messy brown hair, golden-brown tunic, slate-blue cloak, red sash.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_southern_refugee_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: thin young man, messy brown hair, golden-brown tunic, slate-blue cloak, red sash.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_southern_refugee_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: thin young man, messy brown hair, golden-brown tunic, slate-blue cloak, red sash.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
BACK: messy brown hair, the small bedroll bundle tied high on the back over the slate-blue cloak.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_southern_refugee_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: thin young man, messy brown hair, golden-brown tunic, slate-blue cloak, red sash.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
BACK: messy brown hair, the small bedroll bundle tied high on the back over the slate-blue cloak.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Pak Otto (`npc_ch5_gate_tollkeeper`)

Simpan → `assets/sprites/npc_ch5_gate_tollkeeper_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a retired toll collector of 66, neat white side whiskers, upright posture. Wearing navy-grey long coat with polished buttons, a stamp pouch at the belt. Regional style of the town: border town between Central and the South: practical wool and leather, travel-worn cloaks, slate blue and brick red. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #4A5478 navy grey, #C8CCD4 silver, #3A2E2A dark brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_gate_tollkeeper_overworld_sheet`)

**frontleft** → simpan `npc_ch5_gate_tollkeeper_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old man, neat white hair and side whiskers, glasses, blue scarf, long navy-grey coat.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: stamp pouch at the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_gate_tollkeeper_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old man, neat white hair and side whiskers, glasses, blue scarf, long navy-grey coat.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: stamp pouch at the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_gate_tollkeeper_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old man, neat white hair and side whiskers, glasses, blue scarf, long navy-grey coat.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: stamp pouch at the belt.
BACK: neat white hair, blue scarf, long navy-grey coat back with a centre vent and two buttons.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_gate_tollkeeper_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old man, neat white hair and side whiskers, glasses, blue scarf, long navy-grey coat.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: stamp pouch at the belt.
BACK: neat white hair, blue scarf, long navy-grey coat back with a centre vent and two buttons.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Bu Liesel (`npc_ch5_gate_seamster`)

Simpan → `assets/sprites/npc_ch5_gate_seamster_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a quick-eyed seamstress of 42, dark blond hair pinned up with needles. Wearing mauve dress, black bodice, a measuring tape around the neck, a pincushion on the wrist. Regional style of the town: border town between Central and the South: practical wool and leather, travel-worn cloaks, slate blue and brick red. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #8C4E7E mauve, #2E2A32 black, #E0D0A0 tape.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_gate_seamster_overworld_sheet`)

**frontleft** → simpan `npc_ch5_gate_seamster_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: woman with glasses, dark blond hair pinned up with needles, mauve dress, black bodice, red shawl.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: red pincushion on the wrist.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_gate_seamster_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: woman with glasses, dark blond hair pinned up with needles, mauve dress, black bodice, red shawl.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: red pincushion on the wrist.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_gate_seamster_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: woman with glasses, dark blond hair pinned up with needles, mauve dress, black bodice, red shawl.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: red pincushion on the wrist.
BACK: pinned-up hair with the needles sticking out, red shawl over the shoulders, laced black bodice back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_gate_seamster_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: woman with glasses, dark blond hair pinned up with needles, mauve dress, black bodice, red shawl.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: red pincushion on the wrist.
BACK: pinned-up hair with the needles sticking out, red shawl over the shoulders, laced black bodice back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Pak Harun (`npc_ch5_gate_drover`)

Simpan → `assets/sprites/npc_ch5_gate_drover_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a sturdy cattle drover of 50, leathery skin, long grey-brown hair tied back. Wearing brown hide coat, wide belt with a cow bell, muddy tall boots. Regional style of the town: border town between Central and the South: practical wool and leather, travel-worn cloaks, slate blue and brick red. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #8A5630 hide brown, #C8963C bell brass, #D8CCB0 cream.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_gate_drover_overworld_sheet`)

**frontleft** → simpan `npc_ch5_gate_drover_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: sturdy man, long grey-brown hair tied back, brown hide coat, brick-red trousers, tall boots.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: small cow bell on the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_gate_drover_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: sturdy man, long grey-brown hair tied back, brown hide coat, brick-red trousers, tall boots.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: small cow bell on the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_gate_drover_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: sturdy man, long grey-brown hair tied back, brown hide coat, brick-red trousers, tall boots.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: small cow bell on the belt.
BACK: the tied-back ponytail, long brown hide coat back with a centre vent.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_gate_drover_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: sturdy man, long grey-brown hair tied back, brown hide coat, brick-red trousers, tall boots.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: small cow bell on the belt.
BACK: the tied-back ponytail, long brown hide coat back with a centre vent.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Bu Agatha (`npc_ch5_gate_teacher`)

Simpan → `assets/sprites/npc_ch5_gate_teacher_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a strict but kind schoolteacher of 58, silver hair in a tight bun, half-moon glasses. Wearing dark violet high-collared dress, white cuffs, chalk dust on the sleeves. Regional style of the town: border town between Central and the South: practical wool and leather, travel-worn cloaks, slate blue and brick red. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #5E4A7E violet, #ECE8E0 white, #C8CCD4 silver.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_gate_teacher_overworld_sheet`)

**frontleft** → simpan `npc_ch5_gate_teacher_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old woman, silver hair in a tight bun, half-moon glasses, blue shoulder cape, dark violet dress, white cuffs.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: brown pouch on the belt; on the far side, partly hidden by the body: brown pouch on the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_gate_teacher_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old woman, silver hair in a tight bun, half-moon glasses, blue shoulder cape, dark violet dress, white cuffs.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: brown pouch on the belt; on the far side, mostly hidden by the body: brown pouch on the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_gate_teacher_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old woman, silver hair in a tight bun, half-moon glasses, blue shoulder cape, dark violet dress, white cuffs.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: brown pouch on the belt; on the far side, mostly hidden by the body: brown pouch on the belt.
BACK: the tight silver bun, the blue cape over the shoulders, violet dress.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_gate_teacher_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old woman, silver hair in a tight bun, half-moon glasses, blue shoulder cape, dark violet dress, white cuffs.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: brown pouch on the belt; at the RIGHT of the image: brown pouch on the belt.
BACK: the tight silver bun, the blue cape over the shoulders, violet dress.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Pak Bastian (`npc_ch5_gate_brewer`)

Simpan → `assets/sprites/npc_ch5_gate_brewer_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a jolly ginger-beer brewer of 47, red nose, thick brown sideburns, round belly. Wearing mustard waistcoat, rolled white sleeves, damp leather apron. Regional style of the town: border town between Central and the South: practical wool and leather, travel-worn cloaks, slate blue and brick red. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #9A7434 mustard, #ECE4D4 white, #5A3C2A leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_gate_brewer_overworld_sheet`)

**frontleft** → simpan `npc_ch5_gate_brewer_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: jolly man, curly red-brown hair and sideburns, round belly, white shirt, leather apron, long blue-grey cloak.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_gate_brewer_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: jolly man, curly red-brown hair and sideburns, round belly, white shirt, leather apron, long blue-grey cloak.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_gate_brewer_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: jolly man, curly red-brown hair and sideburns, round belly, white shirt, leather apron, long blue-grey cloak.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
BACK: curly hair, the long blue-grey cloak covering the whole back down to the calves.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_gate_brewer_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: jolly man, curly red-brown hair and sideburns, round belly, white shirt, leather apron, long blue-grey cloak.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
BACK: curly hair, the long blue-grey cloak covering the whole back down to the calves.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

## Amberfield

Ciri kota (sudah termasuk di prompt warganya): golden wheat country: straw hats, linen, earth colours, sun-browned skin, a few singed or patched garments.

| | NPC | ID | Peran | Bangsa |
|---|---|---|---|---|
| ★ ✔ | Bu Marga | `npc_ch5_amber_marga` | Petani, pemilik ladang yang terbakar | manusia |
| ★ ✔ | Kees | `npc_ch5_amber_kees` | Petani Barisan Sabit | manusia |
| ★ ✔ | Pak Joren | `npc_ch5_amber_joren` | Penggiling, penjaga kincir | manusia |
| ★ ✔ | Bu Sella | `npc_ch5_amber_sella` | Gembala, ibu Pim | manusia |
| ★ ✔ | Pim | `npc_ch5_amber_pim` | Anak Bu Sella | anak |
|  | Petani Barisan Sabit | `npc_ch5_amber_farmer` | Petani | manusia |
| ✔ | Femke | `npc_ch5_amber_femke` | Putri Pak Joren | manusia |
| ✔ | Kakek Baltus | `npc_ch5_amber_baltus` | Ayah Bu Marga | manusia |
| ✔ | Pak Tilman | `npc_ch5_amber_tilman` | Tukang atap | manusia |
| ✔ | Nenek Ottil | `npc_ch5_amber_ottil` | Peternak lebah | manusia |
| ✔ | Pak Hanno | `npc_ch5_amber_hanno` | Suami Bu Sella | manusia |
| ☆ ✔ | Penjaga Liga | `npc_ch5_amber_guard` | Penjaga bayaran | manusia |
| ✔ | Penjaga Liga | `npc_ch5_amber_guard_tall` | Penjaga bayaran | manusia |
| ★ ✔ | Baron Crane | `npc_ch5_baron_crane` | Ketua Liga Tuan Tanah | manusia |
| ☆ ✔ | Tuan Veldt | `npc_ch5_amber_landowner` | Tuan tanah | manusia |
| ☆ ✔ | Nyonya Brill | `npc_ch5_amber_landlady` | Tuan tanah | manusia |

### Petani Barisan Sabit (`npc_ch5_amber_farmer`)

Simpan → `assets/sprites/npc_ch5_amber_farmer_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a strong field worker of 40, short brown beard, sunburnt neck. Wearing dark orange linen shirt, straw hat, rope belt, leather shin guards made for harvest work. Regional style of the town: golden wheat country: straw hats, linen, earth colours, sun-browned skin, a few singed or patched garments. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #A8702E orange, #D8BC74 straw, #5A4030 brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_amber_farmer_overworld_sheet`)

**frontleft** → simpan `npc_ch5_amber_farmer_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: strong man, wide straw hat, short brown beard, orange-brown shirt, rope belt, brown gloves and trousers.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: loose end of the rope belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_amber_farmer_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: strong man, wide straw hat, short brown beard, orange-brown shirt, rope belt, brown gloves and trousers.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: loose end of the rope belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_amber_farmer_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: strong man, wide straw hat, short brown beard, orange-brown shirt, rope belt, brown gloves and trousers.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: loose end of the rope belt.
BACK: short brown hair under the hat brim, plain shirt back, rope belt going all the way round.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_amber_farmer_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: strong man, wide straw hat, short brown beard, orange-brown shirt, rope belt, brown gloves and trousers.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: loose end of the rope belt.
BACK: short brown hair under the hat brim, plain shirt back, rope belt going all the way round.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

## Willowmere

Ciri kota (sudah termasuk di prompt warganya): quiet lake village on stilts: grey-blue wool, reed weaving, fishing net details, damp hems.

| | NPC | ID | Peran | Bangsa |
|---|---|---|---|---|
| ★ ✔ | Pak Birger | `npc_ch5_willow_birger` | Kepala nelayan | manusia |
| ★ ✔ | Halvar | `npc_ch5_willow_halvar` | Nelayan | manusia |
| ★ ✔ | Nils | `npc_ch5_willow_nils` | Anak danau | anak |
| ★ ✔ | Tove | `npc_ch5_willow_tove` | Murid Maelis | anak |
| ☆ ✔ | Ida | `npc_ch5_willow_ida` | Murid Maelis | anak |
| ☆ ✔ | Pak Sten | `npc_ch5_willow_sten` | Pembuat jaring | manusia |
| ☆ ✔ | Bu Ragna | `npc_ch5_willow_ragna` | Penyeberang danau | manusia |
| ☆ ✔ | Nenek Alva | `npc_ch5_willow_alva` | Peramu | manusia |
| ☆ ✔ | Pak Jorun | `npc_ch5_willow_jorun` | Tukang kendi | manusia |
| ✔ | Bu Linde | `npc_ch5_willow_linde` | Penganyam alang-alang | manusia |

## Dustmarch

Ciri kota (sudah termasuk di prompt warganya): desert tent city: loose layered robes, head wraps, tanned to dark brown skin, colourful sashes, sand on the hems.

| | NPC | ID | Peran | Bangsa |
|---|---|---|---|---|
| ★ ✔ | Pak Idris | `npc_ch5_dust_idris` | Kepala kafilah | manusia |
| ★ ✔ | Tarek | `npc_ch5_dust_tarek` | Penjaga sumur | manusia |
| ✔ | Basim | `npc_ch5_dust_basim` | Penjaga sumur | manusia |
| ★ ✔ | Nenek Safiya | `npc_ch5_dust_safiya` | Penghitung ember | manusia |
| ★ ✔ | Yusra | `npc_ch5_dust_yusra` | Cucu Nenek Safiya | anak |
|  | Penjaga Tenda | `npc_ch5_dust_guard` | Penjaga bayaran | manusia |
| ✔ | Bu Zaina | `npc_ch5_dust_zaina` | Penenun tenda | manusia |
| ✔ | Pak Rashid | `npc_ch5_dust_rashid` | Pencelup kain | manusia |
| ✔ | Pak Yazid | `npc_ch5_dust_yazid` | Penggembala unta | manusia |
| ✔ | Umar | `npc_ch5_dust_umar` | Pengangkut air | manusia |
| ✔ | Kakek Harun | `npc_ch5_dust_harun` | Pencerita | manusia |

### Penjaga Tenda (`npc_ch5_dust_guard`)

Simpan → `assets/sprites/npc_ch5_dust_guard_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a silent hired tent guard of 35, face half covered by a grey wrap, hard eyes. Wearing grey desert armour of quilted cloth, dark sash, curved dagger sheathed at the belt. Regional style of the town: desert tent city: loose layered robes, head wraps, tanned to dark brown skin, colourful sashes, sand on the hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #5A5A66 grey, #2E2A2E black, #B8A078 sand.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_dust_guard_overworld_sheet`)

**frontleft** → simpan `npc_ch5_dust_guard_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: guard, grey turban and grey face wrap leaving only the eyes free, grey quilted desert armour.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the far side, partly hidden by the body: curved dagger sheathed at the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_dust_guard_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: guard, grey turban and grey face wrap leaving only the eyes free, grey quilted desert armour.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the far side, mostly hidden by the body: curved dagger sheathed at the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_dust_guard_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: guard, grey turban and grey face wrap leaving only the eyes free, grey quilted desert armour.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the far side, mostly hidden by the body: curved dagger sheathed at the belt.
BACK: turban and the wrap wound around the neck, quilted armour back, dark sash knot.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_dust_guard_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: guard, grey turban and grey face wrap leaving only the eyes free, grey quilted desert armour.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the RIGHT of the image: curved dagger sheathed at the belt.
BACK: turban and the wrap wound around the neck, quilted armour back, dark sash knot.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

## Cinderhold

Ciri kota (sudah termasuk di prompt warganya): Dwarf forge city on a volcano: soot, thick leather, copper rivets, ember red and iron grey, singed hems.

| | NPC | ID | Peran | Bangsa |
|---|---|---|---|---|
|  | Ylva | `npc_ch5_cinder_smith` | Pandai besi | Dwarf |
| ★ ✔ | Brokk | `npc_ch5_cinder_brokk` | Pemimpin para pemogok | Dwarf |
| ★ ✔ | Tetua Haldis | `npc_ch5_cinder_haldis` | Tetua Cinderhold | Dwarf |
| ★ ✔ | Gudrik | `npc_ch5_cinder_gudrik` | Pandai besi tua | Dwarf |
| ☆ ✔ | Hilda | `npc_ch5_cinder_hilda` | Pembunyi lonceng | Dwarf |
| ✔ | Odd | `npc_ch5_cinder_odd` | Pekerja tungku | Dwarf |
| ☆ ✔ | Runa | `npc_ch5_cinder_runa` | Pembuat kendi | Dwarf |
| ✔ | Embla | `npc_ch5_cinder_embla` | Bidan | Dwarf |
| ☆ ✔ | Stig | `npc_ch5_cinder_stig` | Juru masak | Dwarf |
| ✔ | Pemogok | `npc_ch5_cinder_striker` | Pandai besi yang mogok | Dwarf |
|  | Juru Api | `npc_ch5_cinder_stoker` | Penjaga tungku yang mogok | Dwarf |
| ✔ | Anak Pemogok | `npc_ch5_cinder_child` | Anak pandai besi | anak Dwarf |
| ★ ✔ | Letnan Kessel | `npc_ch5_cinder_kessel` | Perwira Marsekal Drace | manusia |
|  | Prajurit Zepharion | `npc_ch5_cinder_soldier` | Prajurit Marsekal Drace | manusia |

### Ylva (`npc_ch5_cinder_smith`)

Simpan → `assets/sprites/npc_ch5_cinder_smith_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a powerful dwarf woman of 38, shaved sides, copper-red mohawk braid, burn scars on the forearms. Wearing soot-dark red sleeveless shirt, heavy leather apron, thick gloves tucked in the belt. Regional style of the town: Dwarf forge city on a volcano: soot, thick leather, copper rivets, ember red and iron grey, singed hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #7E3428 dark red, #3E3230 soot leather, #C07A44 copper.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_cinder_smith_overworld_sheet`)

**frontleft** → simpan `npc_ch5_cinder_smith_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: muscular dwarf woman, copper-red mohawk, shaved sides, soot-dark sleeveless shirt, leather apron, brown gloves.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the far side, partly hidden by the body: spare gloves in the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_cinder_smith_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: muscular dwarf woman, copper-red mohawk, shaved sides, soot-dark sleeveless shirt, leather apron, brown gloves.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the far side, mostly hidden by the body: spare gloves in the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_cinder_smith_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: muscular dwarf woman, copper-red mohawk, shaved sides, soot-dark sleeveless shirt, leather apron, brown gloves.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the far side, mostly hidden by the body: spare gloves in the belt.
BACK: the copper-red mohawk running down to the nape between shaved sides, bare upper arms, crossed apron straps.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_cinder_smith_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: muscular dwarf woman, copper-red mohawk, shaved sides, soot-dark sleeveless shirt, leather apron, brown gloves.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the RIGHT of the image: spare gloves in the belt.
BACK: the copper-red mohawk running down to the nape between shaved sides, bare upper arms, crossed apron straps.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Juru Api (`npc_ch5_cinder_stoker`)

Simpan → `assets/sprites/npc_ch5_cinder_stoker_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a striking furnace keeper dwarf man of 48, bushy grey-black beard, heavy build. Wearing blue-grey padded heat coat left open, thick gauntlets hanging from a cord. Regional style of the town: Dwarf forge city on a volcano: soot, thick leather, copper rivets, ember red and iron grey, singed hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #46566A blue grey, #3A3230 soot, #C07A44 copper.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_cinder_stoker_overworld_sheet`)

**frontleft** → simpan `npc_ch5_cinder_stoker_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: heavy dwarf man, grey-black hair and beard, long blue-grey padded coat, brown gloves.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_cinder_stoker_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: heavy dwarf man, grey-black hair and beard, long blue-grey padded coat, brown gloves.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_cinder_stoker_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: heavy dwarf man, grey-black hair and beard, long blue-grey padded coat, brown gloves.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
BACK: bushy grey-black hair, long quilted blue-grey coat back with a centre vent.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_cinder_stoker_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: heavy dwarf man, grey-black hair and beard, long blue-grey padded coat, brown gloves.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
BACK: bushy grey-black hair, long quilted blue-grey coat back with a centre vent.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Prajurit Zepharion (`npc_ch5_cinder_soldier`)

Simpan → `assets/sprites/npc_ch5_cinder_soldier_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a disciplined Zepharion soldier of 25, face shadowed by an open steel helmet. Wearing black quilted uniform with dark red trim, steel breastplate, sheathed short sword. A tall slim HUMAN, not a dwarf. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #2C2C3E black, #7A2430 dark red, #8A8E98 steel.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

## Deepanvil

Ciri kota (sudah termasuk di prompt warganya): Dwarf capital inside a mountain: carved stone jewellery, heavy wool, clan sashes, lamp-lit gold on cool grey.

| | NPC | ID | Peran | Bangsa |
|---|---|---|---|---|
|  | Eindra | `npc_ch5_deep_smith` | Pandai besi | Dwarf |
| ★ | Thane Morgrund | `npc_ch5_deep_morgrund` | Thane tertua Deepanvil | Dwarf |
| ★ | Sif | `npc_ch5_deep_sif` | Thane termuda | Dwarf |
| ★ | Thane Ulfa | `npc_ch5_deep_ulfa` | Thane klan penempa | Dwarf |
| ★ | Thane Sunniva | `npc_ch5_deep_sunniva` | Thane klan pencatat | Dwarf |
| ★ | Thane Kettil | `npc_ch5_deep_kettil` | Thane klan penggali | Dwarf |
| ★ | Thane Borek | `npc_ch5_deep_borek` | Thane klan lumbung | Dwarf |
| ★ | Thane Torvald | `npc_ch5_deep_torvald` | Thane klan penjaga batu | Dwarf |
| ★ | Tikk | `npc_ch5_deep_tikk` | Utusan Kobold penagih sewa | Kobold |
| ☆ | Arnora | `npc_ch5_deep_arnora` | Juru tulis lorong | Dwarf |
| ☆ | Nenek Solveig | `npc_ch5_deep_solveig` | Penyanyi tertua | Dwarf |
| ☆ | Runa | `npc_ch5_deep_runolf` | Pemahat batu janji | Dwarf |
|  | Ingvar | `npc_ch5_deep_lampwright` | Pembuat lampu | Dwarf |
|  | Jorund | `npc_ch5_deep_ropemaker` | Pembuat rantai | Dwarf |
|  | Hedda | `npc_ch5_deep_widow` | Ibu seorang penggali | Dwarf |
|  | Orm | `npc_ch5_deep_clerk` | Juru tulis kiriman | Dwarf |
|  | Bersi | `npc_ch5_deep_miner` | Penggali | Dwarf |
|  | Anak Deepanvil | `npc_ch5_deep_child` | Anak penggali | anak Dwarf |

### Eindra (`npc_ch5_deep_smith`)

Simpan → `assets/sprites/npc_ch5_deep_smith_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a lively master smith dwarf woman of 43, copper braids tied behind the neck. Wearing reddish-brown sleeveless jerkin, thick apron with hinge-shaped ornaments. Regional style of the town: Dwarf capital inside a mountain: carved stone jewellery, heavy wool, clan sashes, lamp-lit gold on cool grey. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #8E4C2C red brown, #8E929C iron, #3E3230 soot leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_deep_smith_overworld_sheet`)

**frontleft** → simpan `npc_ch5_deep_smith_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf woman, long copper-red hair, reddish-brown jerkin, leather apron, bare arms with wrist wraps.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_deep_smith_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf woman, long copper-red hair, reddish-brown jerkin, leather apron, bare arms with wrist wraps.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_deep_smith_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf woman, long copper-red hair, reddish-brown jerkin, leather apron, bare arms with wrist wraps.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
BACK: copper-red braids tied behind the neck, crossed apron straps.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_deep_smith_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf woman, long copper-red hair, reddish-brown jerkin, leather apron, bare arms with wrist wraps.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
BACK: copper-red braids tied behind the neck, crossed apron straps.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Thane Morgrund (`npc_ch5_deep_morgrund`) ★

Buat ini sebelum bos `boss_ch5_morgrund`: wajahnya dipakai sebagai acuan.

Simpan → `assets/sprites/npc_ch5_deep_morgrund_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a proud oldest Thane dwarf man of 91, very long white beard with gold rings, heavy brows, false warm smile, hard eyes. Wearing royal violet fur-trimmed cloak, iron crown band, gold clan chain. Regional style of the town: Dwarf capital inside a mountain: carved stone jewellery, heavy wool, clan sashes, lamp-lit gold on cool grey. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #5A4478 violet, #C8A03C gold, #ECE8E4 white.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_deep_morgrund_overworld_sheet`)

**frontleft** → simpan `npc_ch5_deep_morgrund_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: very old dwarf Thane, long white hair and beard, iron crown band, royal violet cloak with white fur trim.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_deep_morgrund_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: very old dwarf Thane, long white hair and beard, iron crown band, royal violet cloak with white fur trim.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_deep_morgrund_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: very old dwarf Thane, long white hair and beard, iron crown band, royal violet cloak with white fur trim.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
BACK: long white hair under the iron crown band, the violet cloak covering the whole back with a white fur collar and hem.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_deep_morgrund_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: very old dwarf Thane, long white hair and beard, iron crown band, royal violet cloak with white fur trim.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
BACK: long white hair under the iron crown band, the violet cloak covering the whole back with a white fur collar and hem.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Sif (`npc_ch5_deep_sif`) ★

Simpan → `assets/sprites/npc_ch5_deep_sif_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a very young female Thane of 14, short messy light-brown hair, determined face, no beard. Wearing oversized violet clan sash over a plain grey tunic, a small ceremonial hammer hung at the belt. Regional style of the town: Dwarf capital inside a mountain: carved stone jewellery, heavy wool, clan sashes, lamp-lit gold on cool grey. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #6A5092 violet, #8A8C94 grey, #C8963C gold.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_deep_sif_overworld_sheet`)

**frontleft** → simpan `npc_ch5_deep_sif_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: young dwarf girl of 14, short messy light brown hair, plain grey tunic.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: ceremonial hammer on the belt, and the violet clan sash on this shoulder; on the far side, partly hidden by the body: small pouch on the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_deep_sif_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: young dwarf girl of 14, short messy light brown hair, plain grey tunic.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: ceremonial hammer on the belt, and the violet clan sash on this shoulder; on the far side, mostly hidden by the body: small pouch on the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_deep_sif_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: young dwarf girl of 14, short messy light brown hair, plain grey tunic.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: ceremonial hammer on the belt, and the violet clan sash on this shoulder; on the far side, mostly hidden by the body: small pouch on the belt.
BACK: messy short hair, the violet sash running diagonally over the grey tunic back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_deep_sif_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: young dwarf girl of 14, short messy light brown hair, plain grey tunic.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: ceremonial hammer on the belt, and the violet clan sash on this shoulder; at the RIGHT of the image: small pouch on the belt.
BACK: messy short hair, the violet sash running diagonally over the grey tunic back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Thane Ulfa (`npc_ch5_deep_ulfa`) ★

Simpan → `assets/sprites/npc_ch5_deep_ulfa_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a fierce smith-clan Thane dwarf woman of 55, iron-grey braids, square jaw, burn scar on the neck. Wearing crimson clan coat over a chain shirt, hammer brooch, a soot-stained hammer cloth in the belt. Regional style of the town: Dwarf capital inside a mountain: carved stone jewellery, heavy wool, clan sashes, lamp-lit gold on cool grey. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #8E3440 crimson, #8A8E98 steel, #C8963C gold.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_deep_ulfa_overworld_sheet`)

**frontleft** → simpan `npc_ch5_deep_ulfa_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: fierce dwarf woman, iron-grey braids, crimson clan coat over a chain shirt, brown gloves.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: one grey braid; on the far side, partly hidden by the body: one grey braid.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_deep_ulfa_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: fierce dwarf woman, iron-grey braids, crimson clan coat over a chain shirt, brown gloves.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: one grey braid; on the far side, mostly hidden by the body: one grey braid.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_deep_ulfa_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: fierce dwarf woman, iron-grey braids, crimson clan coat over a chain shirt, brown gloves.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: one grey braid; on the far side, mostly hidden by the body: one grey braid.
BACK: swept-back iron-grey hair and the braids, crimson coat back, wide belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_deep_ulfa_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: fierce dwarf woman, iron-grey braids, crimson clan coat over a chain shirt, brown gloves.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: one grey braid; at the RIGHT of the image: one grey braid.
BACK: swept-back iron-grey hair and the braids, crimson coat back, wide belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Thane Sunniva (`npc_ch5_deep_sunniva`) ★

Simpan → `assets/sprites/npc_ch5_deep_sunniva_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a scholarly record-clan Thane dwarf woman of 68, white-blond braids, tiny spectacles. Wearing golden-brown robe, a stone writing tablet hung at the chest, ink-dark fingertips. Regional style of the town: Dwarf capital inside a mountain: carved stone jewellery, heavy wool, clan sashes, lamp-lit gold on cool grey. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #A07C30 gold brown, #8A8C94 stone, #ECE4D4 cream.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_deep_sunniva_overworld_sheet`)

**frontleft** → simpan `npc_ch5_deep_sunniva_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf woman, tiny glasses, white-blond braids, golden-brown robe over a grey dress.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: one braid; on the far side, partly hidden by the body: one braid.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_deep_sunniva_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf woman, tiny glasses, white-blond braids, golden-brown robe over a grey dress.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: one braid; on the far side, mostly hidden by the body: one braid.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_deep_sunniva_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf woman, tiny glasses, white-blond braids, golden-brown robe over a grey dress.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: one braid; on the far side, mostly hidden by the body: one braid.
BACK: white-blond hair parted into the braids, plain golden-brown robe back; the stone tablet is in front and not visible.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_deep_sunniva_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf woman, tiny glasses, white-blond braids, golden-brown robe over a grey dress.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: one braid; at the RIGHT of the image: one braid.
BACK: white-blond hair parted into the braids, plain golden-brown robe back; the stone tablet is in front and not visible.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Thane Kettil (`npc_ch5_deep_kettil`) ★

Simpan → `assets/sprites/npc_ch5_deep_kettil_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a loud digger-clan Thane dwarf man of 49, short wild black beard, dusty face. Wearing dark teal clan coat, a miner's lamp on the brow, pick-shaped brooch. Regional style of the town: Dwarf capital inside a mountain: carved stone jewellery, heavy wool, clan sashes, lamp-lit gold on cool grey. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #35606A dark teal, #C8963C lamp, #5A5450 dust.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_deep_kettil_overworld_sheet`)

**frontleft** → simpan `npc_ch5_deep_kettil_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf man, wild black hair and beard, round miner's lamp on a headband, dark teal clan coat, brown gloves.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: pick-shaped brooch on the chest.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_deep_kettil_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf man, wild black hair and beard, round miner's lamp on a headband, dark teal clan coat, brown gloves.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: pick-shaped brooch on the chest.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_deep_kettil_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf man, wild black hair and beard, round miner's lamp on a headband, dark teal clan coat, brown gloves.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: pick-shaped brooch on the chest.
BACK: headband strap across the wild black hair, long teal coat back with a ragged hem.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_deep_kettil_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf man, wild black hair and beard, round miner's lamp on a headband, dark teal clan coat, brown gloves.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: pick-shaped brooch on the chest.
BACK: headband strap across the wild black hair, long teal coat back with a ragged hem.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Thane Borek (`npc_ch5_deep_borek`) ★

Simpan → `assets/sprites/npc_ch5_deep_borek_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a heavy worried granary-clan Thane dwarf man of 59, round belly, brown beard with a wheat ear woven in. Wearing dark petrol-blue clan coat, key ring, grain sack-cloth sash. Regional style of the town: Dwarf capital inside a mountain: carved stone jewellery, heavy wool, clan sashes, lamp-lit gold on cool grey. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #2E5460 petrol blue, #D8BC74 wheat, #6A4A30 leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_deep_borek_overworld_sheet`)

**frontleft** → simpan `npc_ch5_deep_borek_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: round dwarf man, brown hair and beard, dark petrol-blue clan coat, sackcloth sash across the chest.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the far side, partly hidden by the body: large key ring on the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_deep_borek_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: round dwarf man, brown hair and beard, dark petrol-blue clan coat, sackcloth sash across the chest.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the far side, mostly hidden by the body: large key ring on the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_deep_borek_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: round dwarf man, brown hair and beard, dark petrol-blue clan coat, sackcloth sash across the chest.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the far side, mostly hidden by the body: large key ring on the belt.
BACK: sackcloth sash running diagonally over the petrol-blue coat back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_deep_borek_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: round dwarf man, brown hair and beard, dark petrol-blue clan coat, sackcloth sash across the chest.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the RIGHT of the image: large key ring on the belt.
BACK: sackcloth sash running diagonally over the petrol-blue coat back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Thane Torvald (`npc_ch5_deep_torvald`) ★

Simpan → `assets/sprites/npc_ch5_deep_torvald_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a rigid stone-guard-clan Thane dwarf man of 73, long straight grey beard, stern stare. Wearing muted purple clan coat with square stone buttons, a carved stone tablet pendant. Regional style of the town: Dwarf capital inside a mountain: carved stone jewellery, heavy wool, clan sashes, lamp-lit gold on cool grey. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #64447A purple, #8A8C94 stone, #A8A8AC grey.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_deep_torvald_overworld_sheet`)

**frontleft** → simpan `npc_ch5_deep_torvald_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf man, long straight grey hair and beard, purple clan coat with square stone buttons, grey trousers.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_deep_torvald_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf man, long straight grey hair and beard, purple clan coat with square stone buttons, grey trousers.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_deep_torvald_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf man, long straight grey hair and beard, purple clan coat with square stone buttons, grey trousers.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
BACK: long straight grey hair over the collar, plain purple coat back with a centre vent.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_deep_torvald_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf man, long straight grey hair and beard, purple clan coat with square stone buttons, grey trousers.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
BACK: long straight grey hair over the collar, plain purple coat back with a centre vent.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Tikk (`npc_ch5_deep_tikk`) ★

Simpan → `assets/sprites/npc_ch5_deep_tikk_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, KOBOLD proportions about 2.5 heads tall: small upright reptile-like body, long snout, small horns, a thick tail, clawed hands and feet.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a proud young Kobold rent collector, sandy scales, big round amber eyes, long snout, small horns. Wearing a much too large blue courier vest with many pockets, a bundle of unreadable receipts, a tiny abacus on a cord. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #C8A46A sand scales, #3E5E8E blue vest, #E8DCC0 paper.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 58% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: large clearly drawn eyes of equal size, two arms, two legs, one tail.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_deep_tikk_overworld_sheet`)

**frontleft** → simpan `npc_ch5_deep_tikk_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: young KOBOLD, sandy scales, small horns, long snout, big amber eyes, much too large blue vest with pockets, brown shorts, bare clawed feet.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: satchel with receipts and a tiny abacus at the hip.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_deep_tikk_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: young KOBOLD, sandy scales, small horns, long snout, big amber eyes, much too large blue vest with pockets, brown shorts, bare clawed feet.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: satchel with receipts and a tiny abacus at the hip.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_deep_tikk_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: young KOBOLD, sandy scales, small horns, long snout, big amber eyes, much too large blue vest with pockets, brown shorts, bare clawed feet.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: satchel with receipts and a tiny abacus at the hip.
BACK: horns and small head spikes, blue vest back, the full scaly tail coming out below the vest.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_deep_tikk_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: young KOBOLD, sandy scales, small horns, long snout, big amber eyes, much too large blue vest with pockets, brown shorts, bare clawed feet.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: satchel with receipts and a tiny abacus at the hip.
BACK: horns and small head spikes, blue vest back, the full scaly tail coming out below the vest.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Arnora (`npc_ch5_deep_arnora`) ☆

Simpan → `assets/sprites/npc_ch5_deep_arnora_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a precise tunnel clerk dwarf woman of 40, dark brown bun with two chisels stuck in it. Wearing dark blue-teal coat, a rolled tunnel map case on the back. Regional style of the town: Dwarf capital inside a mountain: carved stone jewellery, heavy wool, clan sashes, lamp-lit gold on cool grey. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #3A6072 blue teal, #E8DCC0 paper, #5A4030 leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Nenek Solveig (`npc_ch5_deep_solveig`) ☆

Simpan → `assets/sprites/npc_ch5_deep_solveig_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a very old singer dwarf woman of 97, snow-white hair to the knees in one braid, closed smiling eyes. Wearing soft blue robe with stone-bead fringe, hands folded on the chest. Regional style of the town: Dwarf capital inside a mountain: carved stone jewellery, heavy wool, clan sashes, lamp-lit gold on cool grey. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #4C5C8E blue, #F0ECE8 white, #8A8C94 stone.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_deep_solveig_overworld_sheet`)

**frontleft** → simpan `npc_ch5_deep_solveig_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: very old dwarf woman, snow-white hair, closed smiling eyes, blue robe with stone-bead fringe, hands folded in front.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the far side, partly hidden by the body: the long white braid.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_deep_solveig_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: very old dwarf woman, snow-white hair, closed smiling eyes, blue robe with stone-bead fringe, hands folded in front.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the far side, mostly hidden by the body: the long white braid.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_deep_solveig_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: very old dwarf woman, snow-white hair, closed smiling eyes, blue robe with stone-bead fringe, hands folded in front.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the far side, mostly hidden by the body: the long white braid.
BACK: snow-white hair in one very long braid down to the knees, bead fringe on the shoulders of the blue robe.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_deep_solveig_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: very old dwarf woman, snow-white hair, closed smiling eyes, blue robe with stone-bead fringe, hands folded in front.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the RIGHT of the image: the long white braid.
BACK: snow-white hair in one very long braid down to the knees, bead fringe on the shoulders of the blue robe.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Runa (`npc_ch5_deep_runolf`) ☆

Simpan → `assets/sprites/npc_ch5_deep_runolf_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a patient stone carver dwarf woman of 52, dusty light-brown hair in a cloth, strong hands. Wearing grey-brown leather smock covered in pale stone dust, chisel and mallet in the belt. Regional style of the town: Dwarf capital inside a mountain: carved stone jewellery, heavy wool, clan sashes, lamp-lit gold on cool grey. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #8E7A5C grey brown, #C8C4BC stone dust, #5A4030 leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_deep_runolf_overworld_sheet`)

**frontleft** → simpan `npc_ch5_deep_runolf_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old dwarf woman, light brown hair wrapped in a cloth with a small bun, grey-brown leather smock.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: chisel and mallet in the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_deep_runolf_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old dwarf woman, light brown hair wrapped in a cloth with a small bun, grey-brown leather smock.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: chisel and mallet in the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_deep_runolf_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old dwarf woman, light brown hair wrapped in a cloth with a small bun, grey-brown leather smock.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: chisel and mallet in the belt.
BACK: the cloth wrap with the bun on top, dusty smock back with tied apron strings.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_deep_runolf_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old dwarf woman, light brown hair wrapped in a cloth with a small bun, grey-brown leather smock.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: chisel and mallet in the belt.
BACK: the cloth wrap with the bun on top, dusty smock back with tied apron strings.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Ingvar (`npc_ch5_deep_lampwright`)

Simpan → `assets/sprites/npc_ch5_deep_lampwright_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a bright-eyed lamp maker dwarf man of 39, short golden beard, magnifying lens on a headband. Wearing golden-yellow vest, three tiny lamps hanging from the belt. Regional style of the town: Dwarf capital inside a mountain: carved stone jewellery, heavy wool, clan sashes, lamp-lit gold on cool grey. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #A8882E gold, #F0C860 lamp light, #4A3830 leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_deep_lampwright_overworld_sheet`)

**frontleft** → simpan `npc_ch5_deep_lampwright_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf man, golden hair and beard, lens on a headband, golden-yellow vest, brown gloves.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the far side, partly hidden by the body: tiny lamps hanging from the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_deep_lampwright_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf man, golden hair and beard, lens on a headband, golden-yellow vest, brown gloves.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the far side, mostly hidden by the body: tiny lamps hanging from the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_deep_lampwright_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf man, golden hair and beard, lens on a headband, golden-yellow vest, brown gloves.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the far side, mostly hidden by the body: tiny lamps hanging from the belt.
BACK: headband strap across the golden hair, plain golden-yellow vest back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_deep_lampwright_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf man, golden hair and beard, lens on a headband, golden-yellow vest, brown gloves.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the RIGHT of the image: tiny lamps hanging from the belt.
BACK: headband strap across the golden hair, plain golden-yellow vest back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Jorund (`npc_ch5_deep_ropemaker`)

Simpan → `assets/sprites/npc_ch5_deep_ropemaker_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a barrel-chested chain maker dwarf man of 47, bald, brown beard tied with a chain link. Wearing olive-brown shirt, iron chain worn across the chest like a sash. Regional style of the town: Dwarf capital inside a mountain: carved stone jewellery, heavy wool, clan sashes, lamp-lit gold on cool grey. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #6A6238 olive brown, #7A7E88 iron, #4A3830 leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_deep_ropemaker_overworld_sheet`)

**frontleft** → simpan `npc_ch5_deep_ropemaker_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: bald barrel-chested dwarf man, glasses, brown beard, olive-brown shirt, dark apron.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_deep_ropemaker_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: bald barrel-chested dwarf man, glasses, brown beard, olive-brown shirt, dark apron.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_deep_ropemaker_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: bald barrel-chested dwarf man, glasses, brown beard, olive-brown shirt, dark apron.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
BACK: smooth bald head, the iron chain running diagonally across the back of the olive-brown shirt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_deep_ropemaker_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: bald barrel-chested dwarf man, glasses, brown beard, olive-brown shirt, dark apron.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
BACK: smooth bald head, the iron chain running diagonally across the back of the olive-brown shirt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Hedda (`npc_ch5_deep_widow`)

Simpan → `assets/sprites/npc_ch5_deep_widow_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a grieving dwarf mother of 57, grey-black hair covered by a dark veil, red-rimmed eyes. Wearing plain dark blue-violet mourning dress, a small child-sized coat folded over one arm. Regional style of the town: Dwarf capital inside a mountain: carved stone jewellery, heavy wool, clan sashes, lamp-lit gold on cool grey. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #4A4C74 blue violet, #2E2A34 black, #8A6A50 brown coat.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_deep_widow_overworld_sheet`)

**frontleft** → simpan `npc_ch5_deep_widow_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: grieving dwarf woman, grey-black hair, dark veil over the head and shoulders, dark blue-violet dress.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: small child-sized brown coat folded over the arm.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_deep_widow_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: grieving dwarf woman, grey-black hair, dark veil over the head and shoulders, dark blue-violet dress.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: small child-sized brown coat folded over the arm.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_deep_widow_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: grieving dwarf woman, grey-black hair, dark veil over the head and shoulders, dark blue-violet dress.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: small child-sized brown coat folded over the arm.
BACK: the dark veil covering the whole head and shoulders, plain dark dress.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_deep_widow_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: grieving dwarf woman, grey-black hair, dark veil over the head and shoulders, dark blue-violet dress.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: small child-sized brown coat folded over the arm.
BACK: the dark veil covering the whole head and shoulders, plain dark dress.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Orm (`npc_ch5_deep_clerk`)

Simpan → `assets/sprites/npc_ch5_deep_clerk_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a nervous shipping clerk dwarf man of 35, thin beard, big ears, quill behind one ear. Wearing brown waistcoat, ink-stained cuffs, a stack of clay tags on a string. Regional style of the town: Dwarf capital inside a mountain: carved stone jewellery, heavy wool, clan sashes, lamp-lit gold on cool grey. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #8A5A34 brown, #E4DCC8 cream, #B07A54 clay.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_deep_clerk_overworld_sheet`)

**frontleft** → simpan `npc_ch5_deep_clerk_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf man, brown hair and thin beard, big ears, cream shirt, brown waistcoat.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: string of clay tags across the chest; on the far side, partly hidden by the body: white quill behind the ear.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_deep_clerk_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf man, brown hair and thin beard, big ears, cream shirt, brown waistcoat.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: string of clay tags across the chest; on the far side, mostly hidden by the body: white quill behind the ear.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_deep_clerk_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf man, brown hair and thin beard, big ears, cream shirt, brown waistcoat.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: string of clay tags across the chest; on the far side, mostly hidden by the body: white quill behind the ear.
BACK: brown hair with the quill sticking out, plain brown waistcoat back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_deep_clerk_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: dwarf man, brown hair and thin beard, big ears, cream shirt, brown waistcoat.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: string of clay tags across the chest; at the RIGHT of the image: white quill behind the ear.
BACK: brown hair with the quill sticking out, plain brown waistcoat back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Bersi (`npc_ch5_deep_miner`)

Simpan → `assets/sprites/npc_ch5_deep_miner_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a cheerful miner dwarf man of 31, short blond beard, dusty cheeks. Wearing yellow-brown padded jacket, iron helmet with a candle lamp, coiled rope. Regional style of the town: Dwarf capital inside a mountain: carved stone jewellery, heavy wool, clan sashes, lamp-lit gold on cool grey. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #8A6A3A yellow brown, #7A7E88 iron, #F0C860 candle.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Anak Deepanvil (`npc_ch5_deep_child`)

Simpan → `assets/sprites/npc_ch5_deep_child_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF CHILD proportions about 2.5 heads tall: big round head, stocky little body, no beard.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a curious 7-year-old dwarf child, black bowl-cut hair, round cheeks, no beard. Wearing thick teal-grey knitted sweater to the knees, tiny lamp around the neck. Regional style of the town: Dwarf capital inside a mountain: carved stone jewellery, heavy wool, clan sashes, lamp-lit gold on cool grey. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #4A7074 teal grey, #C8963C lamp, #5A4030 brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 52% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

## Palmreach

Ciri kota (sudah termasuk di prompt warganya): warm southern harbour: light cotton, bare arms, sashes, tanned skin, shell and rope jewellery, sea-worn colours.

| | NPC | ID | Peran | Bangsa |
|---|---|---|---|---|
| ★ | Syahbandar Lucan | `npc_ch5_palm_lucan` | Syahbandar Palmreach | manusia |
| ★ | Kakek Ormond | `npc_ch5_palm_ormond` | Penjaga mercusuar | manusia |
| ★ | Emil | `npc_ch5_palm_emil` | Prajurit yang meletakkan senjata | manusia |
| ★ | Tilda | `npc_ch5_palm_tilda` | Penjual tali | manusia |
| ★ | Bosco | `npc_ch5_palm_bosco` | Petani tomat | manusia |
| ★ | Pak Mako | `npc_ch5_palm_mako` | Pelaut tua | manusia |
| ☆ | Prajurit Dermaga | `npc_ch5_palm_marine` | Prajurit armada Drusk | manusia |
|  | Bu Odile | `npc_ch5_palm_sailmaker` | Pembuat layar | manusia |
|  | Ciro | `npc_ch5_palm_diver` | Penyelam karang | manusia |
|  | Pak Bram | `npc_ch5_palm_spicer` | Peracik bumbu | manusia |
|  | Marisol | `npc_ch5_palm_fisherwife` | Istri nelayan | manusia |
|  | Greta | `npc_ch5_palm_shipwright` | Pembuat perahu | manusia |
|  | Kuli Pelabuhan | `npc_ch5_palm_porter` | Kuli | manusia |
|  | Juru Tulis Pelabuhan | `npc_ch5_palm_clerk` | Juru tulis | manusia |
|  | Anak Palmreach | `npc_ch5_palm_child` | Anak nelayan | anak |

### Syahbandar Lucan (`npc_ch5_palm_lucan`) ★

Simpan → `assets/sprites/npc_ch5_palm_lucan_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a thoughtful harbour master of 58, trimmed silver beard, dark tanned skin, tired eyes. Wearing deep turquoise-blue long coat with brass buttons, white harbour sash, a spyglass at the belt. Regional style of the town: warm southern harbour: light cotton, bare arms, sashes, tanned skin, shell and rope jewellery, sea-worn colours. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #2A6A80 deep turquoise, #C8963C brass, #F0ECE4 white.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_palm_lucan_overworld_sheet`)

**frontleft** → simpan `npc_ch5_palm_lucan_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: man with glasses, silver hair and trimmed beard, deep turquoise-blue long coat, white sash.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: spyglass at the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_palm_lucan_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: man with glasses, silver hair and trimmed beard, deep turquoise-blue long coat, white sash.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: spyglass at the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_palm_lucan_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: man with glasses, silver hair and trimmed beard, deep turquoise-blue long coat, white sash.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: spyglass at the belt.
BACK: silver hair, long turquoise-blue coat back with a centre vent and brass buttons.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_palm_lucan_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: man with glasses, silver hair and trimmed beard, deep turquoise-blue long coat, white sash.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: spyglass at the belt.
BACK: silver hair, long turquoise-blue coat back with a centre vent and brass buttons.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Kakek Ormond (`npc_ch5_palm_ormond`) ★

Simpan → `assets/sprites/npc_ch5_palm_ormond_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: an old lighthouse keeper of 78, white beard, smoke-stained cheeks, watery blue eyes. Wearing heavy navy watch coat too warm for the weather, a small oil can in one hand. Regional style of the town: warm southern harbour: light cotton, bare arms, sashes, tanned skin, shell and rope jewellery, sea-worn colours. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #3E5E94 navy, #ECE8E0 white, #C8963C oil can.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_palm_ormond_overworld_sheet`)

**frontleft** → simpan `npc_ch5_palm_ormond_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old man, white hair and beard, heavy navy watch coat, brown trousers.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: small oil can in the hand.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_palm_ormond_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old man, white hair and beard, heavy navy watch coat, brown trousers.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: small oil can in the hand.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_palm_ormond_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old man, white hair and beard, heavy navy watch coat, brown trousers.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: small oil can in the hand.
BACK: white hair, plain long navy coat back with rolled white cuffs.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_palm_ormond_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old man, white hair and beard, heavy navy watch coat, brown trousers.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: small oil can in the hand.
BACK: white hair, plain long navy coat back with rolled white cuffs.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Emil (`npc_ch5_palm_emil`) ★

Simpan → `assets/sprites/npc_ch5_palm_emil_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a nervous young deserter of 21, short brown hair, clean face, slumped shoulders. Wearing undone dark grey-blue Zepharion uniform jacket with the badge torn off, plain shirt, no weapon. Regional style of the town: warm southern harbour: light cotton, bare arms, sashes, tanned skin, shell and rope jewellery, sea-worn colours. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #4A5678 grey blue, #ECE4D8 white, #2E2E38 black.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_palm_emil_overworld_sheet`)

**frontleft** → simpan `npc_ch5_palm_emil_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: young man, short messy brown hair, undone dark grey-blue uniform jacket, plain cream shirt.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: loose thread patch on the sleeve where the badge was torn off.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_palm_emil_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: young man, short messy brown hair, undone dark grey-blue uniform jacket, plain cream shirt.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: loose thread patch on the sleeve where the badge was torn off.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_palm_emil_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: young man, short messy brown hair, undone dark grey-blue uniform jacket, plain cream shirt.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: loose thread patch on the sleeve where the badge was torn off.
BACK: messy brown hair, plain dark grey-blue jacket back, slumped shoulders.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_palm_emil_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: young man, short messy brown hair, undone dark grey-blue uniform jacket, plain cream shirt.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: loose thread patch on the sleeve where the badge was torn off.
BACK: messy brown hair, plain dark grey-blue jacket back, slumped shoulders.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Tilda (`npc_ch5_palm_tilda`) ★

Simpan → `assets/sprites/npc_ch5_palm_tilda_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a loud woman of 38, rope seller and former pirate, muscular female build, feminine beardless face, dark braided hair with beads, gap-toothed grin. Wearing dark teal vest, bare arms with rope bracelets, thick rope coils over both shoulders. Regional style of the town: warm southern harbour: light cotton, bare arms, sashes, tanned skin, shell and rope jewellery, sea-worn colours. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #2E6470 dark teal, #B89A64 rope, #B83A2E red sash.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_palm_tilda_overworld_sheet`)

**frontleft** → simpan `npc_ch5_palm_tilda_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: muscular WOMAN with a beardless feminine face, gap-toothed grin, long dark braids with beads, dark teal vest, red sash, cream trousers.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: thick rope coil over the shoulder; on the far side, partly hidden by the body: thick rope coil over the shoulder.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_palm_tilda_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: muscular WOMAN with a beardless feminine face, gap-toothed grin, long dark braids with beads, dark teal vest, red sash, cream trousers.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: thick rope coil over the shoulder; on the far side, mostly hidden by the body: thick rope coil over the shoulder.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_palm_tilda_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: muscular WOMAN with a beardless feminine face, gap-toothed grin, long dark braids with beads, dark teal vest, red sash, cream trousers.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: thick rope coil over the shoulder; on the far side, mostly hidden by the body: thick rope coil over the shoulder.
BACK: long dark beaded braids, the two rope coils over the shoulders, teal vest back, red sash knot.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_palm_tilda_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: muscular WOMAN with a beardless feminine face, gap-toothed grin, long dark braids with beads, dark teal vest, red sash, cream trousers.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: thick rope coil over the shoulder; at the RIGHT of the image: thick rope coil over the shoulder.
BACK: long dark beaded braids, the two rope coils over the shoulders, teal vest back, red sash knot.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Bosco (`npc_ch5_palm_bosco`) ★

Simpan → `assets/sprites/npc_ch5_palm_bosco_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a gentle giant former pirate of 45, bald, thick black beard, sunburnt. Wearing mustard-brown shirt, gardening apron, one ripe red tomato in his hand. Regional style of the town: warm southern harbour: light cotton, bare arms, sashes, tanned skin, shell and rope jewellery, sea-worn colours. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #8A7434 mustard brown, #C83A2A tomato red, #E4D8C0 cream.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_palm_bosco_overworld_sheet`)

**frontleft** → simpan `npc_ch5_palm_bosco_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: giant man, bald, thick black beard, mustard-brown shirt, cream gardening apron.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: one ripe red tomato in the hand.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_palm_bosco_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: giant man, bald, thick black beard, mustard-brown shirt, cream gardening apron.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: one ripe red tomato in the hand.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_palm_bosco_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: giant man, bald, thick black beard, mustard-brown shirt, cream gardening apron.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: one ripe red tomato in the hand.
BACK: smooth bald head, crossed apron straps and bow on the mustard-brown shirt; the beard is barely visible.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_palm_bosco_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: giant man, bald, thick black beard, mustard-brown shirt, cream gardening apron.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: one ripe red tomato in the hand.
BACK: smooth bald head, crossed apron straps and bow on the mustard-brown shirt; the beard is barely visible.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Pak Mako (`npc_ch5_palm_mako`) ★

Simpan → `assets/sprites/npc_ch5_palm_mako_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: an old grinning sailor and former pirate of 67, one gold tooth, white stubble, headscarf. Wearing brick-red striped shirt, wide trousers, a captain's hat held in both hands. Regional style of the town: warm southern harbour: light cotton, bare arms, sashes, tanned skin, shell and rope jewellery, sea-worn colours. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #96442E brick red, #ECE4D8 white, #2E2A34 hat black.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_palm_mako_overworld_sheet`)

**frontleft** → simpan `npc_ch5_palm_mako_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old man, white stubble, gold tooth, red striped headscarf, brick-red striped shirt, wide trousers, holding a dark captain's hat in both hands in front of the belly.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: the knot of the headscarf.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_palm_mako_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old man, white stubble, gold tooth, red striped headscarf, brick-red striped shirt, wide trousers, holding a dark captain's hat in both hands in front of the belly.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: the knot of the headscarf.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_palm_mako_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old man, white stubble, gold tooth, red striped headscarf, brick-red striped shirt, wide trousers, holding a dark captain's hat in both hands in front of the belly.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: the knot of the headscarf.
BACK: the knotted headscarf tails, striped shirt back; the hat is held in front and not visible.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_palm_mako_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old man, white stubble, gold tooth, red striped headscarf, brick-red striped shirt, wide trousers, holding a dark captain's hat in both hands in front of the belly.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: the knot of the headscarf.
BACK: the knotted headscarf tails, striped shirt back; the hat is held in front and not visible.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Prajurit Dermaga (`npc_ch5_palm_marine`) ☆

Simpan → `assets/sprites/npc_ch5_palm_marine_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a stiff fleet marine of 27, dark hair, chin strap, cold stare. Wearing black-navy marine uniform with red anchor badge, steel gorget, sheathed cutlass. Regional style of the town: warm southern harbour: light cotton, bare arms, sashes, tanned skin, shell and rope jewellery, sea-worn colours. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #26304E black navy, #A82E38 red, #8A8E98 steel.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_palm_marine_overworld_sheet`)

**frontleft** → simpan `npc_ch5_palm_marine_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: marine, short dark blue-black hair, black-navy uniform coat, steel collar.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: sheathed cutlass at the hip.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_palm_marine_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: marine, short dark blue-black hair, black-navy uniform coat, steel collar.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: sheathed cutlass at the hip.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_palm_marine_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: marine, short dark blue-black hair, black-navy uniform coat, steel collar.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: sheathed cutlass at the hip.
BACK: short dark hair, black-navy coat back with a centre vent, cutlass scabbard.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_palm_marine_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: marine, short dark blue-black hair, black-navy uniform coat, steel collar.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: sheathed cutlass at the hip.
BACK: short dark hair, black-navy coat back with a centre vent, cutlass scabbard.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Bu Odile (`npc_ch5_palm_sailmaker`)

Simpan → `assets/sprites/npc_ch5_palm_sailmaker_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a patient sailmaker of 53, grey-blond bun, thimble on the thumb. Wearing orange-brown dress, sailcloth apron, large curved needle in the belt. Regional style of the town: warm southern harbour: light cotton, bare arms, sashes, tanned skin, shell and rope jewellery, sea-worn colours. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #B4702E orange brown, #ECE4D0 sailcloth, #5A4030 brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_palm_sailmaker_overworld_sheet`)

**frontleft** → simpan `npc_ch5_palm_sailmaker_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: woman, grey-blond bun, tanned skin, orange-brown dress, sailcloth apron.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the far side, partly hidden by the body: large curved needle in the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_palm_sailmaker_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: woman, grey-blond bun, tanned skin, orange-brown dress, sailcloth apron.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the far side, mostly hidden by the body: large curved needle in the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_palm_sailmaker_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: woman, grey-blond bun, tanned skin, orange-brown dress, sailcloth apron.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the far side, mostly hidden by the body: large curved needle in the belt.
BACK: the bun on top of the head, apron bow, orange-brown dress.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_palm_sailmaker_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: woman, grey-blond bun, tanned skin, orange-brown dress, sailcloth apron.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the RIGHT of the image: large curved needle in the belt.
BACK: the bun on top of the head, apron bow, orange-brown dress.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Ciro (`npc_ch5_palm_diver`)

Simpan → `assets/sprites/npc_ch5_palm_diver_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a lean reef diver of 23, wet black hair, brown skin, goggles on the forehead. Wearing short turquoise-blue wrap trousers, sleeveless dark swim vest, net bag of coral at the hip. Regional style of the town: warm southern harbour: light cotton, bare arms, sashes, tanned skin, shell and rope jewellery, sea-worn colours. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #2A7288 turquoise blue, #2E343C dark, #D86A58 coral.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pak Bram (`npc_ch5_palm_spicer`)

Simpan → `assets/sprites/npc_ch5_palm_spicer_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a plump spice mixer of 49, sharp nose, orange-stained fingers. Wearing burnt-orange robe, a chest rack of tiny spice boxes. Regional style of the town: warm southern harbour: light cotton, bare arms, sashes, tanned skin, shell and rope jewellery, sea-worn colours. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #B45A28 burnt orange, #C8963C turmeric, #7A2E24 chilli.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Marisol (`npc_ch5_palm_fisherwife`)

Simpan → `assets/sprites/npc_ch5_palm_fisherwife_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a strong cheerful fisherwoman of 35, black hair in a scarf, tanned. Wearing bright blue skirt tied up at the knee, white blouse, a flat fish basket on the hip. Regional style of the town: warm southern harbour: light cotton, bare arms, sashes, tanned skin, shell and rope jewellery, sea-worn colours. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #3E6E9A blue, #F0ECE4 white, #B89A64 basket.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Greta (`npc_ch5_palm_shipwright`)

Simpan → `assets/sprites/npc_ch5_palm_shipwright_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a muscular boat builder woman of 41, short sun-bleached hair, sawdust on the skin. Wearing yellow-brown work vest, canvas trousers, a wood plane in the belt. Regional style of the town: warm southern harbour: light cotton, bare arms, sashes, tanned skin, shell and rope jewellery, sea-worn colours. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #9A6A34 yellow brown, #E4D8C0 canvas, #8A6A4A wood.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Kuli Pelabuhan (`npc_ch5_palm_porter`)

Simpan → `assets/sprites/npc_ch5_palm_porter_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a burly dock porter of 30, shaved head, tanned, thick neck. Wearing blue-grey sleeveless shirt, padded shoulder cloth, wide leather belt. Regional style of the town: warm southern harbour: light cotton, bare arms, sashes, tanned skin, shell and rope jewellery, sea-worn colours. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #3A6078 blue grey, #C8B088 cloth, #5A4030 leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Juru Tulis Pelabuhan (`npc_ch5_palm_clerk`)

Simpan → `assets/sprites/npc_ch5_palm_clerk_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a tidy harbour clerk of 26, slicked brown hair, ink spot on the nose. Wearing pale slate vest, white shirt, a clipboard held against the chest. Regional style of the town: warm southern harbour: light cotton, bare arms, sashes, tanned skin, shell and rope jewellery, sea-worn colours. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #5E7482 slate, #F0ECE4 white, #E8DCC0 paper.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Anak Palmreach (`npc_ch5_palm_child`)

Simpan → `assets/sprites/npc_ch5_palm_child_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, CHILD proportions about 3 heads tall: larger head, narrow shoulders, short limbs.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a tanned barefoot 8-year-old child with sun-bleached messy hair and a big laugh. Wearing short sky-blue tunic, rope belt, a shell on a cord. Regional style of the town: warm southern harbour: light cotton, bare arms, sashes, tanned skin, shell and rope jewellery, sea-worn colours. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #3E88B0 sky blue, #B89A64 rope, #F0E0C8 shell.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 62% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

## Ravenholt

Ciri kota (sudah termasuk di prompt warganya): occupied old capital under curfew: muted dark wool, long coats, lowered shoulders, small hidden touches of colour.

| | NPC | ID | Peran | Bangsa |
|---|---|---|---|---|
|  | Ruprecht | `npc_ch5_raven_smith` | Murid pandai besi | manusia |
| ★ | Wendel | `npc_ch5_raven_wendel` | Tukang lampu | manusia |
| ★ | Kakek Gohan | `npc_ch5_raven_gisela` | Penjaga gagak pos | manusia |
| ★ | Pak Albrecht | `npc_ch5_raven_bookbinder` | Penjilid buku | manusia |
| ★ | Bu Rosamund | `npc_ch5_raven_tailor` | Penjahit | manusia |
|  | Pak Ottokar | `npc_ch5_raven_clockmaker` | Tukang jam | manusia |
|  | Bu Ottilie | `npc_ch5_raven_chandler` | Pembuat lilin | manusia |
|  | Pak Ewald | `npc_ch5_raven_mason` | Tukang batu | manusia |
| ☆ | Prajurit Ravenholt | `npc_ch5_raven_soldier` | Prajurit pendudukan | manusia |
|  | Pelayan Tua | `npc_ch5_raven_steward` | Pelayan balai kota | manusia |
|  | Kuli Ravenholt | `npc_ch5_raven_porter` | Kuli | manusia |
|  | Anak Ravenholt | `npc_ch5_raven_child` | Murid loteng | anak |

### Ruprecht (`npc_ch5_raven_smith`)

Simpan → `assets/sprites/npc_ch5_raven_smith_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a skinny smith's apprentice of 17, tousled red hair, brave face, soot on the forehead. Wearing dark red shirt, an adult-sized leather apron folded twice, big gloves. Regional style of the town: occupied old capital under curfew: muted dark wool, long coats, lowered shoulders, small hidden touches of colour. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #7A3E30 dark red, #4A3428 leather, #C0682E red hair.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_raven_smith_overworld_sheet`)

**frontleft** → simpan `npc_ch5_raven_smith_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: skinny boy of 17, tousled red hair, soot on the forehead, dark red shirt, oversized leather apron, brown coat, big gloves.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_raven_smith_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: skinny boy of 17, tousled red hair, soot on the forehead, dark red shirt, oversized leather apron, brown coat, big gloves.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_raven_smith_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: skinny boy of 17, tousled red hair, soot on the forehead, dark red shirt, oversized leather apron, brown coat, big gloves.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
BACK: tousled red hair, plain long brown coat back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_raven_smith_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: skinny boy of 17, tousled red hair, soot on the forehead, dark red shirt, oversized leather apron, brown coat, big gloves.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
BACK: tousled red hair, plain long brown coat back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Wendel (`npc_ch5_raven_wendel`) ★

Simpan → `assets/sprites/npc_ch5_raven_wendel_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a gentle lamplighter of 46, thin brown moustache, soft hat, stooped walk. Wearing muted ochre long coat, a small oil flask, a short lamp-lighting pole on the back. Regional style of the town: occupied old capital under curfew: muted dark wool, long coats, lowered shoulders, small hidden touches of colour. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #A07A34 ochre, #F0C860 lamp glow, #3A3238 dark.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_raven_wendel_overworld_sheet`)

**frontleft** → simpan `npc_ch5_raven_wendel_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: man, thin brown moustache, soft brown hat, long muted ochre coat.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: small lantern on the short lamp-lighting pole that sticks up behind the shoulder.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_raven_wendel_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: man, thin brown moustache, soft brown hat, long muted ochre coat.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: small lantern on the short lamp-lighting pole that sticks up behind the shoulder.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_raven_wendel_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: man, thin brown moustache, soft brown hat, long muted ochre coat.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: small lantern on the short lamp-lighting pole that sticks up behind the shoulder.
BACK: soft hat, the lamp-lighting pole strapped diagonally across the ochre coat back with the lantern at its top.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_raven_wendel_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: man, thin brown moustache, soft brown hat, long muted ochre coat.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: small lantern on the short lamp-lighting pole that sticks up behind the shoulder.
BACK: soft hat, the lamp-lighting pole strapped diagonally across the ochre coat back with the lantern at its top.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Kakek Gohan (`npc_ch5_raven_gisela`) ★

Simpan → `assets/sprites/npc_ch5_raven_gisela_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a small fearless old man of 80, a grandfather and raven keeper, wrinkled face, white hair with one black feather in it, hawk nose, bright black eyes. Wearing dark blue-grey shawl dotted with bird crumbs, thick leather falconry glove on the left hand. Regional style of the town: occupied old capital under curfew: muted dark wool, long coats, lowered shoulders, small hidden touches of colour. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #3E4666 blue grey, #ECE8E4 white, #5A4030 glove.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_raven_gisela_overworld_sheet`)

**frontleft** → simpan `npc_ch5_raven_gisela_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: small old man, wild white hair, hawk nose, dark blue-grey shawl, dark coat.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: one black feather in the hair and the thick leather falconry glove.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_raven_gisela_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: small old man, wild white hair, hawk nose, dark blue-grey shawl, dark coat.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: one black feather in the hair and the thick leather falconry glove.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_raven_gisela_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: small old man, wild white hair, hawk nose, dark blue-grey shawl, dark coat.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: one black feather in the hair and the thick leather falconry glove.
BACK: wild white hair with the black feather, the wide shawl over the shoulders dotted with crumbs.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_raven_gisela_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: small old man, wild white hair, hawk nose, dark blue-grey shawl, dark coat.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: one black feather in the hair and the thick leather falconry glove.
BACK: wild white hair with the black feather, the wide shawl over the shoulders dotted with crumbs.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Pak Albrecht (`npc_ch5_raven_bookbinder`) ★

Simpan → `assets/sprites/npc_ch5_raven_bookbinder_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a mild bookbinder of 62, grey curly hair, glue-stained fingers, reading glasses on the forehead. Wearing reddish-brown cardigan, paper dust, a bone folder in the breast pocket. Regional style of the town: occupied old capital under curfew: muted dark wool, long coats, lowered shoulders, small hidden touches of colour. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #7E4C34 red brown, #E8DCC0 paper, #5A5450 grey.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_raven_bookbinder_overworld_sheet`)

**frontleft** → simpan `npc_ch5_raven_bookbinder_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: man, grey curly hair, reading glasses pushed up on the forehead, reddish-brown cardigan, grey-brown coat.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: bone folder in the breast pocket.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_raven_bookbinder_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: man, grey curly hair, reading glasses pushed up on the forehead, reddish-brown cardigan, grey-brown coat.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: bone folder in the breast pocket.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_raven_bookbinder_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: man, grey curly hair, reading glasses pushed up on the forehead, reddish-brown cardigan, grey-brown coat.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: bone folder in the breast pocket.
BACK: grey curly hair, plain grey-brown coat back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_raven_bookbinder_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: man, grey curly hair, reading glasses pushed up on the forehead, reddish-brown cardigan, grey-brown coat.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: bone folder in the breast pocket.
BACK: grey curly hair, plain grey-brown coat back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Bu Rosamund (`npc_ch5_raven_tailor`) ★

Simpan → `assets/sprites/npc_ch5_raven_tailor_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a sincere tailor woman of 50, dark hair with a white streak, tape measure around the neck. Wearing muted plum-rose dress, black apron, scraps of seven different cloths in the pocket. Regional style of the town: occupied old capital under curfew: muted dark wool, long coats, lowered shoulders, small hidden touches of colour. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #8C4464 plum rose, #2E2A32 black, #C8963C thread gold.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_raven_tailor_overworld_sheet`)

**frontleft** → simpan `npc_ch5_raven_tailor_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: woman with glasses, black hair with one white streak, plum-rose dress, black apron, yellow tape measure around the neck.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: coloured cloth scraps in the apron pocket; on the far side, partly hidden by the body: the white hair streak.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_raven_tailor_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: woman with glasses, black hair with one white streak, plum-rose dress, black apron, yellow tape measure around the neck.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: coloured cloth scraps in the apron pocket; on the far side, mostly hidden by the body: the white hair streak.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_raven_tailor_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: woman with glasses, black hair with one white streak, plum-rose dress, black apron, yellow tape measure around the neck.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: coloured cloth scraps in the apron pocket; on the far side, mostly hidden by the body: the white hair streak.
BACK: black hair in a low roll, tape measure around the back of the neck, black apron straps and bow.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_raven_tailor_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: woman with glasses, black hair with one white streak, plum-rose dress, black apron, yellow tape measure around the neck.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: coloured cloth scraps in the apron pocket; at the RIGHT of the image: the white hair streak.
BACK: black hair in a low roll, tape measure around the back of the neck, black apron straps and bow.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Pak Ottokar (`npc_ch5_raven_clockmaker`)

Simpan → `assets/sprites/npc_ch5_raven_clockmaker_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a precise old clockmaker of 69, white goatee, a brass loupe over one eye. Wearing dark grey-blue vest, three pocket watches on chains. Regional style of the town: occupied old capital under curfew: muted dark wool, long coats, lowered shoulders, small hidden touches of colour. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #3E5A6E grey blue, #C8963C brass, #ECE8E0 white.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_raven_clockmaker_overworld_sheet`)

**frontleft** → simpan `npc_ch5_raven_clockmaker_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old man, white hair and goatee, white gloves, dark grey-blue vest and coat, watch chains.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: brass loupe over this eye.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_raven_clockmaker_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old man, white hair and goatee, white gloves, dark grey-blue vest and coat, watch chains.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: brass loupe over this eye.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_raven_clockmaker_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old man, white hair and goatee, white gloves, dark grey-blue vest and coat, watch chains.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the side nearest to the viewer, clearly visible: brass loupe over this eye.
BACK: white hair with the thin strap of the loupe, long dark coat back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_raven_clockmaker_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: old man, white hair and goatee, white gloves, dark grey-blue vest and coat, watch chains.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the LEFT of the image: brass loupe over this eye.
BACK: white hair with the thin strap of the loupe, long dark coat back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Bu Ottilie (`npc_ch5_raven_chandler`)

Simpan → `assets/sprites/npc_ch5_raven_chandler_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a pale candle maker woman of 43, straw-coloured hair, wax drops on the sleeves. Wearing dull yellow-grey dress, waxed apron, a row of candles hanging at the belt. Regional style of the town: occupied old capital under curfew: muted dark wool, long coats, lowered shoulders, small hidden touches of colour. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #A08A5C yellow grey, #F0E8D0 wax, #5A4C40 brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_raven_chandler_overworld_sheet`)

**frontleft** → simpan `npc_ch5_raven_chandler_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: woman with glasses, straw-coloured hair in a small bun, dull yellow-grey dress, waxed apron, dark coat.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
SIDES: on the far side, partly hidden by the body: row of candles hanging at the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_raven_chandler_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: woman with glasses, straw-coloured hair in a small bun, dull yellow-grey dress, waxed apron, dark coat.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
SIDES: on the far side, mostly hidden by the body: row of candles hanging at the belt.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_raven_chandler_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: woman with glasses, straw-coloured hair in a small bun, dull yellow-grey dress, waxed apron, dark coat.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
SIDES: on the far side, mostly hidden by the body: row of candles hanging at the belt.
BACK: the small bun, long dark coat back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_raven_chandler_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: woman with glasses, straw-coloured hair in a small bun, dull yellow-grey dress, waxed apron, dark coat.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
SIDES: at the RIGHT of the image: row of candles hanging at the belt.
BACK: the small bun, long dark coat back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Pak Ewald (`npc_ch5_raven_mason`)

Simpan → `assets/sprites/npc_ch5_raven_mason_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a weathered mason of 55, short grey beard, dusty cap. Wearing stone-brown jacket, heavy gloves, a trowel in the belt. Regional style of the town: occupied old capital under curfew: muted dark wool, long coats, lowered shoulders, small hidden touches of colour. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #70604E stone brown, #A8A49C dust, #4A3830 leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

**Arah lain** (lampirkan `npc_ch5_raven_mason_overworld_sheet`)

**frontleft** → simpan `npc_ch5_raven_mason_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: man with glasses, short grey beard, dusty flat cap, stone-brown jacket, heavy gloves.
DIRECTION, all 12 cells: three-quarter front view turned 45 degrees: nose, chest and toes point to the LOWER-LEFT of the image. Both eyes are visible, the farther eye slightly narrower. Never turn toward the right.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**left** → simpan `npc_ch5_raven_mason_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: man with glasses, short grey beard, dusty flat cap, stone-brown jacket, heavy gloves.
DIRECTION, all 12 cells: exact side profile: nose, chest and toes point to the LEFT edge of the image. Only one eye is visible. Never turn toward the right.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**backleft** → simpan `npc_ch5_raven_mason_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: man with glasses, short grey beard, dusty flat cap, stone-brown jacket, heavy gloves.
DIRECTION, all 12 cells: three-quarter back view turned 45 degrees: the character walks away toward the UPPER-LEFT of the image. Mostly the back is visible, with only the edge of one cheek at the left; no eyes and no mouth. Never turn toward the right.
BACK: grey hair under the flat cap, plain stone-brown jacket back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

**back** → simpan `npc_ch5_raven_mason_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character, cell by cell, in the same 4 x 3 layout and the same poses (row 1 idle, row 2 walk, row 3 run). Same hair, outfit, colors, body proportions, pixel size, outline and lighting; change ONLY the facing direction.
CHARACTER: man with glasses, short grey beard, dusty flat cap, stone-brown jacket, heavy gloves.
DIRECTION, all 12 cells: straight back view: the character walks away from the viewer. The face is not visible at all. Never turn toward the right.
BACK: grey hair under the flat cap, plain stone-brown jacket back.
Same figure height, foot baseline and empty margins as the attached sheet. HD-2D JRPG pixel art, crisp pixel edges, dark outline.
BACKGROUND: flat solid chroma green #00FF00, no text, grid lines, shadow or scenery. No bright green on the character.
```

### Prajurit Ravenholt (`npc_ch5_raven_soldier`) ☆

Simpan → `assets/sprites/npc_ch5_raven_soldier_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a stern occupation soldier of 28, closed face, steel kettle helmet. Wearing black-red Zepharion coat with a silver raven badge, breastplate, sheathed sword. Regional style of the town: occupied old capital under curfew: muted dark wool, long coats, lowered shoulders, small hidden touches of colour. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #5A2430 dark red, #26242E black, #C8CCD4 silver.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pelayan Tua (`npc_ch5_raven_steward`)

Simpan → `assets/sprites/npc_ch5_raven_steward_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: an old town hall servant of 71, thin white hair, bowed back, spotless gloves. Wearing faded purple livery with one missing button. Regional style of the town: occupied old capital under curfew: muted dark wool, long coats, lowered shoulders, small hidden touches of colour. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #5E4A72 faded purple, #ECE8E4 white, #A8923C dull gold.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Kuli Ravenholt (`npc_ch5_raven_porter`)

Simpan → `assets/sprites/npc_ch5_raven_porter_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a bruised but unbroken porter of 37, short brown beard, bandage around the head. Wearing torn blue-grey work clothes, bare feet, loose rope marks at the wrists. Regional style of the town: occupied old capital under curfew: muted dark wool, long coats, lowered shoulders, small hidden touches of colour. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #4A5E70 blue grey, #E4DCD0 bandage, #6A5038 brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Anak Ravenholt (`npc_ch5_raven_child`)

Simpan → `assets/sprites/npc_ch5_raven_child_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, CHILD proportions about 3 heads tall: larger head, narrow shoulders, short limbs.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a quiet clever 9-year-old child, dark blond hair, chalk on the fingers. Wearing blue coat with patched elbows, a small slate board under the arm. Regional style of the town: occupied old capital under curfew: muted dark wool, long coats, lowered shoulders, small hidden touches of colour. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #4C6290 blue, #3A3E46 slate, #F0ECE4 chalk.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 62% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

## Empat arah lain

Prompt umum untuk NPC yang belum punya prompt **Arah lain** sendiri. Lampirkan `{id}_overworld_sheet.jpeg` yang sudah jadi; tidak ada yang perlu diganti di dalam promptnya.

**frontleft** → simpan `{id}_overworld_frontleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter front view turned 45 degrees to the LEFT: face and chest are visible, pointing to the lower-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

**left** → simpan `{id}_overworld_left.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: exact side profile facing LEFT: only one side of the face is visible.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

**backleft** → simpan `{id}_overworld_backleft.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: three-quarter back view turned 45 degrees to the LEFT: mostly the back, with a sliver of the cheek on the left side, pointing to the upper-left of the image.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

**back** → simpan `{id}_overworld_back.jpeg`

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: straight back view: the face is not visible at all.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before. Never turn toward the right.
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

## Potret NPC

Kotak dialog hanya menampilkan potret untuk tokoh yang terdaftar di `characters.json`, jadi **potret NPC belum akan terlihat di game** dan tidak perlu dibuat sekarang. Prompt ini disediakan bila nanti dipakai. Lampirkan sprite depan NPC-nya sebagai gambar pertama dan `assets/portraits/hero_01_neutral.jpg` sebagai gambar kedua.

Simpan → `assets/portraits/ch5/{id}_neutral.jpg`

```text
1990s classic JRPG character portrait bust-up, Suikoden 2 remaster art style, crisp cel-shaded lineart, painterly watercolor shading, clean solid light-gray background, expressive anime eyes, high detail.
The FIRST attached image shows the character: keep the same face, age, species, hair, outfit and colors. The SECOND attached image shows ONLY the painting style, framing and background; nothing of the young man in it remains.
EXPRESSION: calm, natural resting expression. Natural clearly drawn eyes of equal size. No bright or saturated green.
COMPOSITION: square 1:1, head and upper chest, head centered with a small margin above the hair, three-quarter view turned slightly to the left of the image, soft key light from the upper left.
BACKGROUND: clean flat solid light gray #DFE1E5. No text, no frame, no weapon, no hands, no scenery.
```

Untuk ekspresi lain, lampirkan potret neutral itu, lalu:

**angry** → `assets/portraits/ch5/{id}_angry.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to angry: brows lowered, eyes narrowed to a hard stare, jaw set.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**sad** → `assets/portraits/ch5/{id}_sad.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to sad: gaze lowered to the side, inner brows slightly raised, mouth closed and heavy.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**surprised** → `assets/portraits/ch5/{id}_surprised.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to surprised: brows raised, eyes a little wider, lips just parted.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
```

**happy** → `assets/portraits/ch5/{id}_happy.jpg`

```text
Use the attached portrait as the exact reference. Redraw the SAME person with the same face, age, hair, outfit, colors, brush style, framing, size and light gray background.
ONLY CHANGE the facial expression to happy: a warm genuine smile, eyes slightly narrowed.
Keep the eyes natural and equal in size. No streaming tears, no comic symbols, no hands in the picture, no text.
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

1. Simpan semua gambar mentah `.jpeg` di `assets/sprites/ch5/`, atau buat lewat OpenRouter dengan `python tools/openrouter_ch5_npcs.py` (lihat [openrouter.md](openrouter.md)). Tinggi Dwarf, Kobold, dan anak disesuaikan sendiri saat dipotong.
2. Potong dan bersihkan latarnya:

   ```
   python tools/build_sprite_sheets.py --only npc_ch5_
   ```

3. Data game masih menunjuk ke gambar pengganti di `assets/sprites/ch5/npc/`. Arahkan ke gambar baru dengan skrip ini, yang aman dijalankan berulang kali:

```python
# Jalankan dari folder proyek. Hanya mengubah tokoh yang gambar mentahnya sudah ada.
import json
import re
from pathlib import Path
S = Path("assets/sprites/ch5")
RES = "res://assets/sprites/"
# ID data yang nama gambarnya berbeda.
ART = {"char_ch5_maelis": "npc_ch5_willow_maelis"}
ENTRY = re.compile(r'("id": "(\w+_ch5_\w+)"(?:(?!"id":).)*?\n( *)"assets": )(\{.*?\})', re.S)

def switch(match):
    head, who, indent, block = match.groups()
    assets = json.loads(block)
    art = ART.get(who, who)
    if (S / f"{art}_overworld_sheet.jpeg").exists():
        assets["overworld_sprite"] = f"{RES}{art}_overworld_sheet.png"
        assets["sprite_sheet"] = f"{RES}{art}_sheet.png"
    if (S / f"{art}_battle_sheet.jpeg").exists():
        assets["battle_sheet"] = f"{RES}{art}_battle_sheet.png"
    if assets == json.loads(block):
        return match.group(0)
    return head + json.dumps(assets, ensure_ascii=False, indent=2).replace("\n", "\n" + indent)

for name in ("characters", "npcs", "monsters"):
    path = Path(f"data/json/{name}.json")
    old = path.read_bytes().decode("utf-8")
    if name == "monsters":  # musuh duel Zahra memakai gambar Zahra
        new = old
        for tail, raw in (("sheet", "overworld_sheet"), ("battle_sheet", "battle_sheet")):
            if (S / f"char_ch5_zahra_{raw}.jpeg").exists():
                new = new.replace(f"{RES}ch5/npc/char_ch5_zahra_{tail}.png", f"{RES}char_ch5_zahra_{tail}.png")
    else:
        new = ENTRY.sub(switch, old)
    json.loads(new)
    if new != old:
        path.write_bytes(new.encode("utf-8"))
        print("diubah:", path)
```

4. Lengkapi sisanya, lalu buka Godot supaya gambarnya diimpor:

   ```
   python tools/build_placeholder_sprites.py
   python tools/build_sprite_faces.py
   ```

   Bila arah lain belum dibuat, langkah ini meminjam arah terdekat, jadi tokoh yang baru punya gambar depan sudah bisa dipakai.
