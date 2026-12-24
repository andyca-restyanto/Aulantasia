# Master Prompt Visual: NPC Chapter 5

Prompt sprite peta untuk 139 NPC di delapan kota Selatan. Karakter ada di [chapter5_characters_prompts.md](chapter5_characters_prompts.md), bos di [chapter5_bosses_prompts.md](chapter5_bosses_prompts.md).

Semua NPC ini sekarang memakai sprite lama yang diwarnai ulang dan sudah tampil normal, jadi gambarnya bisa dibuat bertahap. Maelis ada di berkas karakter karena ia juga anggota party.

## Daftar isi

- [Cara pakai](#cara-pakai)
- [Meridian Gate](#meridian-gate) (20)
- [Amberfield](#amberfield) (18)
- [Willowmere](#willowmere) (13)
- [Dustmarch](#dustmarch) (15)
- [Cinderhold](#cinderhold) (16)
- [Deepanvil](#deepanvil) (22)
- [Palmreach](#palmreach) (19)
- [Ravenholt](#ravenholt) (16)
- [Empat arah lain](#empat-arah-lain)
- [Potret NPC](#potret-npc)
- [Perbaikan](#perbaikan)
- [Memasang ke game](#memasang-ke-game)

## Cara pakai

1. Lampirkan `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg` sebagai acuan gaya dan kisi, lalu pakai prompt NPC-nya. Rasio 4:3, mis. 2304x1728, simpan `.jpeg`.
2. Untuk empat arah lain, lampirkan hasil langkah 1 dan pakai prompt di [Empat arah lain](#empat-arah-lain). Arah kanan dicerminkan oleh game.

**Mulai dari yang bertanda ★** (39 NPC). Mereka berbicara di cerita dan paling sering terlihat. Pedagang dan warga lain bisa menyusul.

NPC yang hanya berdiri di tempat cukup dibuatkan arah depan. Yang berjalan di adegan atau menoleh saat dialog sebaiknya lengkap lima arah.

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
|  | Bu Florin | `npc_ch5_gate_innkeeper` | Pemilik Penginapan Dua Pintu | manusia |
|  | Pak Gideon | `npc_ch5_gate_item_seller` | Penjual bekal perbatasan | manusia |
|  | Bu Henrike | `npc_ch5_gate_smith` | Pandai besi gerbang | manusia |
| ★ | Wil | `npc_ch5_gate_wil` | Penjaga gerbang selatan | manusia |
|  | Jonas | `npc_ch5_gate_jonas` | Penjaga dermaga | manusia |
|  | Perla | `npc_ch5_gate_perla` | Penjaga jalan utara | manusia |
|  | Dirk | `npc_ch5_gate_dirk` | Penjaga gerbang timur | manusia |
|  | Kopral Enno | `npc_ch5_gate_jailer` | Penjaga pos | manusia |
|  | Pak Anselm | `npc_ch5_gate_anselm` | Petani dari Amberfield | manusia |
| ★ | Bu Doria | `npc_ch5_gate_doria` | Ibu dua anak dari Amberfield | manusia |
|  | Kakek Rufus | `npc_ch5_gate_rufus` | Pemain terompet tua | manusia |
|  | Pak Merrit | `npc_ch5_gate_boatman` | Tukang perahu dermaga selatan | manusia |
| ★ | Pak Dario | `npc_ch5_southern_merchant` | Pedagang yang lolos dari Selatan | manusia |
|  | Tessa | `npc_ch5_southern_mother` | Pengungsi dari Amberfield | manusia |
|  | Pengungsi Selatan | `npc_ch5_southern_refugee` | Pengungsi dari balik gerbang | manusia |
|  | Pak Otto | `npc_ch5_gate_tollkeeper` | Pensiunan penarik cukai | manusia |
|  | Bu Liesel | `npc_ch5_gate_seamster` | Penjahit | manusia |
|  | Pak Harun | `npc_ch5_gate_drover` | Penggiring sapi | manusia |
|  | Bu Agatha | `npc_ch5_gate_teacher` | Guru sekolah perbatasan | manusia |
|  | Pak Bastian | `npc_ch5_gate_brewer` | Pembuat minuman jahe | manusia |

### Bu Florin (`npc_ch5_gate_innkeeper`)

Simpan → `assets/sprites/npc_ch5_gate_innkeeper_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a cheerful plump woman of 50, chestnut hair in a high bun with a pencil stuck in it, rosy cheeks. Wearing plum wool dress, cream apron with two big pockets, a brass key on each hip. Regional style of the town: border town between Central and the South: practical wool and leather, travel-worn cloaks, slate blue and brick red. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #6A4E7C plum, #E8DEC8 cream, #C8963C brass.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pak Gideon (`npc_ch5_gate_item_seller`)

Simpan → `assets/sprites/npc_ch5_gate_item_seller_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a thin careful man of 55, receding grey hair, long nose, small round spectacles. Wearing dark teal waistcoat over a striped cream shirt, brown trousers, a ledger strapped to the belt. Regional style of the town: border town between Central and the South: practical wool and leather, travel-worn cloaks, slate blue and brick red. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #35606A teal, #E4D8BC cream, #5A4030 brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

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

### Wil (`npc_ch5_gate_wil`) ★

Simpan → `assets/sprites/npc_ch5_gate_wil_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a young gate guard of 20 with an honest worried face, short sandy hair, freckles, slim build. Wearing slightly oversized blue-grey tabard over a padded jacket, plain leather cap pushed back, simple belt. Regional style of the town: border town between Central and the South: practical wool and leather, travel-worn cloaks, slate blue and brick red. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #3E5E86 slate blue, #C8B48C linen, #6A4A30 leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Jonas (`npc_ch5_gate_jonas`)

Seragamnya sama dengan Wil (`npc_ch5_gate_wil`); lampirkan juga gambar itu bila sudah jadi.

Simpan → `assets/sprites/npc_ch5_gate_jonas_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a big easy-going dock guard of 28, curly dark hair, broad grin, tanned. Wearing sleeveless blue tabard over a grey shirt, rope coil over one shoulder, rolled trousers. Regional style of the town: border town between Central and the South: practical wool and leather, travel-worn cloaks, slate blue and brick red. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #3E5E86 slate blue, #9A9AA0 grey, #B89A64 rope.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Perla (`npc_ch5_gate_perla`)

Seragamnya sama dengan Wil (`npc_ch5_gate_wil`); lampirkan juga gambar itu bila sudah jadi.

Simpan → `assets/sprites/npc_ch5_gate_perla_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a kind road guard woman of 26, dark brown bob hair, warm brown skin. Wearing blue-grey tabard, long tan scarf, a small food satchel across the chest. Regional style of the town: border town between Central and the South: practical wool and leather, travel-worn cloaks, slate blue and brick red. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #3E6A86 blue, #C8A878 tan, #5A3C2A brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Dirk (`npc_ch5_gate_dirk`)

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

### Kopral Enno (`npc_ch5_gate_jailer`)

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

### Pak Anselm (`npc_ch5_gate_anselm`)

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

### Bu Doria (`npc_ch5_gate_doria`) ★

Simpan → `assets/sprites/npc_ch5_gate_doria_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a worn but warm mother of 34, black hair in a loose side braid, tired kind eyes. Wearing faded rose dress with patched elbows, cream shawl tied at the waist. Regional style of the town: border town between Central and the South: practical wool and leather, travel-worn cloaks, slate blue and brick red. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #A84C5C rose, #E4D8C0 cream, #7A5A44 brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Kakek Rufus (`npc_ch5_gate_rufus`)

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

### Pak Merrit (`npc_ch5_gate_boatman`)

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

### Pak Dario (`npc_ch5_southern_merchant`) ★

Simpan → `assets/sprites/npc_ch5_southern_merchant_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a once-wealthy travelling merchant of 45, black pointed beard, olive skin, anxious eyes. Wearing torn orange silk coat, dusty white sash, one missing sleeve. Regional style of the town: border town between Central and the South: practical wool and leather, travel-worn cloaks, slate blue and brick red. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #C07A2C orange, #E8E0D0 white, #5A3A28 brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Tessa (`npc_ch5_southern_mother`)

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

## Amberfield

Ciri kota (sudah termasuk di prompt warganya): golden wheat country: straw hats, linen, earth colours, sun-browned skin, a few singed or patched garments.

| | NPC | ID | Peran | Bangsa |
|---|---|---|---|---|
|  | Bu Wina | `npc_ch5_amber_innkeeper` | Pemilik Penginapan Jerami | manusia |
|  | Bu Rosa | `npc_ch5_amber_item_seller` | Penjual bekal ladang | manusia |
| ★ | Bu Marga | `npc_ch5_amber_marga` | Petani, pemilik ladang yang terbakar | manusia |
| ★ | Kees | `npc_ch5_amber_kees` | Petani Barisan Sabit | manusia |
| ★ | Pak Joren | `npc_ch5_amber_joren` | Penggiling, penjaga kincir | manusia |
| ★ | Bu Sella | `npc_ch5_amber_sella` | Gembala, ibu Pim | manusia |
| ★ | Pim | `npc_ch5_amber_pim` | Anak Bu Sella | anak |
|  | Petani Barisan Sabit | `npc_ch5_amber_farmer` | Petani | manusia |
|  | Femke | `npc_ch5_amber_femke` | Putri Pak Joren | manusia |
|  | Kakek Baltus | `npc_ch5_amber_baltus` | Ayah Bu Marga | manusia |
|  | Pak Tilman | `npc_ch5_amber_tilman` | Tukang atap | manusia |
|  | Nenek Ottil | `npc_ch5_amber_ottil` | Peternak lebah | manusia |
|  | Pak Hanno | `npc_ch5_amber_hanno` | Suami Bu Sella | manusia |
|  | Penjaga Liga | `npc_ch5_amber_guard` | Penjaga bayaran | manusia |
|  | Penjaga Liga | `npc_ch5_amber_guard_tall` | Penjaga bayaran | manusia |
| ★ | Baron Crane | `npc_ch5_baron_crane` | Ketua Liga Tuan Tanah | manusia |
|  | Tuan Veldt | `npc_ch5_amber_landowner` | Tuan tanah | manusia |
|  | Nyonya Brill | `npc_ch5_amber_landlady` | Tuan tanah | manusia |

### Bu Wina (`npc_ch5_amber_innkeeper`)

Simpan → `assets/sprites/npc_ch5_amber_innkeeper_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a stout smiling woman of 48, honey-blond braids pinned like a crown. Wearing russet dress, cream apron dusted with flour, straw stalks stuck in the belt. Regional style of the town: golden wheat country: straw hats, linen, earth colours, sun-browned skin, a few singed or patched garments. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #A85E30 russet, #ECE0C4 cream, #D8B45C straw.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Bu Rosa (`npc_ch5_amber_item_seller`)

Simpan → `assets/sprites/npc_ch5_amber_item_seller_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a brisk woman of 39, brown curly hair under a yellow kerchief. Wearing mustard blouse, brown skirt, a wide basket belt with jars and wrapped lunches. Regional style of the town: golden wheat country: straw hats, linen, earth colours, sun-browned skin, a few singed or patched garments. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #B8963A mustard, #6A4A30 brown, #E4D8BC cream.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Bu Marga (`npc_ch5_amber_marga`) ★

Simpan → `assets/sprites/npc_ch5_amber_marga_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a tough widowed-looking farmer of 60, sun-browned lined face, grey hair under a wheat-coloured headscarf. Wearing golden-brown dress, a big harvest apron with one dark jam stain at the corner, rolled sleeves. Regional style of the town: golden wheat country: straw hats, linen, earth colours, sun-browned skin, a few singed or patched garments. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #B8862E gold brown, #E8D8B0 wheat, #6E2E3A jam stain.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Kees (`npc_ch5_amber_kees`) ★

Simpan → `assets/sprites/npc_ch5_amber_kees_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a lanky farmer of 32, blond stubble, cautious grey eyes. Wearing faded yellow work shirt, straw hat, a small sickle hung safely behind the belt. Regional style of the town: golden wheat country: straw hats, linen, earth colours, sun-browned skin, a few singed or patched garments. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #B89A3E yellow, #D8BC74 straw, #5A4630 brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pak Joren (`npc_ch5_amber_joren`) ★

Simpan → `assets/sprites/npc_ch5_amber_joren_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a flour-dusted miller of 56, broad back, white moustache. Wearing pale linen smock, floury brown cap, wide leather belt with a wooden mill wedge. Regional style of the town: golden wheat country: straw hats, linen, earth colours, sun-browned skin, a few singed or patched garments. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #C2A468 linen, #F0EADC flour, #6A4A30 leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Bu Sella (`npc_ch5_amber_sella`) ★

Simpan → `assets/sprites/npc_ch5_amber_sella_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a soft-spoken shepherd woman of 36, long dark hair in a loose braid. Wearing ochre-brown wool dress, sheepskin vest, a small wooden whistle on a cord. Regional style of the town: golden wheat country: straw hats, linen, earth colours, sun-browned skin, a few singed or patched garments. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #8A7434 ochre, #E8E0CC sheepskin, #5A4030 brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pim (`npc_ch5_amber_pim`) ★

Simpan → `assets/sprites/npc_ch5_amber_pim_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, CHILD proportions about 3 heads tall: larger head, narrow shoulders, short limbs.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a talkative 8-year-old boy with messy black hair, a gap in his front teeth, bright brown eyes. Wearing oversized orange-brown shirt, short patched trousers, bare muddy knees. Regional style of the town: golden wheat country: straw hats, linen, earth colours, sun-browned skin, a few singed or patched garments. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #C08A34 orange brown, #6A5038 brown, #E8D8B0 cream.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 62% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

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

### Femke (`npc_ch5_amber_femke`)

Simpan → `assets/sprites/npc_ch5_amber_femke_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a confident young woman of 21, long wheat-blond ponytail, freckles. Wearing yellow blouse, brown work trousers, flour on her hands. Regional style of the town: golden wheat country: straw hats, linen, earth colours, sun-browned skin, a few singed or patched garments. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #C49A3C yellow, #6A4A30 brown, #F0EADC flour.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Kakek Baltus (`npc_ch5_amber_baltus`)

Simpan → `assets/sprites/npc_ch5_amber_baltus_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a tiny bent old man of 82, almost bald, long white beard, sleepy eyes. Wearing rusty-brown knitted cardigan, patched trousers, carved wooden pipe tucked in a pocket. Regional style of the town: golden wheat country: straw hats, linen, earth colours, sun-browned skin, a few singed or patched garments. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #8E5A34 rust brown, #ECE8E0 white, #6A5038 brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pak Tilman (`npc_ch5_amber_tilman`)

Simpan → `assets/sprites/npc_ch5_amber_tilman_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a wiry roofer of 44, grey-streaked black hair, sharp jaw. Wearing slate-blue work shirt, knee pads, a roofing hammer in a belt loop, straw on the shoulders. Regional style of the town: golden wheat country: straw hats, linen, earth colours, sun-browned skin, a few singed or patched garments. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #4C6E7E slate blue, #D8BC74 straw, #4A3428 leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Nenek Ottil (`npc_ch5_amber_ottil`)

Simpan → `assets/sprites/npc_ch5_amber_ottil_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a sweet old beekeeper of 70, round face, white hair, a raised beekeeping veil on a wide hat. Wearing honey-yellow dress, white apron, a small honey jar at the belt. Regional style of the town: golden wheat country: straw hats, linen, earth colours, sun-browned skin, a few singed or patched garments. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #C89A2E honey, #F0ECE0 white, #7A5A34 brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pak Hanno (`npc_ch5_amber_hanno`)

Simpan → `assets/sprites/npc_ch5_amber_hanno_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a quiet farmer of 41 with a bandaged left arm, short dark beard. Wearing olive-brown vest over a cream shirt, arm in a clean linen sling. Regional style of the town: golden wheat country: straw hats, linen, earth colours, sun-browned skin, a few singed or patched garments. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #74683C olive brown, #ECE4D0 cream, #5A4030 brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Penjaga Liga (`npc_ch5_amber_guard`)

Simpan → `assets/sprites/npc_ch5_amber_guard_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a hired League guard of 30, square jaw, bored expression, cropped brown hair. Wearing dark blue-black gambeson with a gold wheat-ear badge, iron cap, short club at the belt. Regional style of the town: golden wheat country: straw hats, linen, earth colours, sun-browned skin, a few singed or patched garments. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #26343E blue black, #C8A03C gold, #7A7E88 iron.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Penjaga Liga (`npc_ch5_amber_guard_tall`)

Seragamnya harus sama dengan `npc_ch5_amber_guard`; lampirkan juga gambar itu bila sudah jadi.

Simpan → `assets/sprites/npc_ch5_amber_guard_tall_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a tall lean hired League guard of 34, long face, thin moustache. Wearing the same dark blue-black gambeson with a gold wheat-ear badge and iron cap, long legs, studded gloves. Regional style of the town: golden wheat country: straw hats, linen, earth colours, sun-browned skin, a few singed or patched garments. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #26343E blue black, #C8A03C gold, #7A7E88 iron.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Baron Crane (`npc_ch5_baron_crane`) ★

Simpan → `assets/sprites/npc_ch5_baron_crane_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a polished landowner lord of 54, slim, slicked-back silver-black hair, thin beard, cold smile. Wearing long midnight-teal brocade coat with gold wheat embroidery, white cravat, many rings. Regional style of the town: golden wheat country: straw hats, linen, earth colours, sun-browned skin, a few singed or patched garments. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #1E444C midnight teal, #C8A03C gold, #F0ECE4 white.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Tuan Veldt (`npc_ch5_amber_landowner`)

Simpan → `assets/sprites/npc_ch5_amber_landowner_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a vain fat landowner of 50, curled brown hair, double chin. Wearing burgundy velvet coat stretched over the belly, gold buttons, lace cuffs. Regional style of the town: golden wheat country: straw hats, linen, earth colours, sun-browned skin, a few singed or patched garments. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #7E2E3E burgundy, #C8A03C gold, #F0ECE4 lace.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Nyonya Brill (`npc_ch5_amber_landlady`)

Simpan → `assets/sprites/npc_ch5_amber_landlady_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a haughty noblewoman of 52, tall powdered grey hair, arched eyebrows. Wearing crimson silk gown, black lace shawl, a folded fan in one hand. Regional style of the town: golden wheat country: straw hats, linen, earth colours, sun-browned skin, a few singed or patched garments. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #8A3048 crimson, #2A2228 black, #D8C8A0 pearl.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

## Willowmere

Ciri kota (sudah termasuk di prompt warganya): quiet lake village on stilts: grey-blue wool, reed weaving, fishing net details, damp hems.

| | NPC | ID | Peran | Bangsa |
|---|---|---|---|---|
|  | Bu Tilde | `npc_ch5_willow_innkeeper` | Pemilik Penginapan Rumah Panggung | manusia |
|  | Pak Osmar | `npc_ch5_willow_item_seller` | Peracik obat danau | manusia |
|  | Bu Signe | `npc_ch5_willow_rune_seller` | Penjual Rune air | manusia |
| ★ | Pak Birger | `npc_ch5_willow_birger` | Kepala nelayan | manusia |
| ★ | Halvar | `npc_ch5_willow_halvar` | Nelayan | manusia |
| ★ | Nils | `npc_ch5_willow_nils` | Anak danau | anak |
| ★ | Tove | `npc_ch5_willow_tove` | Murid Maelis | anak |
|  | Ida | `npc_ch5_willow_ida` | Murid Maelis | anak |
|  | Pak Sten | `npc_ch5_willow_sten` | Pembuat jaring | manusia |
|  | Bu Ragna | `npc_ch5_willow_ragna` | Penyeberang danau | manusia |
|  | Nenek Alva | `npc_ch5_willow_alva` | Peramu | manusia |
|  | Pak Jorun | `npc_ch5_willow_jorun` | Tukang kendi | manusia |
|  | Bu Linde | `npc_ch5_willow_linde` | Penganyam alang-alang | manusia |

### Bu Tilde (`npc_ch5_willow_innkeeper`)

Simpan → `assets/sprites/npc_ch5_willow_innkeeper_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a calm motherly woman of 46, brown hair in a wet-looking low bun. Wearing dusty teal dress, white apron, a small oil lamp hooked at the belt. Regional style of the town: quiet lake village on stilts: grey-blue wool, reed weaving, fishing net details, damp hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #3E7078 dusty teal, #ECE8E0 white, #C8963C lamp brass.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pak Osmar (`npc_ch5_willow_item_seller`)

Simpan → `assets/sprites/npc_ch5_willow_item_seller_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a stooped herbalist of 61, long grey hair, stained fingertips. Wearing grey-brown robe, leather chest harness full of small corked bottles with amber and blue liquid. Regional style of the town: quiet lake village on stilts: grey-blue wool, reed weaving, fishing net details, damp hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #6A6A54 grey brown, #C88A3C amber, #4A6A9A blue.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Bu Signe (`npc_ch5_willow_rune_seller`)

Simpan → `assets/sprites/npc_ch5_willow_rune_seller_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a serene woman of 38, straight ash-blond hair to the waist, pale eyes. Wearing deep lake-blue robe with silver ripple embroidery, a string of polished blue stones. Regional style of the town: quiet lake village on stilts: grey-blue wool, reed weaving, fishing net details, damp hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #3A6488 lake blue, #C8D4DC silver, #E8E4DC white.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pak Birger (`npc_ch5_willow_birger`) ★

Simpan → `assets/sprites/npc_ch5_willow_birger_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a stern head fisherman of 57, thick grey beard, deep forehead lines, massive shoulders. Wearing blue-grey fisherman's sweater, long dark oilskin coat, rubber-black boots. Regional style of the town: quiet lake village on stilts: grey-blue wool, reed weaving, fishing net details, damp hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #3C6478 blue grey, #2E343C dark, #A8A49C grey beard.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Halvar (`npc_ch5_willow_halvar`) ★

Simpan → `assets/sprites/npc_ch5_willow_halvar_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a plain-looking fisherman of 33, reddish-blond hair, sheepish smile. Wearing grey-teal knitted sweater, patched trousers, a float and hook on the belt. Regional style of the town: quiet lake village on stilts: grey-blue wool, reed weaving, fishing net details, damp hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #456468 grey teal, #A8683C red blond, #5A4C40 brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Nils (`npc_ch5_willow_nils`) ★

Simpan → `assets/sprites/npc_ch5_willow_nils_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, CHILD proportions about 3 heads tall: larger head, narrow shoulders, short limbs.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a serious 9-year-old boy with straight brown hair, ink on his cheek. Wearing blue tunic too short in the sleeves, a sketchbook hugged under one arm. Regional style of the town: quiet lake village on stilts: grey-blue wool, reed weaving, fishing net details, damp hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #3E6A8E blue, #E8DCC0 paper, #5A4434 brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 62% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Tove (`npc_ch5_willow_tove`) ★

Simpan → `assets/sprites/npc_ch5_willow_tove_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, CHILD proportions about 3 heads tall: larger head, narrow shoulders, short limbs.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a small shy 7-year-old girl, pale blond pigtails, big grey eyes. Wearing grey-teal dress, thick wool socks, a folded paper boat in one hand. Regional style of the town: quiet lake village on stilts: grey-blue wool, reed weaving, fishing net details, damp hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #4E7478 grey teal, #F0ECE4 paper, #D8BC84 blond.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 62% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Ida (`npc_ch5_willow_ida`)

Simpan → `assets/sprites/npc_ch5_willow_ida_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, CHILD proportions about 3 heads tall: larger head, narrow shoulders, short limbs.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a bossy cheerful 10-year-old girl, dark brown braids, raised chin. Wearing sky-blue pinafore over a white blouse, muddy boots. Regional style of the town: quiet lake village on stilts: grey-blue wool, reed weaving, fishing net details, damp hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #5A86A8 sky blue, #F0ECE4 white, #5A4030 brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 62% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pak Sten (`npc_ch5_willow_sten`)

Simpan → `assets/sprites/npc_ch5_willow_sten_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a sad-eyed net maker of 53, short white-blond beard, thin. Wearing slate-blue wool vest over a white shirt, a wooden netting needle behind the ear, a net over one shoulder. Regional style of the town: quiet lake village on stilts: grey-blue wool, reed weaving, fishing net details, damp hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #4A6488 slate blue, #C8B890 net, #ECE8E0 white.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Bu Ragna (`npc_ch5_willow_ragna`)

Simpan → `assets/sprites/npc_ch5_willow_ragna_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a strong ferrywoman of 49, short iron-grey hair, tanned face. Wearing blue oilskin tunic, rope belt, sleeves rolled over muscular arms. Regional style of the town: quiet lake village on stilts: grey-blue wool, reed weaving, fishing net details, damp hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #3E6A86 blue, #B89A64 rope, #6A6E78 iron grey.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Nenek Alva (`npc_ch5_willow_alva`)

Simpan → `assets/sprites/npc_ch5_willow_alva_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a mischievous old herb woman of 79, tiny, wild white hair, one tooth missing. Wearing dusty sage-grey shawl over a brown dress, dried flowers in the hair. Regional style of the town: quiet lake village on stilts: grey-blue wool, reed weaving, fishing net details, damp hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #7C8074 sage grey, #6A4C38 brown, #C8A0A8 dried rose.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pak Jorun (`npc_ch5_willow_jorun`)

Simpan → `assets/sprites/npc_ch5_willow_jorun_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a gentle potter of 59, grey beard with clay in it, big soft hands. Wearing blue-grey smock smeared with wet clay, brown trousers. Regional style of the town: quiet lake village on stilts: grey-blue wool, reed weaving, fishing net details, damp hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #4C6A7A blue grey, #B07A54 clay, #5A4434 brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Bu Linde (`npc_ch5_willow_linde`)

Simpan → `assets/sprites/npc_ch5_willow_linde_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a reed weaver of 44, brown hair wrapped in a reed-coloured cloth. Wearing dull straw-brown dress, bundles of dry reeds on her back. Regional style of the town: quiet lake village on stilts: grey-blue wool, reed weaving, fishing net details, damp hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #9A8A58 dry reed, #6A5038 brown, #E4DCC4 cream.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

## Dustmarch

Ciri kota (sudah termasuk di prompt warganya): desert tent city: loose layered robes, head wraps, tanned to dark brown skin, colourful sashes, sand on the hems.

| | NPC | ID | Peran | Bangsa |
|---|---|---|---|---|
|  | Pak Hamid | `npc_ch5_dust_innkeeper` | Pemilik Penginapan Tikar Terbentang | manusia |
|  | Bu Laila | `npc_ch5_dust_item_seller` | Penjual bekal kafilah | manusia |
|  | Pak Faris | `npc_ch5_dust_armor_seller` | Penjahit perlengkapan ringan | manusia |
|  | Bu Nadira | `npc_ch5_dust_rune_seller` | Pedagang Rune keliling | manusia |
| ★ | Pak Idris | `npc_ch5_dust_idris` | Kepala kafilah | manusia |
| ★ | Tarek | `npc_ch5_dust_tarek` | Penjaga sumur | manusia |
|  | Basim | `npc_ch5_dust_basim` | Penjaga sumur | manusia |
| ★ | Nenek Safiya | `npc_ch5_dust_safiya` | Penghitung ember | manusia |
| ★ | Yusra | `npc_ch5_dust_yusra` | Cucu Nenek Safiya | anak |
|  | Penjaga Tenda | `npc_ch5_dust_guard` | Penjaga bayaran | manusia |
|  | Bu Zaina | `npc_ch5_dust_zaina` | Penenun tenda | manusia |
|  | Pak Rashid | `npc_ch5_dust_rashid` | Pencelup kain | manusia |
|  | Pak Yazid | `npc_ch5_dust_yazid` | Penggembala unta | manusia |
|  | Umar | `npc_ch5_dust_umar` | Pengangkut air | manusia |
|  | Kakek Harun | `npc_ch5_dust_harun` | Pencerita | manusia |

### Pak Hamid (`npc_ch5_dust_innkeeper`)

Simpan → `assets/sprites/npc_ch5_dust_innkeeper_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a round friendly man of 51, dark brown skin, curled black moustache, white turban. Wearing terracotta robe, striped sash, a rolled sleeping mat under one arm. Regional style of the town: desert tent city: loose layered robes, head wraps, tanned to dark brown skin, colourful sashes, sand on the hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #9A5A34 terracotta, #ECE4D4 white, #C8963C gold.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Bu Laila (`npc_ch5_dust_item_seller`)

Simpan → `assets/sprites/npc_ch5_dust_item_seller_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a sharp-witted trader woman of 37, brown skin, long black hair under an orange veil. Wearing rust-orange dress, layered copper necklaces, a belt of spice pouches. Regional style of the town: desert tent city: loose layered robes, head wraps, tanned to dark brown skin, colourful sashes, sand on the hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #B0572E rust orange, #C07A44 copper, #3A2A24 dark.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pak Faris (`npc_ch5_dust_armor_seller`)

Simpan → `assets/sprites/npc_ch5_dust_armor_seller_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a slim leather tailor of 43, short black beard, needle between his fingers. Wearing sand-brown long vest over a cream shirt, strips of leather on the belt. Regional style of the town: desert tent city: loose layered robes, head wraps, tanned to dark brown skin, colourful sashes, sand on the hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #8A744A sand brown, #ECE0C4 cream, #4A3428 leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Bu Nadira (`npc_ch5_dust_rune_seller`)

Simpan → `assets/sprites/npc_ch5_dust_rune_seller_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a mysterious travelling Rune trader woman of 45, grey-streaked black hair, gold nose ring. Wearing deep indigo robe with silver star embroidery, glowing blue stones in a chest net. Regional style of the town: desert tent city: loose layered robes, head wraps, tanned to dark brown skin, colourful sashes, sand on the hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #4A3E7A indigo, #C8CCD8 silver, #5A9AD8 blue.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pak Idris (`npc_ch5_dust_idris`) ★

Simpan → `assets/sprites/npc_ch5_dust_idris_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a dignified caravan leader of 63, long white beard, dark brown weathered skin, one scarred eyebrow. Wearing russet desert coat, cream turban with a copper pin, broad embroidered sash. Regional style of the town: desert tent city: loose layered robes, head wraps, tanned to dark brown skin, colourful sashes, sand on the hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #8A4A2E russet, #ECE0C4 cream, #C07A44 copper.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Tarek (`npc_ch5_dust_tarek`) ★

Simpan → `assets/sprites/npc_ch5_dust_tarek_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a lively well guard of 24, dark skin, short curly hair, bright smile. Wearing dusty blue robe tied for running, a white scarf, a bucket rope over one shoulder. Regional style of the town: desert tent city: loose layered robes, head wraps, tanned to dark brown skin, colourful sashes, sand on the hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #3E6A7A dusty blue, #F0E8D8 white, #B89A64 rope.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Basim (`npc_ch5_dust_basim`)

Simpan → `assets/sprites/npc_ch5_dust_basim_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a grumpy well guard of 39, thick black beard, broad chest. Wearing dark wine-red robe, leather chest strap, sand-coloured turban. Regional style of the town: desert tent city: loose layered robes, head wraps, tanned to dark brown skin, colourful sashes, sand on the hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #7A3E4A wine red, #C8B088 sand, #4A3428 leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Nenek Safiya (`npc_ch5_dust_safiya`) ★

Simpan → `assets/sprites/npc_ch5_dust_safiya_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a proud old woman of 81, deeply wrinkled dark skin, white braid, milky half-blind eyes. Wearing muted violet layered shawls, a cord with many counting knots around the neck. Regional style of the town: desert tent city: loose layered robes, head wraps, tanned to dark brown skin, colourful sashes, sand on the hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #6A5A8A violet, #ECE8E0 white, #B07A44 cord.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Yusra (`npc_ch5_dust_yusra`) ★

Simpan → `assets/sprites/npc_ch5_dust_yusra_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, CHILD proportions about 3 heads tall: larger head, narrow shoulders, short limbs.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a lively 9-year-old desert girl, dark skin, two black puffs of curly hair. Wearing bright orange tunic, loose cream trousers, barefoot. Regional style of the town: desert tent city: loose layered robes, head wraps, tanned to dark brown skin, colourful sashes, sand on the hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #C07A3A orange, #ECE0C4 cream, #C8963C bead gold.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 62% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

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

### Bu Zaina (`npc_ch5_dust_zaina`)

Simpan → `assets/sprites/npc_ch5_dust_zaina_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a talented weaver of 48, brown skin, silver hoops, black hair with coloured threads. Wearing magenta-rose robe with woven geometric borders, a spindle in the belt. Regional style of the town: desert tent city: loose layered robes, head wraps, tanned to dark brown skin, colourful sashes, sand on the hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #A0486A rose, #C8963C gold, #3E4A8A blue.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pak Rashid (`npc_ch5_dust_rashid`)

Simpan → `assets/sprites/npc_ch5_dust_rashid_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a cheerful cloth dyer of 40, arms stained blue to the elbows, short beard. Wearing bright cobalt tunic, white head wrap with colour splashes. Regional style of the town: desert tent city: loose layered robes, head wraps, tanned to dark brown skin, colourful sashes, sand on the hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #4A5AA0 cobalt, #F0ECE4 white, #B84A3A red splash.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pak Yazid (`npc_ch5_dust_yazid`)

Simpan → `assets/sprites/npc_ch5_dust_yazid_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a thin camel herder of 55, leathery dark skin, sparse grey beard. Wearing yellowish-brown robe, wide straw sun hat, a camel bell on a cord. Regional style of the town: desert tent city: loose layered robes, head wraps, tanned to dark brown skin, colourful sashes, sand on the hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #94793E yellow brown, #D8C08C straw, #B8863C bell.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Umar (`npc_ch5_dust_umar`)

Simpan → `assets/sprites/npc_ch5_dust_umar_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a muscular water carrier of 29, shaved head, dark skin. Wearing blue-grey sleeveless tunic, a wooden yoke pad on the shoulders, wet hem. Regional style of the town: desert tent city: loose layered robes, head wraps, tanned to dark brown skin, colourful sashes, sand on the hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #3E6A86 blue grey, #8A6A4A wood, #C8B088 sand.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Kakek Harun (`npc_ch5_dust_harun`)

Simpan → `assets/sprites/npc_ch5_dust_harun_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: an ancient storyteller of 77, long thin white beard, dreamy eyes, hands raised as if telling a tale. Wearing patched grey-brown cloak covered in small keepsakes from many towns. Regional style of the town: desert tent city: loose layered robes, head wraps, tanned to dark brown skin, colourful sashes, sand on the hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #7A6A5A grey brown, #ECE8E0 white, #A84A3A red.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

## Cinderhold

Ciri kota (sudah termasuk di prompt warganya): Dwarf forge city on a volcano: soot, thick leather, copper rivets, ember red and iron grey, singed hems.

| | NPC | ID | Peran | Bangsa |
|---|---|---|---|---|
|  | Bu Gerda | `npc_ch5_cinder_innkeeper` | Pemilik Penginapan Batu Hangat | Dwarf |
|  | Drusa | `npc_ch5_cinder_armor_seller` | Penjual zirah | Dwarf |
|  | Ylva | `npc_ch5_cinder_smith` | Pandai besi | Dwarf |
| ★ | Brokk | `npc_ch5_cinder_brokk` | Pemimpin para pemogok | Dwarf |
| ★ | Tetua Haldis | `npc_ch5_cinder_haldis` | Tetua Cinderhold | Dwarf |
| ★ | Gudrik | `npc_ch5_cinder_gudrik` | Pandai besi tua | Dwarf |
|  | Hilda | `npc_ch5_cinder_hilda` | Pembunyi lonceng | Dwarf |
|  | Odd | `npc_ch5_cinder_odd` | Pekerja tungku | Dwarf |
|  | Runa | `npc_ch5_cinder_runa` | Pembuat kendi | Dwarf |
|  | Embla | `npc_ch5_cinder_embla` | Bidan | Dwarf |
|  | Stig | `npc_ch5_cinder_stig` | Juru masak | Dwarf |
|  | Pemogok | `npc_ch5_cinder_striker` | Pandai besi yang mogok | Dwarf |
|  | Juru Api | `npc_ch5_cinder_stoker` | Penjaga tungku yang mogok | Dwarf |
|  | Anak Pemogok | `npc_ch5_cinder_child` | Anak pandai besi | anak Dwarf |
| ★ | Letnan Kessel | `npc_ch5_cinder_kessel` | Perwira Marsekal Drace | manusia |
|  | Prajurit Zepharion | `npc_ch5_cinder_soldier` | Prajurit Marsekal Drace | manusia |

### Bu Gerda (`npc_ch5_cinder_innkeeper`)

Simpan → `assets/sprites/npc_ch5_cinder_innkeeper_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a warm-hearted dwarf woman of 60, ember-red braids coiled over the ears, rosy face. Wearing orange-brown wool dress, thick quilted apron, hot-stone tongs at the belt. Regional style of the town: Dwarf forge city on a volcano: soot, thick leather, copper rivets, ember red and iron grey, singed hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #A8622E orange brown, #E4D4B8 cream, #7A7E88 iron.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Drusa (`npc_ch5_cinder_armor_seller`)

Simpan → `assets/sprites/npc_ch5_cinder_armor_seller_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a no-nonsense dwarf woman of 45, black braid thick as a rope, broken nose. Wearing dark brown leather coat covered in sample armour plates and rivets. Regional style of the town: Dwarf forge city on a volcano: soot, thick leather, copper rivets, ember red and iron grey, singed hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #6E4632 leather, #8E929C steel, #C07A44 copper.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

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

### Brokk (`npc_ch5_cinder_brokk`) ★

Simpan → `assets/sprites/npc_ch5_cinder_brokk_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a stubborn strike leader dwarf man of 50, huge chest, dark red beard split into two braids, loud mouth. Wearing brick-red work shirt, leather braces, one badly holed work glove, a raised-fist badge made of slag. Regional style of the town: Dwarf forge city on a volcano: soot, thick leather, copper rivets, ember red and iron grey, singed hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #8E3E26 brick red, #4A3830 leather, #6A6E78 slag.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Tetua Haldis (`npc_ch5_cinder_haldis`) ★

Simpan → `assets/sprites/npc_ch5_cinder_haldis_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a grave elder dwarf woman of 88, white hair in long braids with iron rings, straight back. Wearing deep wine ceremonial robe, iron chain of office with a small forge emblem. Regional style of the town: Dwarf forge city on a volcano: soot, thick leather, copper rivets, ember red and iron grey, singed hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #7A3440 wine, #ECE8E4 white, #7A7E88 iron.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Gudrik (`npc_ch5_cinder_gudrik`) ★

Simpan → `assets/sprites/npc_ch5_cinder_gudrik_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: an old master smith dwarf man of 79, long grey beard tucked in the belt, tired proud eyes. Wearing worn brown leather vest, faded cream shirt, old burn marks on the hands. Regional style of the town: Dwarf forge city on a volcano: soot, thick leather, copper rivets, ember red and iron grey, singed hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #7A5636 brown, #E0D4BC cream, #A8A8AC grey beard.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Hilda (`npc_ch5_cinder_hilda`)

Simpan → `assets/sprites/npc_ch5_cinder_hilda_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a cheerful bell ringer dwarf woman of 34, blond braids, cloth plugs in the ears. Wearing golden-brown tunic, bell rope wound around the waist, thick gloves. Regional style of the town: Dwarf forge city on a volcano: soot, thick leather, copper rivets, ember red and iron grey, singed hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #A8842E gold brown, #C8963C bronze, #B89A64 rope.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Odd (`npc_ch5_cinder_odd`)

Simpan → `assets/sprites/npc_ch5_cinder_odd_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a silent furnace worker dwarf man of 41, black stubble, soot-black face with clean goggle marks. Wearing reddish-brown overalls, goggles on the forehead, singed boots. Regional style of the town: Dwarf forge city on a volcano: soot, thick leather, copper rivets, ember red and iron grey, singed hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #7C4A34 red brown, #2E2A2E soot, #C07A44 copper.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Runa (`npc_ch5_cinder_runa`)

Simpan → `assets/sprites/npc_ch5_cinder_runa_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a tidy potter dwarf woman of 47, brown hair under a rose headscarf. Wearing rose-red dress with clay handprints, a small water jug hung at the hip. Regional style of the town: Dwarf forge city on a volcano: soot, thick leather, copper rivets, ember red and iron grey, singed hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #94485C rose, #B07A54 clay, #E4D8C4 cream.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Embla (`npc_ch5_cinder_embla`)

Simpan → `assets/sprites/npc_ch5_cinder_embla_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a calm midwife dwarf woman of 55, silver-brown bun, gentle eyes. Wearing muted slate dress, spotless white apron, a clean cloth bundle at the belt. Regional style of the town: Dwarf forge city on a volcano: soot, thick leather, copper rivets, ember red and iron grey, singed hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #56666E slate, #F0ECE4 white, #8A6A50 brown.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Stig (`npc_ch5_cinder_stig`)

Simpan → `assets/sprites/npc_ch5_cinder_stig_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a jolly cook dwarf man of 44, big belly, orange beard in a hairnet. Wearing mustard shirt, stained white apron, a large wooden ladle hooked in the belt. Regional style of the town: Dwarf forge city on a volcano: soot, thick leather, copper rivets, ember red and iron grey, singed hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #96703A mustard, #ECE4D8 white, #C0682E orange beard.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pemogok (`npc_ch5_cinder_striker`)

Simpan → `assets/sprites/npc_ch5_cinder_striker_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a striking smith dwarf man of 36, folded brows, short brown beard. Wearing dull red-brown shirt, leather apron worn backwards as a protest, a red cloth band on the arm. Regional style of the town: Dwarf forge city on a volcano: soot, thick leather, copper rivets, ember red and iron grey, singed hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #743C30 red brown, #4A3830 leather, #B83A2E red.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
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

### Anak Pemogok (`npc_ch5_cinder_child`)

Simpan → `assets/sprites/npc_ch5_cinder_child_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF CHILD proportions about 2.5 heads tall: big round head, stocky little body, no beard.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a sturdy 8-year-old dwarf child with orange hair in two short tufts, soot on the nose, no beard. Wearing small leather apron over an orange shirt, boots too big. Regional style of the town: Dwarf forge city on a volcano: soot, thick leather, copper rivets, ember red and iron grey, singed hems. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #A85A34 orange, #5A4030 leather, #E4D0B0 cream.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 52% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Letnan Kessel (`npc_ch5_cinder_kessel`) ★

Simpan → `assets/sprites/npc_ch5_cinder_kessel_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: an arrogant Zepharion lieutenant of 29, slim, slicked dark hair, thin scar on the chin, nervous eyes. Wearing dark wine-black officer coat with red piping, high collar, silver shoulder cord, white gloves, sheathed sabre. A tall slim HUMAN, not a dwarf. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #4A2230 wine black, #A82E38 red piping, #C8CCD4 silver.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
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
|  | Pak Tove | `npc_ch5_deep_innkeeper` | Pemilik Penginapan Lampu Tua | Dwarf |
|  | Halvor | `npc_ch5_deep_item_seller` | Penjual bekal | Dwarf |
|  | Ragnvar | `npc_ch5_deep_armor_seller` | Penjual zirah | Dwarf |
|  | Ysolda | `npc_ch5_deep_rune_seller` | Penjual Rune | Dwarf |
|  | Eindra | `npc_ch5_deep_smith` | Pandai besi | Dwarf |
| ★ | Thane Morgrund | `npc_ch5_deep_morgrund` | Thane tertua Deepanvil | Dwarf |
| ★ | Sif | `npc_ch5_deep_sif` | Thane termuda | Dwarf |
| ★ | Thane Ulfa | `npc_ch5_deep_ulfa` | Thane klan penempa | Dwarf |
| ★ | Thane Sunniva | `npc_ch5_deep_sunniva` | Thane klan pencatat | Dwarf |
| ★ | Thane Kettil | `npc_ch5_deep_kettil` | Thane klan penggali | Dwarf |
| ★ | Thane Borek | `npc_ch5_deep_borek` | Thane klan lumbung | Dwarf |
| ★ | Thane Torvald | `npc_ch5_deep_torvald` | Thane klan penjaga batu | Dwarf |
| ★ | Tikk | `npc_ch5_deep_tikk` | Utusan Kobold penagih sewa | Kobold |
|  | Arnora | `npc_ch5_deep_arnora` | Juru tulis lorong | Dwarf |
|  | Nenek Solveig | `npc_ch5_deep_solveig` | Penyanyi tertua | Dwarf |
|  | Runa | `npc_ch5_deep_runolf` | Pemahat batu janji | Dwarf |
|  | Ingvar | `npc_ch5_deep_lampwright` | Pembuat lampu | Dwarf |
|  | Jorund | `npc_ch5_deep_ropemaker` | Pembuat rantai | Dwarf |
|  | Hedda | `npc_ch5_deep_widow` | Ibu seorang penggali | Dwarf |
|  | Orm | `npc_ch5_deep_clerk` | Juru tulis kiriman | Dwarf |
|  | Bersi | `npc_ch5_deep_miner` | Penggali | Dwarf |
|  | Anak Deepanvil | `npc_ch5_deep_child` | Anak penggali | anak Dwarf |

### Pak Tove (`npc_ch5_deep_innkeeper`)

Simpan → `assets/sprites/npc_ch5_deep_innkeeper_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a soft-spoken dwarf man of 62, neat white beard, small oil lamp in one hand. Wearing blue-grey wool robe, brown leather belt, felt slippers. Regional style of the town: Dwarf capital inside a mountain: carved stone jewellery, heavy wool, clan sashes, lamp-lit gold on cool grey. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #3E6884 blue grey, #C8963C lamp gold, #5A4030 leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Halvor (`npc_ch5_deep_item_seller`)

Simpan → `assets/sprites/npc_ch5_deep_item_seller_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a talkative dwarf man of 46, curly brown beard, quick eyes. Wearing ochre-grey tunic, a huge backpack frame with ropes and lamps. Regional style of the town: Dwarf capital inside a mountain: carved stone jewellery, heavy wool, clan sashes, lamp-lit gold on cool grey. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #7A7048 ochre grey, #6A4A30 leather, #C8963C brass.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Ragnvar (`npc_ch5_deep_armor_seller`)

Simpan → `assets/sprites/npc_ch5_deep_armor_seller_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a scarred veteran dwarf man of 58, steel-grey beard in three braids, one blind eye. Wearing steel-blue gambeson, one sample pauldron on the shoulder. Regional style of the town: Dwarf capital inside a mountain: carved stone jewellery, heavy wool, clan sashes, lamp-lit gold on cool grey. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #46607A steel blue, #8E929C steel, #4A3830 leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Ysolda (`npc_ch5_deep_rune_seller`)

Simpan → `assets/sprites/npc_ch5_deep_rune_seller_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, DWARF proportions about 3 heads tall: a full-size head, a short and very broad body, thick arms, short sturdy legs, never a scaled-down human.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a thoughtful dwarf woman of 51, long dark hair with small crystal beads, violet eyes. Wearing purple robe with carved stone clasps, faintly glowing crystals at the belt. Regional style of the town: Dwarf capital inside a mountain: carved stone jewellery, heavy wool, clan sashes, lamp-lit gold on cool grey. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #6E4C8C purple, #B8A0E0 crystal, #8A8C94 stone.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 68% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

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

### Arnora (`npc_ch5_deep_arnora`)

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

### Nenek Solveig (`npc_ch5_deep_solveig`)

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

### Runa (`npc_ch5_deep_runolf`)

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
|  | Bu Renata | `npc_ch5_palm_innkeeper` | Pemilik Penginapan Ombak Tidur | manusia |
|  | Salvatore | `npc_ch5_palm_item_seller` | Penjual barang seberang | manusia |
|  | Leandro | `npc_ch5_palm_armor_seller` | Penjual zirah pelaut | manusia |
|  | Coralie | `npc_ch5_palm_rune_seller` | Penjual Rune | manusia |
| ★ | Syahbandar Lucan | `npc_ch5_palm_lucan` | Syahbandar Palmreach | manusia |
| ★ | Kakek Ormond | `npc_ch5_palm_ormond` | Penjaga mercusuar | manusia |
| ★ | Emil | `npc_ch5_palm_emil` | Prajurit yang meletakkan senjata | manusia |
| ★ | Tilda | `npc_ch5_palm_tilda` | Penjual tali | manusia |
| ★ | Bosco | `npc_ch5_palm_bosco` | Petani tomat | manusia |
| ★ | Pak Mako | `npc_ch5_palm_mako` | Pelaut tua | manusia |
|  | Prajurit Dermaga | `npc_ch5_palm_marine` | Prajurit armada Drusk | manusia |
|  | Bu Odile | `npc_ch5_palm_sailmaker` | Pembuat layar | manusia |
|  | Ciro | `npc_ch5_palm_diver` | Penyelam karang | manusia |
|  | Pak Bram | `npc_ch5_palm_spicer` | Peracik bumbu | manusia |
|  | Marisol | `npc_ch5_palm_fisherwife` | Istri nelayan | manusia |
|  | Greta | `npc_ch5_palm_shipwright` | Pembuat perahu | manusia |
|  | Kuli Pelabuhan | `npc_ch5_palm_porter` | Kuli | manusia |
|  | Juru Tulis Pelabuhan | `npc_ch5_palm_clerk` | Juru tulis | manusia |
|  | Anak Palmreach | `npc_ch5_palm_child` | Anak nelayan | anak |

### Bu Renata (`npc_ch5_palm_innkeeper`)

Simpan → `assets/sprites/npc_ch5_palm_innkeeper_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a glamorous easy-going woman of 44, wavy black hair with a red flower, tanned. Wearing coral-pink off-shoulder dress with a modest white blouse, shell necklace. Regional style of the town: warm southern harbour: light cotton, bare arms, sashes, tanned skin, shell and rope jewellery, sea-worn colours. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #A04468 coral pink, #F0ECE4 white, #D8BC8C shell.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Salvatore (`npc_ch5_palm_item_seller`)

Simpan → `assets/sprites/npc_ch5_palm_item_seller_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a flamboyant trader of 50, waxed grey moustache, gold earring, tanned. Wearing bright orange open coat over a white shirt, striped sash, foreign coins on a cord. Regional style of the town: warm southern harbour: light cotton, bare arms, sashes, tanned skin, shell and rope jewellery, sea-worn colours. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #C8822E orange, #F0ECE4 white, #C8963C gold.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Leandro (`npc_ch5_palm_armor_seller`)

Simpan → `assets/sprites/npc_ch5_palm_armor_seller_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a calm ex-sailor of 42, shaved head, anchor tattoo on the forearm, brown skin. Wearing sea-blue sleeveless coat, belt of fish-scale armour samples. Regional style of the town: warm southern harbour: light cotton, bare arms, sashes, tanned skin, shell and rope jewellery, sea-worn colours. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #3E7AA0 sea blue, #A8B0BC scale steel, #5A4030 leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Coralie (`npc_ch5_palm_rune_seller`)

Simpan → `assets/sprites/npc_ch5_palm_rune_seller_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a dreamy young woman of 27, long coral-red hair, freckled tanned skin. Wearing peach-red wrap dress, bracelets of glowing sea glass and coral. Regional style of the town: warm southern harbour: light cotton, bare arms, sashes, tanned skin, shell and rope jewellery, sea-worn colours. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #C0603E coral, #8AC0D8 sea glass, #F0E4D0 cream.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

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

### Prajurit Dermaga (`npc_ch5_palm_marine`)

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
|  | Pak Konrad | `npc_ch5_raven_innkeeper` | Pemilik Penginapan Tirai Tebal | manusia |
|  | Bu Hedwig | `npc_ch5_raven_item_seller` | Penjual bekal | manusia |
|  | Pak Anselm | `npc_ch5_raven_armor_seller` | Penjual zirah | manusia |
|  | Nona Edda-Lise | `npc_ch5_raven_rune_seller` | Penjual Rune | manusia |
|  | Ruprecht | `npc_ch5_raven_smith` | Murid pandai besi | manusia |
| ★ | Wendel | `npc_ch5_raven_wendel` | Tukang lampu | manusia |
| ★ | Nenek Gisela | `npc_ch5_raven_gisela` | Penjaga gagak pos | manusia |
| ★ | Pak Albrecht | `npc_ch5_raven_bookbinder` | Penjilid buku | manusia |
| ★ | Bu Rosamund | `npc_ch5_raven_tailor` | Penjahit | manusia |
|  | Pak Ottokar | `npc_ch5_raven_clockmaker` | Tukang jam | manusia |
|  | Bu Ottilie | `npc_ch5_raven_chandler` | Pembuat lilin | manusia |
|  | Pak Ewald | `npc_ch5_raven_mason` | Tukang batu | manusia |
|  | Prajurit Ravenholt | `npc_ch5_raven_soldier` | Prajurit pendudukan | manusia |
|  | Pelayan Tua | `npc_ch5_raven_steward` | Pelayan balai kota | manusia |
|  | Kuli Ravenholt | `npc_ch5_raven_porter` | Kuli | manusia |
|  | Anak Ravenholt | `npc_ch5_raven_child` | Murid loteng | anak |

### Pak Konrad (`npc_ch5_raven_innkeeper`)

Simpan → `assets/sprites/npc_ch5_raven_innkeeper_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a discreet man of 54, thin, grey hair combed flat, always listening. Wearing dull violet waistcoat, dark trousers, a thick curtain cord over the arm. Regional style of the town: occupied old capital under curfew: muted dark wool, long coats, lowered shoulders, small hidden touches of colour. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #5A4C74 dull violet, #C8C4CC grey, #C8963C candle.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Bu Hedwig (`npc_ch5_raven_item_seller`)

Simpan → `assets/sprites/npc_ch5_raven_item_seller_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a sturdy shopkeeper woman of 57, brown-grey bun, folded arms, sceptical look. Wearing brown wool dress, dark shawl, a covered food basket. Regional style of the town: occupied old capital under curfew: muted dark wool, long coats, lowered shoulders, small hidden touches of colour. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #8A5238 brown, #3A323A dark, #E4D8C0 cream.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Pak Anselm (`npc_ch5_raven_armor_seller`)

Simpan → `assets/sprites/npc_ch5_raven_armor_seller_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a heavy quiet armourer of 60, grey beard, bent shoulders. Wearing blue-grey coat, leather collar, one plain helmet under the arm. Regional style of the town: occupied old capital under curfew: muted dark wool, long coats, lowered shoulders, small hidden touches of colour. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #46587A blue grey, #8A8E98 steel, #4A3830 leather.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

### Nona Edda-Lise (`npc_ch5_raven_rune_seller`)

Simpan → `assets/sprites/npc_ch5_raven_rune_seller_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: an elegant young woman of 29, dark hair in a neat roll, thin glasses. Wearing dark slate-teal dress with a high collar, one hidden glowing Rune brooch under the lapel. Regional style of the town: occupied old capital under curfew: muted dark wool, long coats, lowered shoulders, small hidden touches of colour. No bright or saturated green anywhere on the figure.
HANDS: if the description says that an item is held in a hand or arm, it stays in the same place in all 12 cells; otherwise both hands are empty and relaxed. No weapon in the hands.
PALETTE: #3A5A62 slate teal, #8AB8E0 rune blue, #ECE8E4 white.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE, 4 frames, seamless loop: standing still and breathing, feet never move.
Row 2, WALK, 4 frames: 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose; the arms swing opposite to the legs.
Row 3, RUN, 4 frames: 1 left foot driving forward in a long stride, 2 passing pose, 3 right foot driving forward, 4 passing pose; the torso leans forward while the chest keeps facing the viewer.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green background #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow.
```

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

### Nenek Gisela (`npc_ch5_raven_gisela`) ★

Simpan → `assets/sprites/npc_ch5_raven_gisela_overworld_sheet.jpeg`

```text
STYLE: 16-bit/32-bit HD-2D JRPG character sprite sheet, Suikoden 2 remaster pixel art style, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric perspective, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, body shape or clothes in the attached sheet remains.
CHARACTER: a tiny fearless old woman of 80, a grandmother and raven keeper, soft wrinkled feminine face, white hair with one black feather in it, hawk nose, bright black eyes. Wearing dark blue-grey shawl dotted with bird crumbs, thick leather falconry glove on the left hand. Regional style of the town: occupied old capital under curfew: muted dark wool, long coats, lowered shoulders, small hidden touches of colour. No bright or saturated green anywhere on the figure.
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

### Prajurit Ravenholt (`npc_ch5_raven_soldier`)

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

Berlaku untuk semua NPC. Lampirkan `{id}_overworld_sheet.jpeg` yang sudah jadi; tidak ada yang perlu diganti di dalam promptnya.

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
