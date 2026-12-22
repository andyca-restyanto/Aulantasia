# Prompt aset Chapter 4 yang belum ada

Semua gambar Chapter 4 yang dipesan lewat `tools/openrouter_ch4.json` sudah ada: sprite overworld, battle sheet, 60 potret, dua acuan ras, dan dua acuan kuda. Status lengkapnya di [ch4_asset_manifest.md](ch4_asset_manifest.md).

Gambar yang masih dibutuhkan tetapi belum punya prompt (lihat bagian 10 `docs/ch4_design.md`):

- Tabung inti Mesin Penggali Soul (pendamping bos tahap 4).
- Sheet `_wolf` untuk transformasi Fenrik dan Ulva.

Untuk membuat ulang satu gambar, hapus berkasnya lalu jalankan:

```powershell
python tools/openrouter_nanobanana3.py --batch --config tools/openrouter_ch4.json --yes
python tools/build_ch4_asset_manifest.py
```

## Sprite overworld Induk Kawanan (`npc_ch4_howlfen_packmother`)

**Status: sudah dibuat dan dipasang** (mentahnya di `assets/sprites/ch4/npc/`, sheet di `assets/sprites/npc_ch4_howlfen_packmother_overworld_sheet.png`). Prompt di bawah disimpan untuk membuat ulang.

**Bu Wolfra**, Induk Kawanan Klan Rawa Purnama di Howlfen. Ia tampil di adegan pembuka Howlfen (`ch4_s3_01_swamp_edge`, berlari masuk dari dalam desa), di pengepungan Howlfen (`ch4_s3_06`, giliran 6 War Battle), dan sebagai penghuni `HowlfenPackmotherHome.tscn`. Ia ibu bagi seluruh anak klan ("Anak-anak klan kuhitung tiap malam"), jadi sosoknya perempuan Lycanthrope paruh baya yang tegas, hangat, dan kuat, bukan tetua renta. Tiga anak klan sedang dirantai karena botol "obat demam" Serikat, jadi wajahnya lelah tetapi keras.

Sebelumnya ia meminjam sheet lain, karena sheet lamanya (penjaga penginapan Frostgate) hanya punya gambar depan sehingga ia berlari menghadap kamera. Bentuk dan warnanya harus jelas berbeda dari warga Howlfen yang sudah ada: `npc_ch4_howlfen_villager` (ungu), `npc_ch4_howlfen_elder`, dan warga acak `npc_ch4_lycan_citizen` (beige). Ketiganya laki-laki muda bertubuh sama.

### Berkas yang dihasilkan

Lima gambar mentah 4:3 (4 kolom x 3 baris: diam, jalan, lari), semuanya di `assets/sprites/ch4/`:

| Berkas | Arah |
|---|---|
| `npc_ch4_howlfen_packmother_overworld_sheet.jpeg` | Depan (tahap 1, acuan arah lain) |
| `npc_ch4_howlfen_packmother_overworld_frontleft.jpeg` | Tiga perempat depan ke kiri |
| `npc_ch4_howlfen_packmother_overworld_left.jpeg` | Profil kiri |
| `npc_ch4_howlfen_packmother_overworld_backleft.jpeg` | Tiga perempat belakang ke kiri |
| `npc_ch4_howlfen_packmother_overworld_back.jpeg` | Belakang |

Arah kanan dicerminkan oleh game. Kelima arah wajib ada; tanpa itu `build_sprite_sheets.py` tidak menyusun sheet dan bug "lari menghadap kamera" muncul lagi.

### Cara 1: lewat batch OpenRouter (disarankan)

Tambahkan entri ini ke daftar `npcs` di `tools/openrouter_ch4.json`. Templat sheet, gaya, dan acuan Bramwell diambil otomatis dari `tools/nano_banana_ch4.json`, sama seperti warga Lycanthrope lain:

```json
{
  "id": "npc_ch4_howlfen_packmother",
  "name": "Induk Kawanan (Bu Wolfra)",
  "race_note": "The SECOND attached image (if present) is the race model sheet: copy the LYCANTHROPE half-wolf body plan exactly (human face and build, upright wolf ears on top of the head, fur ruff on neck and forearms, clawed fingers, a bushy wolf tail). Use it only for anatomy, not for clothes or colors.",
  "references": [
    "assets/references/ch4/race_lycanthrope.jpeg"
  ],
  "look": "the pack mother of the Howlfen marsh clan, a Lycanthrope woman in her mid forties in calm half-wolf form, fully human face with a firm jaw, tired but stern amber eyes and faint lines at the eyes, sturdy broad-shouldered build, upright charcoal-grey wolf ears with silver tips, long dark grey hair streaked with silver tied in one thick low braid over the right shoulder, a thick silver-grey fur ruff, a bushy charcoal-grey tail with a silver tip. Wearing a long ankle-length dress of deep moss-brown wool with a dark rust-red wrap shawl knotted at the chest, a wide braided leather belt with two small herb pouches and a carved bone crescent-moon pendant on a cord, wrapped forearms, leg wraps, barefoot with clawed toes. A mother, not a warrior: no armour, no weapon. No bright or saturated green anywhere on the figure.",
  "hands": "both hands empty, arms relaxed; while walking and running the free arms swing naturally and the braid and tail sway.",
  "palette": "#3A3A40 charcoal fur, #B8BCC4 silver fur and streaks, #5A4A32 moss-brown dress, #8A3A2A rust-red shawl, #6A4A30 leather belt, #E8E0CC bone pendant, #D9A441 amber eyes"
}
```

Lalu jalankan:

```powershell
python tools/openrouter_nanobanana3.py --batch --config tools/openrouter_ch4.json --only npc_ch4_howlfen_packmother --yes
python tools/build_sprite_sheets.py --only npc_ch4_howlfen_packmother
python tools/build_sprite_faces.py
python tools/build_ch4_asset_manifest.py
```

### Cara 2: prompt manual (Gemini, OpenRouter, atau alat lain)

Lampirkan `assets/sprites/char_ch2_bramwell_overworld_sheet.jpeg` sebagai gambar pertama dan `assets/references/ch4/race_lycanthrope.jpeg` sebagai gambar kedua. Rasio 4:3. Simpan hasilnya sebagai `npc_ch4_howlfen_packmother_overworld_sheet.jpeg`.

**Tahap 1, arah depan:**

```text
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
Use the attached sheet ONLY as the reference for pixel art style, pixel size, outline, lighting, body proportions, figure height, the 4 x 3 layout and the pose of every cell. Replace the person with a completely NEW character; nothing of the hair, face, glasses or clothes in the attached sheet remains.
The SECOND attached image is the race model sheet: copy the LYCANTHROPE half-wolf body plan exactly (human face and build, upright wolf ears on top of the head, fur ruff on neck and forearms, clawed fingers, a bushy wolf tail). Use it only for anatomy, not for clothes or colors.
CHARACTER: the pack mother of the Howlfen marsh clan, a Lycanthrope woman in her mid forties in calm half-wolf form, fully human face with a firm jaw, tired but stern amber eyes and faint lines at the eyes, sturdy broad-shouldered build, upright charcoal-grey wolf ears with silver tips, long dark grey hair streaked with silver tied in one thick low braid over the right shoulder, a thick silver-grey fur ruff, a bushy charcoal-grey tail with a silver tip. Wearing a long ankle-length dress of deep moss-brown wool with a dark rust-red wrap shawl knotted at the chest, a wide braided leather belt with two small herb pouches and a carved bone crescent-moon pendant on a cord, wrapped forearms, leg wraps, barefoot with clawed toes. A mother, not a warrior: no armour, no weapon. No bright or saturated green anywhere on the figure.
HANDS: both hands empty, arms relaxed; while walking and running the free arms swing naturally and the braid and tail sway.
PALETTE: #3A3A40 charcoal fur, #B8BCC4 silver fur and streaks, #5A4A32 moss-brown dress, #8A3A2A rust-red shawl, #6A4A30 leather belt, #E8E0CC bone pendant, #D9A441 amber eyes.
DIRECTION: all 12 cells face straight toward the viewer (front view).
Row 1, IDLE (4 frames, seamless loop): standing still and breathing; the feet never move.
Row 2, WALK (4 frames, seamless loop): 1 left foot forward, 2 passing pose, 3 right foot forward, 4 passing pose. Free arms swing opposite to the legs.
Row 3, RUN (4 frames, seamless loop): 1 left foot driving forward with a long stride, 2 passing pose, 3 right foot driving forward with a long stride, 4 passing pose. The torso leans forward while the chest keeps facing the same direction. The long dress is hitched so both legs and bare clawed feet stay clearly visible in every running frame.
LAYOUT: one image, 4:3 landscape, exactly 4 columns x 3 rows = 12 equal square cells. One full-body figure centred in each cell, feet on the same baseline near the bottom of every cell, identical scale in all 12 cells, figure height about 85% of the cell, empty margin on every side. Nothing may touch or cross into a neighbouring cell.
ANATOMY: natural body proportions, natural clearly drawn eyes of equal size, symmetrical face, two arms, two legs, five-fingered hands.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

**Tahap 2, empat arah lain.** Lampirkan hasil tahap 1 sebagai satu-satunya acuan, lalu pakai prompt di bawah empat kali, tiap kali dengan `{direction}` dan nama berkas dari tabel ini:

| Berkas | `{direction}` |
|---|---|
| `..._overworld_frontleft.jpeg` | three-quarter front view turned 45 degrees to the LEFT: face and chest are visible, pointing to the lower-left of the image |
| `..._overworld_left.jpeg` | exact side profile facing LEFT: only one side of the face is visible |
| `..._overworld_backleft.jpeg` | three-quarter back view turned 45 degrees to the LEFT: mostly the back, with a sliver of the cheek on the left side, pointing to the upper-left of the image |
| `..._overworld_back.jpeg` | straight back view: the face is not visible at all |

```text
Use the attached sprite sheet as the exact reference. Redraw the SAME character with the same face, hair, outfit, colors, proportions, pixel size, held items (or empty hands) and the same 4 columns x 3 rows layout, pose by pose: cell 1 stays cell 1, cell 12 stays cell 12.
ONLY CHANGE the facing direction. In all 12 cells the character now faces: {direction}.
Keep identical figure height and foot baseline in every cell. Clothing details continue naturally on the parts that were hidden before: the braid, the knot of the shawl and the tail stay on the same side of the body as in the front view. In the RUN row of the side views the whole body, head and chest point in the running direction; the face never turns toward the viewer. Never turn toward the right.
STYLE: 16-bit and 32-bit HD-2D JRPG character sprite sheet in the look of a remastered 1990s classic, clean hand-placed pixels, crisp pixel edges, dark outline, rich cel-shaded ramps, soft top-left key light, full body, top-down 35-degree isometric camera, body upright, compact heroic proportions about 4 heads tall.
BACKGROUND: perfectly flat solid chroma green #00FF00 in every cell. No text, no numbers, no grid lines, no borders, no shadow, no ground, no scenery, no glow. No bright or saturated green on the character.
```

Lalu jalankan `build_sprite_sheets.py`, `build_sprite_faces.py`, dan `build_ch4_asset_manifest.py` seperti di Cara 1.

### Setelah gambarnya jadi

Kembalikan Induk Kawanan ke sheetnya sendiri di `data/json/npcs.json` (entri `npc_ch4_howlfen_packmother`):

```json
"sprite_id": "npc_ch4_howlfen_packmother",
"assets": {
  "overworld_sprite": "res://assets/sprites/npc_ch4_howlfen_packmother_overworld_sheet.png",
  "sprite_sheet": "res://assets/sprites/npc_ch4_howlfen_packmother_sheet.png"
}
```

`sprite_sheet` disusun `tools/build_placeholder_sprites.py` dari sheet overworld (jalankan sesudah `build_sprite_sheets.py`). Periksa di adegan pembuka Howlfen bahwa ia berlari masuk dengan gambar samping dan berhenti menghadap rombongan Raiden.
